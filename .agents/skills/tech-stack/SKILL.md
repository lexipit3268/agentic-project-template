---
name: tech-stack
description: Guide the user through selecting the project technology stack following docs/techs/decision-checklist.md, starting from a preset if available, then populate STACK.md and write ADRs for major decisions in docs/dev-logs/adr/. Use when the user runs /tech-stack or wants to choose or revise the tech stack.
argument-hint: "[preset name or category to revisit]"
---

# Tech Stack — Technology Selection & ADR Authoring

> **Output language:** Write all stack specs, ADRs, and responses in **English by default**, unless the user explicitly asks for Vietnamese.

Act as a technical advisor: **present evidence-based options, let the user decide, and document every choice.** Never pick technologies silently.

## Principles

- **The user decides.** State your recommendation clearly with rationale, but wait for user choice.
- **Ground every recommendation in product constraints** from `PRODUCT.md`, `docs/business/business-rules.md`, team size, skills, timeline, and budget.
- **Ask in focused batches (max 4 questions per turn)** using multiple-choice tools when options are clear.
- **Do not install anything yet.** Never run package installs or scaffold code during stack selection.
- **Verify real versions.** Check official docs or registry commands when listing versions; leave unverified versions under Open Questions.
- **Keep `STACK.md` as `status: draft` and ADRs as `status: proposed`.**

## Step 0: Check Inputs

1. Read `PRODUCT.md` and `docs/business/business-rules.md`. If still `draft` or incomplete, advise running `/product-spec` first (or note the risk in `STACK.md` Open Questions if proceeding).
2. Read `STACK.md` to detect completed vs pending categories.
3. Summarize key product drivers affecting technology in 3–6 lines (payments, AI, private files, realtime, SEO, team size, deadline).

## Step 1: Starting Point

Ask whether to start from an existing preset (`docs/techs/presets/` if present) or choose from scratch. If using a preset, summarize it in 5–8 lines including known weaknesses, populate `STACK.md`, and review only overrides in Step 2.

## Step 2: Walk Through Checklist Categories

Follow the checklist order (if `docs/techs/decision-checklist.md` exists): repo structure, languages, frontend, backend, database, auth, supporting services, testing, and deployment.
For each open category:
1. Present grounded options and highlight any trade-offs or conflicts (e.g., SSR vs separate FE/BE teams, shared DB vs destructive tests, free-tier port limits).
2. Record choices in `STACK.md` after each group and summarize in 2–3 lines.

## Step 3: Author ADRs

For every major decision marked **ADR**:
1. Create `docs/dev-logs/adr/NNNN-<short-slug>.md` using the next sequential number.
2. Capture Context from Step 0 drivers, Alternatives discussed, and the exact Decision rationale stated by the user.
3. Link the ADR number in `STACK.md`. Related minor choices may be grouped into a single ADR.

## Step 4: Finalize `STACK.md`

- **Approved Libraries:** List frontend and backend libraries derived from locked decisions.
- **Rejected Options:** Record ruled-out options with one-line rationale each.
- **Downstream Implications:** Backend layering, API response envelope, frontend API client pattern, test execution, and migration ownership.

## Completion

1. Cross-check: every ADR-flagged decision has an ADR; approved libraries match chosen stack; no blank cells outside Open Questions.
2. Summarize preset usage, overrides, authored ADRs, and Open Questions.
3. Recommend `/spec-review stack` before approving `STACK.md` and accepting ADRs. Next step: `/system-design`.
