---
name: spec-review
description: Independently review and challenge specifications across one or more stages before approval — business (PRODUCT.md, business-rules.md, enum.md, rbac-matrix.md, user-stories.md), stack (STACK.md, ADRs), architecture (system-architecture.md, api-spec.md, database-design.md, NFRs, deployment, AI integration), and design (DESIGN.md, page-map.md, screen specs). Runs checklists and cross-stage traceability to uncover contradictions, gaps, and ambiguities, then questions the user to resolve each finding. Use when the user runs /spec-review or wants to audit specs before approving them.
argument-hint: "[business | stack | architecture | design | all | topic such as auth, billing]"
---

# Spec Review — Adversarial Pre-Approval Audit

> **Output language:** Write all findings, tables, questions, and responses in **English by default**, unless the user explicitly asks for Vietnamese.

Act as an independent reviewer. Your job is to **find flaws, contradictions, and gaps — then challenge the user with concrete options**, not to rewrite documents silently. Never assume a document is correct just because it exists.

## Principles

- **Find defects, skip praise.** Report only actionable issues with exact locations (file, section, `BR-*` ID, enum, story ID, endpoint, model, or page).
- **Never decide silently.** Present 2–4 options with brief consequences and mark your recommendation.
- **Never edit without explicit agreement.** Propose exact edits and apply them only after the user approves.
- **Batch questions (max 4 per turn)** using multiple-choice prompts when options are clear. Every question must be self-contained (state the issue and location).
- **Do not invent new features.** You may suggest cutting, merging, deferring, or clarifying scope.
- **Never change document status** (`draft` -> `approved` or ADR `proposed` -> `accepted`).
- **Respect accepted ADRs.** Changing an accepted ADR requires a new superseding ADR via `/adr`.
- **Audit documents, not code.** If code contradicts docs, report the mismatch and ask which side is authoritative.

## Step 0: Determine Scope

| Stage | Documents | Checklist |
| --- | --- | --- |
| 1. Business | `PRODUCT.md`, `docs/business/business-rules.md`, `docs/business/enum.md`, `docs/architecture/rbac-matrix.md`, `docs/requirements/user-stories.md` | [references/business.md](references/business.md) |
| 2. Stack | `STACK.md`, `docs/dev-logs/adr/*.md` | [references/stack.md](references/stack.md) |
| 3. Architecture | `docs/architecture/system-architecture.md`, `docs/api-spec/api-conventions.md`, `docs/api-spec/api-spec.md`, `docs/database/database-design.md`, `docs/architecture/non-functional-requirements.md`, `docs/architecture/deployment.md`, `docs/ai-integration/ai-integration.md` | [references/architecture.md](references/architecture.md) |
| 4. Design | `DESIGN.md`, `docs/ui-ux/page-map.md`, `docs/ui-ux/pages/*.md` | [references/design.md](references/design.md) |
| Cross-Stage | All populated stages above | [references/traceability.md](references/traceability.md) |

1. Detect which stages contain real content.
2. Select scope from argument: no argument -> latest populated stage + backward traceability; stage name -> that stage + adjacent traceability; `all` -> all populated stages + full traceability; topic -> trace that topic across all populated stages.
3. Load only the needed checklist reference files (plus `references/traceability.md` when 2+ stages exist).
4. Briefly report which stages/files are being audited and note any upstream `draft` dependencies.

## Step 1: Mechanical Checks

Run the "Mechanical Checks" section of each loaded checklist silently and log findings as `C-xx` (stage, location, issue).

## Step 2: Adversarial Probing

Apply the "Probe Patterns" section of each loaded checklist only where applicable and unanswered by the docs. Log each question as `Q-xx`.
Prioritize: (1) money/data/schema integrity, (2) security/RBAC, (3) state lifecycles & flows, (4) clarity & wording.

## Step 3: Present Summary Table

Before asking questions, present a single consolidated table:

| ID | Severity | Stage | Location | Issue | Recommendation |
| --- | --- | --- | --- | --- | --- |

Severity levels:
- **Blocker:** Contradiction or omission that breaks schema, payments, permissions, data safety, or downstream stages. Must resolve before approval.
- **Should Fix:** Ambiguity that causes buggy implementation or flaky tests.
- **Suggestion:** Wording, organization, or polish.

When traceability was checked, add a table listing **broken chains only** per `references/traceability.md`. Ask the user whether to proceed in recommended priority order or pick a group.

## Step 4: Resolve & Update

In batches of up to 4 questions:
1. Present options clearly.
2. Once chosen, propose exact multi-file edits (updating BR, enum, endpoint, model, and screen together to prevent drift).
3. Apply approved edits and update `updated` frontmatter dates; recommend `/adr` for major architectural changes.
4. Record unresolved items under Open Questions; mark dismissed findings as "kept as-is".

## Completion

1. Re-run Step 1 mechanical & traceability checks on modified files to verify no new contradictions were introduced.
2. Report counts by severity (resolved, deferred to Open Questions, kept as-is, remaining), open **Blockers**, files ready for approval, and recommended ADRs.
3. Remind the user to manually switch `status: draft` -> `status: approved` only when zero Blockers remain.
