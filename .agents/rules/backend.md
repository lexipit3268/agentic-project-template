---
trigger: glob
globs: "backend/**, migrations/**"
description: Starter rules for backend services, API contracts, and database migrations.
---

# Backend Rules
- Follow the layered architecture defined in `docs/architecture/system-architecture.md`.
- Keep all schema changes in versioned migrations; never edit applied migrations.
- Validate inputs at API boundaries and enforce RBAC/ownership checks on every protected route.
- Never hardcode secrets or commit `.env` files.
