# DATABASE.md — Data Model, Access Rules & Migration Protocol

> **Applies to:** Tier 3 & Tier 4 projects with persistent data.  
> **Critical reminder:** Markdown cannot enforce ownership—real database constraints, server-side authorization checks, RLS policies (if using Supabase/Postgres RLS), and automated allow/deny tests must enforce these rules. Review every AI-generated access rule carefully.

---

## 1. Business & Access Decisions First (Answer Before Writing SQL)
1. **Tenancy / Ownership:** Is data owned by individual users, workspaces/organizations, or both? Can a user belong to multiple organizations?
2. **Roles & Permissions:** Who can read, create, update, or delete each core entity?
3. **Auditability & History:** Which actions must stay auditable (e.g., credit deductions, billing events, status changes)?
4. **Deletion Semantics:** What happens when a user or organization is deleted (`CASCADE`, `RESTRICT`, or soft-delete `deletedAt`)?

---

## 2. Core Entities & Relationships

> Standard conventions: `uuid` or `cuid2` primary keys, explicit foreign keys with intentional `ON DELETE` rules, and `createdAt` / `updatedAt` timestamps on every mutable table.

### `[table_name, e.g., users]`
- `id` (`uuid`, PK)
- `email` (`text`, unique, not null)
- `name` (`text`, not null)
- `createdAt` (`timestamptz`, default now)
- `updatedAt` (`timestamptz`, default now)

### `[table_name, e.g., workspaces]`
- `id` (`uuid`, PK)
- `slug` (`text`, unique, not null)
- `name` (`text`, not null)
- `ownerId` (`uuid`, FK → `users.id`, `ON DELETE RESTRICT`)
- `createdAt`, `updatedAt`

### `[table_name, e.g., items]`
- `id` (`uuid`, PK)
- `workspaceId` (`uuid`, FK → `workspaces.id`, `ON DELETE CASCADE`)
- `createdBy` (`uuid`, FK → `users.id`, `ON DELETE RESTRICT`)
- `status` (`text` / enum, not null)
- `createdAt`, `updatedAt`

---

## 3. Indexes & Uniqueness Constraints
- Index every foreign key (`workspaceId`, `userId`, `createdBy`) and frequently filtered/sorted column (`status`, `createdAt`).
- Enforce domain uniqueness at the DB level—not just in application code (e.g., `UNIQUE (workspaceId, slug)`, `UNIQUE (provider, externalEventId)` for webhook idempotency).

---

## 4. Authorization / RLS Matrix

| Table | Read (`SELECT`) | Create (`INSERT`) | Update (`UPDATE`) | Delete (`DELETE`) |
| :--- | :--- | :--- | :--- | :--- |
| `users` | Self only | Auth signup flow | Self only (restricted fields) | Admin / account deletion flow |
| `workspaces` | Workspace members | Authenticated user | Workspace owner/admin | Workspace owner only |
| `items` | Workspace members | Workspace members | Creator or workspace admin | Creator or workspace admin |

---

## 5. Schema Change Protocol (Non-Negotiable)
1. Edit the typed schema source (`src/db/schema.ts` or Prisma schema).
2. Generate a new **versioned migration** (`pnpm db:generate`)—**never edit previously applied migration files**.
3. Inspect the generated SQL migration for destructive operations or missing indexes.
4. Apply the migration locally (`pnpm db:migrate`), update `src/db/seed.ts` if needed, and update `docs/DATABASE.md` in the same task.
5. Never construct SQL with string interpolation (`SELECT ... ${input}`); use typed query builders or parameterized statements only.
