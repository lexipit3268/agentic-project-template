# Stage 3 Checklist — System Architecture

Documents: `docs/architecture/system-architecture.md`, `docs/api-spec/api-conventions.md`, `docs/api-spec/api-spec.md`, `docs/database/database-design.md`, `docs/architecture/non-functional-requirements.md`, `docs/architecture/deployment.md`, and `docs/ai-integration/ai-integration.md` (if applicable). Cross-check with `STACK.md`, `business-rules.md`, `enum.md`, `rbac-matrix.md`.

## Mechanical Checks

### Modules & Layering (`system-architecture.md`)
- Module list matches `api-spec.md` table of contents 1-to-1.
- Every data model belongs to exactly one owning module; no shared writes without explicit ownership.
- Zero circular module dependencies.
- Sequence flows use exact module names, endpoints, and enum states from sibling docs.
- Every external integration defines timeout, retry, and failure fallback behavior.
- Every multi-table write from `business-rules.md` is explicitly marked transactional.
- Every technology mentioned is approved in `STACK.md`.

### API (`api-conventions.md`, `api-spec.md`)
- Every endpoint follows URL, request/response envelope, and status code conventions.
- Every endpoint specifies auth/RBAC, `BR-*` rules, request schema, success response, and error table (`400`, `401`, `403`, `404`, `409`).
- Endpoint permissions match `rbac-matrix.md`, including explicit ownership checks.
- State-transition endpoints permit only transitions defined in `enum.md`, and every enum transition has an owning endpoint or background job.
- Non-idempotent mutations (orders, payments, webhooks, refunds) enforce idempotency (idempotency keys, unique constraints, or state guards).
- External webhooks verify caller authenticity (e.g., HMAC signature).
- List endpoints enforce pagination, sorting, and filtering (flag unbounded lists).
- Responses exclude sensitive fields (password hashes, tokens, private data of other users).
- Field types and enum values match `database-design.md` and `enum.md`; uploads enforce MIME and size limits.

### Database (`database-design.md`)
- Every persisted enum matches `enum.md`.
- Monetary values use exact integer minor units or `DECIMAL` (never `FLOAT`).
- Timestamps follow timezone conventions from `PRODUCT.md`.
- Snapshot rules in `BR-*` have matching snapshot columns; business invariants have DB constraints (non-negative checks, unique keys, foreign keys).
- Soft-delete vs hard-delete rules match schema columns and FK cascade/restrict policies.
- Dynamic/derived states are not duplicated as stored status columns.
- Core list/flow queries have supporting indexes; many-to-many relations use join tables.
- Migration ownership, execution environment, and rollback strategy are documented.

### Background Jobs, Concurrency, NFRs, Deployment & AI
- Every scheduled/expiry `BR-*` rule maps to an idempotent background job with schedule and runtime host.
- Contended resources use row locks, conditional updates, or constraints to prevent double-allocation.
- Failure-isolation rules (e.g., AI failure must not block core workflow) have async boundaries, timeouts, and fallbacks.
- Every NFR has a measurable target and measurement method (flag vague words like "fast" or "secure").
- Abuse-prone endpoints (auth, AI, uploads) define rate limits.
- `deployment.md` lists all required env vars with zero real secrets and clarifies environment isolation.
- `ai-integration.md` (if present) specifies call pattern, timeouts, fallback responses, output validation against ground truth, and cost/quota limits.

## Probe Patterns

| Pattern | Probe Question |
| --- | --- |
| Retries & duplicates | What happens when a user double-clicks or a webhook fires three times? |
| Partial failure | If step 2 of a multi-step flow fails after step 1 succeeds, how is state rolled back? |
| Failed jobs | What if a scheduled job crashes mid-run or runs twice concurrently? |
| Slow upstream | If an external service stalls for 30s, what is the timeout and user experience? |
| Scale | At 100x data volume, which query degrades first and which tables need retention cleanup? |
| Data-layer auth | Could any `GET /:id` or list endpoint leak another user's records? |
| Auditability | When a user disputes a charge or admin action, which logs reconstruct what happened? |
| Sensitive data | Which fields must be encrypted or redacted from logs, and how do private file URLs expire? |
| Environment isolation | Can dev/test data leak into production, and who is permitted to run prod migrations? |
