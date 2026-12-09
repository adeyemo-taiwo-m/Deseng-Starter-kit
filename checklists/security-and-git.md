# Security & Git Safety Checklist

Use this checklist on every Tier 3–4 feature and before every commit or pull request.

## 1. Authentication & Authorization (Never Trust the Client)
- [ ] Every protected route handler and Server Action verifies identity server-side first (`await requireAuth()`).
- [ ] Every database read, update, and delete scopes by `session.user.id` and/or verified `workspaceId` membership on the server.
- [ ] Client-supplied `userId`, `ownerId`, `workspaceId`, `role`, or `price`/`credits` fields are **never** trusted blindly.
- [ ] Both **permitted** and **denied** (cross-user / wrong-role) authorization tests exist and pass.
- [ ] If using Supabase / Postgres RLS, policies are enabled, reviewed manually, and tested (never assumed from Markdown docs).

## 2. Input Validation, SQL & Secrets
- [ ] All untrusted inputs (request bodies, query params, URL params, form data, webhook payloads) are validated with Zod on the server.
- [ ] Zero raw string-interpolated SQL; parameterized queries or typed ORM builders only.
- [ ] Zero server secrets (`DATABASE_URL`, API keys, webhook secrets) imported into Client Components or prefixed with `NEXT_PUBLIC_`.
- [ ] Required environment variables are Zod-validated at boot (`src/lib/env.ts`) and listed as placeholders in `.env.example`.
- [ ] Error responses never leak stack traces, SQL errors, or internal secrets to the browser.

## 3. Payments, Webhooks & AI Integrations *(Tier 4)*
- [ ] Payment status is verified via server-side provider APIs/webhooks—never trusted from a frontend redirect or callback query string.
- [ ] Webhook signatures are verified cryptographically before parsing actions.
- [ ] Webhook handlers and credit deductions are **idempotent** (safe against duplicate deliveries or retries).
- [ ] Abuse-sensitive endpoints (auth, AI generation, exports, invites) have rate limiting and spend/size caps.

## 4. Git Hygiene & Diff Review
- [ ] `git status` reviewed: zero unintended files, zero `.env` / `.env.local` / key files staged.
- [ ] Full `git diff` reviewed line by line (no debug `console.log`, no accidental refactors, no commented-out dead code).
- [ ] Historical database migrations were **not** edited; schema changes use a new versioned migration.
- [ ] Generated files (e.g., generated `tokens.css`) were not hand-edited.
- [ ] No force-push, hard reset, or destructive Git commands run without explicit authorization.
