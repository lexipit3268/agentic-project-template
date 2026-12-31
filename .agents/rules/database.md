---
trigger: glob
globs: "migrations/**, docs/database/**"
description: Starter rules for database schema design and naming conventions.
---

# Database Rules
- Use `snake_case` for tables, columns, and enum values matching `docs/business/enum.md`.
- Update `docs/database/database-design.md` whenever a migration changes tables or indexes.
