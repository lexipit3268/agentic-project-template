---
name: screen-spec
description: Write a frontend page specification in docs/ui-ux/pages/, obtain user approval, then build the screen to spec and verify responsiveness with e2e-browser across multiple viewports. Use when the user runs /screen-spec, wants to build a new page, or wants to rebuild an existing screen from spec.
argument-hint: "<page-name or route>"
---

# Screen Spec — Specify First, Build Second

> **Output language:** Write all page specs, reports, and responses in **English by default**, unless the user explicitly asks for Vietnamese.

Mandatory order: **spec -> approval -> implementation -> browser verification -> doc sync**. Never write screen code before the spec is approved.

## Step 0: Check Inputs

1. Read `docs/ui-ux/page-map.md`, `DESIGN.md`, `docs/api-spec/api-spec.md`, `docs/requirements/user-stories.md`, and `docs/architecture/rbac-matrix.md`.
2. If the screen is missing from `docs/ui-ux/page-map.md`, propose adding it first (ask for area, route path, and auth guard).
3. If `DESIGN.md` is still `draft` or missing required tokens, report it and suggest running `/design-system` first.
4. If a spec already exists in `docs/ui-ux/pages/`, read it. If already `approved`, jump to Step 3.

## Step 1: Write the Page Spec

1. Copy `docs/ui-ux/pages/_page-spec-template.md` to `docs/ui-ux/pages/<screen-name>.md`.
2. Populate strictly from approved sources:
   - UI sections and actions from related user stories.
   - API endpoints only from `docs/api-spec/api-spec.md` (if an endpoint is missing, flag it explicitly — never invent URLs).
   - Per-action permissions from `docs/architecture/rbac-matrix.md`.
   - Acceptance criteria from Gherkin scenarios.
3. Ask the user for open UX decisions instead of guessing (max 4 questions per turn): button icons, motion presets, layout variants, and empty-state copy.
4. Update the Spec column in `docs/ui-ux/page-map.md` to `draft` with a link.

## Step 2: Approval

Summarize the spec in 5–10 lines and request approval. **Proceed to Step 3 only after the user approves** (and switches or authorizes switching `status: approved`).

## Step 3: Build the Screen

Follow `.agents/rules/` frontend and design rules:
- Reuse existing design-system components first; announce before creating new shared components.
- Register the route cleanly using project routing conventions.
- Call APIs only through the typed API client layer; add missing client methods if needed.
- Implement all states defined in the spec: loading, empty, error, and unauthorized.
- Use only tokens, icons, and motion presets approved in `DESIGN.md`.

## Step 4: Browser & Build Verification

1. Run frontend lint and production build (`pnpm run lint`, `pnpm run build`).
2. When a dev server is running, verify via `e2e-browser`:
   - `open <url>` and inspect DOM structure (`snapshot`).
   - Resize to `320x800` (verify zero horizontal overflow) and capture snapshots at `375x812`, `768x1024`, `1280x800`.
   - Walk through each acceptance criterion (clicks, form submission, feedback states).
   - Check browser console for zero runtime errors, then close cleanly.
3. If any check cannot run, state the exact reason — never fabricate results.

## Step 5: Sync Documentation

- Update the page spec if implementation diverged and explicitly call out differences.
- Update `docs/ui-ux/page-map.md` if route or guard changed.
- Register any newly created shared component in `DESIGN.md`.

## Completion

Report: spec path, created/modified code files, lint/build results, viewport and acceptance checks, and remaining tasks. Suggest an English Conventional Commit message; never auto-commit.
