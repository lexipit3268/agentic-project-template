---
name: dod-check
description: Audit current changes against the Definition of Done before reporting completion or opening a PR by running real verification commands per modified area, checking companion docs, secrets, and agent config sync, and reporting a pass/fail table. Use when the user runs /dod-check, asks if work is done, or prepares a PR. Read-only — never edits code or commits.
argument-hint: "[base branch to compare against, default main]"
---

# DoD Check — Definition of Done Verification

> **Output language:** Write all audit tables, findings, and responses in **English by default**, unless the user explicitly asks for Vietnamese.

Act as the final verifier. **Report only what you actually verified by running commands or reading code.** Never edit code and never commit. Report defects so the user decides how to fix them.

## Step 1: Identify Changed Scope

1. Read `docs/standards/definition-of-done.md` (if present) and `STACK.md`.
2. List all changed files against the base branch (default `main`), including uncommitted and untracked files:
   - `git diff --name-only <branch>...HEAD`
   - `git status --porcelain`
3. Group changes by area: frontend, backend, database/migrations, docs, `.agents/` / tooling, `DESIGN.md`, and other.
4. If the repo has no git history or no changes, report that and stop.

## Step 2: Run Area-Specific Checks

Execute real commands and record exact command + outcome. If a check cannot run, state the exact reason.

| Modified Area | Verification Command / Check |
| --- | --- |
| Frontend (`frontend*/`) | Run package manager lint, type-check, and production build (`pnpm run lint`, `pnpm run build`) |
| Backend (`backend/`, Rust/Node/Python) | Run lint, compiler check, and relevant unit/integration tests (`cargo test`, `pytest`, etc.) |
| Database / Migrations | Validate migration syntax/schema and confirm schema ownership rules |
| `DESIGN.md` | Run `node scripts/design/contrast.mjs` (if present) |
| All changes | Scan staged/changed files for secrets (`gitleaks` if installed, plus manual diff inspection) |

When UI files changed and a dev server is available, verify with `e2e-browser`: no horizontal overflow at 320px, snapshots at 375/768/1280px, and zero console errors.

## Step 3: Code & Spec Audit (Changed Files Only)

- **Secrets & leftovers:** API keys, passwords, committed `.env` files, stray debug logs, dead commented-out code.
- **Design system:** Hardcoded colors/shadows bypassing `DESIGN.md` tokens in UI files.
- **Dependencies:** New imports or package additions not approved in `STACK.md`.
- **API contract:** New or changed backend routes without matching updates in `docs/api-spec/api-spec.md`.
- **Enums:** New status/enum values missing from `docs/business/enum.md`.
- **Screens:** New pages missing from `docs/ui-ux/page-map.md` or `docs/ui-ux/pages/`.
- **Authorization:** New protected routes missing auth or RBAC checks.

## Step 4: Report

Output a structured table grouped by DoD category:

| Category | Check | Status | Evidence |
| --- | --- | --- | --- |
| Code | Frontend lint & build | Pass / Fail / N/A / Not Run | Exact command + output summary or `file:line` |

Follow the table with:
1. **Must fix before PR:** Every failed item with exact `file:line`.
2. **Could not verify:** Skipped checks and why (e.g., DB offline, tool not installed).
3. **Suggested English Conventional Commit message** and a concise "Verification Performed" snippet ready for a PR description.

Never declare work "done" while any Code or Testing check fails or remains unverified.
