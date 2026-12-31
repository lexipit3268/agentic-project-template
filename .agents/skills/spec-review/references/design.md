# Stage 4 Checklist — UI & Design System

Documents: `DESIGN.md`, `docs/ui-ux/page-map.md`, `docs/ui-ux/pages/*.md` (excluding `_page-spec-template.md`). Cross-check with `user-stories.md`, `rbac-matrix.md`, `enum.md`, `api-spec.md`, and `PRODUCT.md`.

## Mechanical Checks

### Design System (`DESIGN.md`)
- Every text-on-surface color pair has verified contrast results meeting the target WCAG level (flag untested pairs).
- Semantic status colors cover success, warning, error, info, and disabled states.
- Every user-visible enum value has a defined badge/color representation.
- Tokens are named and applied consistently (flag raw hex/px/shadow values inside component rules).
- Interactive states cover hover, visible focus, active, disabled, and loading.
- Motion rules respect `prefers-reduced-motion`.
- Responsive breakpoints cover the smallest viewport required by `PRODUCT.md`.
- Accessibility rules match `PRODUCT.md`.

### Page Map (`page-map.md`)
- Every screen maps to user stories, and every interactive story maps to at least one screen.
- Route guards match `rbac-matrix.md`.
- Every primary role has a user journey traversing only registered screens.
- Every screen links to its spec in `docs/ui-ux/pages/` or explicitly notes pending status.
- No duplicate routes; private detail routes rely on backend ownership checks rather than obscurity.

### Screen Specs (`docs/ui-ux/pages/*.md`)
- Every spec includes purpose, components, actions, UI states, validation/messages, responsive behavior, and acceptance criteria.
- Every API action references an existing endpoint and method in `api-spec.md`.
- Every data-fetching screen defines loading, empty, error, and unauthorized states.
- Every endpoint error code (`400`, `403`, `404`, `409`) has defined UI feedback.
- Form validation matches API request constraints (required, length, format).
- Conditional actions appear only in states allowed by `enum.md` and `BR-*`.
- Irreversible actions (delete, cancel, pay) include confirmation and double-submit prevention.
- Screen acceptance criteria trace directly back to story Gherkin scenarios.

## Probe Patterns

| Pattern | Probe Question |
| --- | --- |
| Extreme data | How does the layout handle very long titles, 1,000+ rows, or broken images? |
| Stale state | If underlying data changes while the screen is open, what happens on submit? |
| Slow network | For 10-second operations, how is progress shown and duplicate submission blocked? |
| Small viewports | How do multi-column tables, drag-and-drop, or canvases behave at 375px? |
| Keyboard & SR | Can primary flows complete via keyboard alone with announced error messages? |
| Multi-role switch | How does a user with multiple roles switch workspace contexts cleanly? |
| Back & refresh | Do browser back/refresh actions mid-form preserve safe state without duplicate writes? |
