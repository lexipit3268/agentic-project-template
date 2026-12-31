---
name: system-design
description: Draft system architecture from approved business docs and STACK.md, including module boundaries, layering, core sequence flows, database ERD, API conventions, and api-spec skeleton, reviewing each section with the user. Use when the user runs /system-design or wants to design modules, ERD, or API structure.
argument-hint: "[section: modules, flows, erd, api, nfr]"
---

# System Design — Architecture, ERD & API Blueprint

> **Output language:** Write all architecture documents, diagrams, and responses in **English by default**, unless the user explicitly asks for Vietnamese.

Unlike `/product-spec` and `/tech-stack`, most architecture content is **derived directly** from already-approved business rules, enums, roles, user stories, and `STACK.md`. Draft section by section and trace every decision back to its source.

## Principles

- **Do not invent business rules.** If a missing rule blocks design (e.g., refund policy on cancellation), ask the user and record it in `docs/business/business-rules.md` under Open Questions.
- **Do not add unapproved tech.** Use only tools in `STACK.md`; propose new technologies via `/adr`.
- **Draft and review incrementally.** Summarize each section and confirm before moving to the next.
- **Prefer simplicity.** Avoid microservices, message queues, CQRS, or event sourcing unless the domain genuinely requires them and the user agrees.
- **Keep `status: draft`.** Only the user promotes documents to `approved`.

## Step 0: Check Inputs

Read `PRODUCT.md`, `docs/business/business-rules.md`, `docs/business/enum.md`, `docs/architecture/rbac-matrix.md`, `docs/requirements/user-stories.md`, and `STACK.md`.
- Warn if any upstream document is still `draft`.
- Stop if `STACK.md` is empty and recommend `/tech-stack` first.
- Jump directly to the requested section if an argument is provided.

## Sections

### 1. Module Breakdown -> `docs/architecture/system-architecture.md`
- Group entities (`enum.md`) and `BR-*` rules into cohesive modules, each owning its tables and rules.
- Record responsibility, owned tables, outgoing module calls, and related `BR-*` IDs.
- Verify every P0 user story maps to at least one module, zero circular dependencies exist, and utility modules (notifications, uploads, AI) are callees rather than callers.

### 2. Layering & Technical Rules
- Align backend layering with `STACK.md`.
- Align auth/RBAC with `STACK.md` and `docs/architecture/rbac-matrix.md`.
- Define explicit failure fallbacks for every external integration and mark multi-table writes requiring atomic transactions.

### 3. Core Flows
- Draw the top-level container diagram.
- Propose 2–5 critical flows (payments, multi-step approvals, external APIs, transactions) for user selection, then draw one `sequenceDiagram` per flow.

### 4. Database Design -> `docs/database/database-design.md`
- Confirm migration ownership, DB isolation, and primary key strategy (`UUID` vs integer).
- Draw an `erDiagram` and write a data dictionary per table with status fields strictly matching `docs/business/enum.md`.
- Do not write raw migration SQL or ORM schema files during architecture drafting.

### 5. API Contract -> `docs/api-spec/`
- Align `api-conventions.md` with `STACK.md`.
- Populate `api-spec.md` with a module index and endpoint summary tables derived from user stories (full request/response/error details are completed per module via `/backend-module`).

### 6. Non-Functional Requirements -> `docs/architecture/non-functional-requirements.md`
Ask the user for quantitative targets per category; leave unconfirmed targets in Open Questions rather than inventing numbers.

## Completion

1. Cross-check: modules match `api-spec.md`, every table has an owning module, enums match `enum.md`, endpoint roles match `rbac-matrix.md`.
2. Summarize counts (modules, flows, models, endpoints) and all Open Questions.
3. Recommend `/spec-review architecture` before approval.
4. Remind the user to review and manually approve the architecture documents.
