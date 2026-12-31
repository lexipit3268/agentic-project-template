---
name: backend-module
description: Create a new backend module following the approved system architecture in strict order — write API specification first, get user approval, then generate layered code, wire routes, add frontend API bindings, and verify. Use when the user runs /backend-module or wants to add a new module or endpoint group.
argument-hint: "<module-name>"
---

# Backend Module — Architecture-First Implementation

> **Output language:** Write all specs, code comments, and responses in **English by default**, unless the user explicitly asks for Vietnamese.

Mandatory sequence: **API spec -> user approval -> implementation -> verification -> doc sync**. Never write backend code before the specification is approved.

## Step 0: Pre-Flight Checks

1. Read `STACK.md`, `docs/architecture/system-architecture.md`, `docs/api-spec/api-conventions.md`, `docs/business/business-rules.md`, `docs/business/enum.md`, and `docs/architecture/rbac-matrix.md`.
2. Stop and report to the user if:
   - `STACK.md` or `docs/architecture/system-architecture.md` is not yet `approved`.
   - The module is missing from `docs/architecture/system-architecture.md`. Propose adding it to the architecture first rather than inventing it ad hoc.
   - The module requires database tables not yet in the schema. Check schema ownership in `docs/database/database-design.md`; do not run ad-hoc schema changes without approval.
3. If CodeGraph (`.codegraph/`) or Graphify is indexed, query an existing sibling module to mirror established project conventions.

## Step 1: Write Specification in `docs/api-spec/api-spec.md`

1. Add the module section following the document template: summary endpoint table, then per-endpoint details covering auth/RBAC, related `BR-*` rules, request body/query, response payload, and error codes.
2. Derive endpoints strictly from user stories and business rules. If a rule is still marked unresolved/open, ask the user instead of guessing.
3. Present the spec for user review. **Proceed to Step 2 only after explicit user approval.**

## Step 2: Implement Backend Layers

Follow the approved layering in `docs/architecture/system-architecture.md` and `.agents/rules/` (e.g., `domain` -> `repositories` -> `services` -> `routes/handlers` or `domain` -> `infrastructure` -> `application` -> `presentation`):

1. **Domain / Types:** Constants, domain errors, entities, and repository/service ports (zero framework or DB driver coupling).
2. **Data / Repository Layer:** Parameterized queries, explicit column selection, transaction support, and N+1 prevention.
3. **Service / Application Layer:** Business rule enforcement, ownership/RBAC checks, atomic transactions, and audit logging where required.
4. **Transport / Route Layer:** Request validation, auth/RBAC middleware, standardized response envelope, and route registration in the main router/module.

- Match conventions from the reference module found in Step 0.
- Do not introduce packages outside `STACK.md`.
- Keep comments brief and explain *why*, not *what*.

## Step 3: Frontend API Client (Only If Requested)

If the task includes frontend integration:
- Create/update the typed API client and DTOs for the new module matching `docs/api-spec/api-spec.md` and `docs/business/enum.md`.
- Update shared error/status mappings.
- Do not build full UI pages here; use `/screen-spec` for page design and implementation.

## Step 4: Verification

- Run the real lint, type-check, build, and relevant unit/integration tests defined in `STACK.md`.
- When a local server can run, exercise each endpoint including rejected paths (unauthenticated, forbidden role, invalid state).
- Report honestly what ran and what passed or could not run.

## Step 5: Sync Documentation

- Update `docs/api-spec/api-spec.md` if implementation details diverged from the approved draft, and call out any delta explicitly.
- Add any new enum values to `docs/business/enum.md`.

## Completion

Report: created/modified files, implemented endpoints, verification results, and remaining items. Suggest an English Conventional Commit message; never auto-commit.
