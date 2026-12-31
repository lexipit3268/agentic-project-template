---
name: design-system
description: Interview the user to establish visual identity, color palette, typography, radii, elevation, motion, and layout, then populate DESIGN.md and verify WCAG contrast via script. Use when the user runs /design-system or wants to define or refine colors, fonts, or UI styling.
argument-hint: "[section: identity, colors, typography, shapes, motion, layout]"
---

# Design System — Define Visual & Interaction Language

> **Output language:** Write all design specs, token rationales, and responses in **English by default**, unless the user explicitly asks for Vietnamese.

Act as a design consultant: **propose reasoned options, let the user choose, then document the decision.** Never pick brand colors or fonts silently on the user's behalf.

## Principles

- **Respect existing token names** declared in `DESIGN.md` frontmatter. Fill values; ask before introducing new tokens.
- **Tie every proposal to `PRODUCT.md`:** target users, brand tone, and primary device class.
- **Reject generic AI UI slop** (cliché purple-blue gradients, unjustified default fonts, nested redundant cards, decorative rainbow glows).
- **Verify contrast with real tooling.** Never claim a color pair passes WCAG AA without running the contrast script.
- Ask in focused groups (max 4 questions per turn, using multiple-choice prompts when options are clear) and save to `DESIGN.md` after each group.
- Keep `status: draft`; only the user switches it to `approved`.

## Step 0: Check Inputs

Read `PRODUCT.md` (Users, Brand Commitments, Product Principles, Accessibility) and `STACK.md` (Frontend). If brand commitments are missing, ask briefly for the product name, 3 adjectives for the desired feel, and any required or banned colors.

## Interview Groups

### 1. Visual Identity
Propose 2–3 distinct directions (north-star statement, tactile feel, and reference products). After selection, document 3–4 design principles and visual language rules.

### 2. Color Palette (`colors` frontmatter)
1. Ask for primary brand direction, then present 2–3 complete palettes mapped to exact token names with brief rationale.
2. Write chosen values into `DESIGN.md` and run `node scripts/design/contrast.mjs` (if present).
3. Adjust any failing text/surface pairs until all text combinations reach `>= 4.5:1` (WCAG AA). Explicitly mark non-text accent tokens (dots, borders, icons).

### 3. Typography (`typography` frontmatter)
Propose 2–3 typefaces supporting the required character sets, with loading source, base size, and modular scale.

### 4. Shapes, Elevation & Icons (`rounded`, `shadow`)
Define border-radius tiers, shadow elevation levels, and icon library aligned with `STACK.md`.

### 5. Motion
Define motion intensity by area (public, workspace, admin) and named presets (duration, easing, reduced-motion handling) using libraries approved in `STACK.md`.

### 6. Layout
Define container widths, spacing rhythm, navigation shells, and responsive breakpoints aligned with `docs/ui-ux/page-map.md`.

## Completion

1. Run `node scripts/design/contrast.mjs` (if available) and include its exact output.
2. Remind the user to synchronize frontmatter tokens with the frontend CSS/theme source file whenever updated.
3. Summarize identity direction, primary colors, typography, contrast results, and any remaining open items.
4. Recommend running `/spec-review design` once `docs/ui-ux/page-map.md` and page specs exist.
5. Remind the user to review and manually set `status: approved`. Next step: populate `docs/ui-ux/page-map.md` and use `/screen-spec`.
