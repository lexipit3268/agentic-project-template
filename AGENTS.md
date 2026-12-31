# AGENTS.md — {{PROJECT_NAME}} Project Rules & Agent Routing

> Central operating manual for AI Coding Agents (`Antigravity`, `Claude Code`, `Codex`) working on **{{PROJECT_NAME}}**.

## 1. Single Source of Truth

| Document | Role |
| :--- | :--- |
| `PRODUCT.md` | Product vision, users, MVP scope, and acceptance criteria |
| `STACK.md` | Approved technology stack and runtime constraints |
| `DESIGN.md` | Design system tokens, typography, color contrast, and motion rules |
| `docs/business/business-rules.md` | Business rules (`BR-*`) and state lifecycles |
| `docs/business/enum.md` | Canonical `snake_case` enums |
| `docs/architecture/rbac-matrix.md` | Roles, permissions, and ownership rules |
| `docs/architecture/system-architecture.md` | Module boundaries and system flows |
| `docs/api-spec/api-spec.md` | Canonical REST/RPC API contract |
| `docs/database/database-design.md` | Database ERD and table definitions |
| `docs/dev-logs/adr/*.md` | Architecture Decision Records |

## 2. Standard SDLC Workflow (Skills)

1. `/product-spec` -> Define `PRODUCT.md`, business rules, enums, RBAC, and user stories.
2. `/tech-stack` -> Choose stack in `STACK.md` and record key ADRs (`/adr`).
3. `/system-design` -> Design architecture, ERD, and API specification.
4. `/design-system` -> Establish tokens and contrast checks in `DESIGN.md`.
5. `/spec-review` -> Cross-check specs for contradictions or gaps before coding.
6. `/backend-module` & `/screen-spec` -> Implement vertical slices with `/api-sync` and `/e2e-browser`.
7. `/dod-check` -> Verify real build/tests/docs/secrets before `/git-commit` or `/git-merge`.

## 3. Hard Rules

1. Never auto-commit or auto-push without explicit user instruction (`/git-commit`).
2. Never commit `.env`, credentials, API keys, or local caches.
3. Keep code and specs synchronized in the same change set.

<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call.
- **Shell** (always works): `codegraph explore "<symbol names or question>"`.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->
