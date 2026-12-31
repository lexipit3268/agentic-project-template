# Cross-Stage Traceability

Individual stage skills check internal consistency. This checklist audits **end-to-end chains across stages** to confirm every business rule is actually realized in the API, database, and UI. Audit only links whose stages have populated content.

## Primary Chain

```
BR -> Story (Scenario) -> Endpoint / Job -> Model & Columns -> Screen -> Acceptance Criteria
```

| Link | Check |
| --- | --- |
| BR -> Story | Every `BR-*` is referenced by a story, and every referenced `BR-*` exists |
| Story -> Endpoint/Job | Every user-triggered scenario maps to an endpoint; every autonomous scenario maps to a job |
| BR -> Endpoint | Every endpoint cites valid `BR-*` IDs; endpoints tracing to neither a BR nor story are flagged as **unscoped features** |
| Endpoint -> Model | Every request/response field maps to matching model columns and data types |
| Story -> Screen | Every interactive story maps to a screen in `docs/ui-ux/page-map.md` |
| Screen -> Endpoint | Every screen action calls a documented endpoint in `docs/api-spec/api-spec.md` |
| Scenario -> Test | Every Gherkin scenario is testable with the designed endpoints and schema |

## Secondary Chains

| Chain | Check |
| --- | --- |
| Enums | `enum.md` -> DB schema type -> API values -> UI labels (exact value set and naming) |
| State transitions | State diagram arrow -> endpoint/job -> `409` guard for invalid transitions -> conditional UI controls |
| Permissions | `rbac-matrix.md` cell -> endpoint auth/ownership check -> frontend route guard |
| Notifications | Notification type in `enum.md` -> producer (endpoint/job) -> persistence model -> UI display |
| Deadlines | Every "N days" / expiry rule in `BR-*` -> locked value or Open Question -> background job -> config/env var |
| Product constraints | Every constraint in `PRODUCT.md` -> concrete enforcement in API, DB, or architecture |
| Technologies | Every tool referenced in architecture, deployment, or screen specs -> approved in `STACK.md` |

## Reporting Format

List **broken chains only** (use `—` for missing links):

| BR | Story | Endpoint / Job | Model & Columns | Screen | Issue |
| --- | --- | --- | --- | --- | --- |

If a chain stops at a stage not yet authored, do not count it as a defect — note "stage not reached yet".
