# Stage 1 Checklist — Business & Requirements

Documents: `PRODUCT.md`, `docs/business/business-rules.md`, `docs/business/enum.md`, `docs/architecture/rbac-matrix.md`, `docs/requirements/user-stories.md`.

## Mechanical Checks

### States & Enums
- Every arrow in `business-rules.md` `stateDiagram-v2` exists in `enum.md` "Transitions To", and vice versa.
- Every state in diagrams matches `enum.md` spelling verbatim.
- Every state machine has a terminal state; states with empty transitions must be genuine terminal states.
- Waiting states (pending approval, pending payment) without a timeout or auto-transition are flagged as **stuck-state risks**.
- Duplicate enums describing the same lifecycle are flagged as **duplicate sources of truth**.
- Computed/derived states (e.g., out-of-stock derivable from inventory count) stored redundantly as status columns are flagged.
- Mid-flight cancellation states are defined for every multi-step entity lifecycle.
- "Open Questions" is not marked "None" while unresolved gaps exist.

### Rules, RBAC & Stories
- Every Must-Have MVP feature in `PRODUCT.md` maps to at least one `BR-*` rule and one user story.
- Every feature mentioned anywhere (roles, RBAC, positioning) either has a `BR-*` rule or is explicitly listed under Out-of-Scope.
- Every `BR-*` rule is referenced by at least one story, and every referenced `BR-*` ID exists.
- Autonomous/exception `BR-*` behaviors (auto-expiry, cancellation, account lock) have explicit test scenarios.
- Every conditional `*` cell in `rbac-matrix.md` has a backing `BR-*` rule or constraint note, and permissions never contradict `BR-*`.
- Every role in user stories exists in `rbac-matrix.md`; no single RBAC row merges resources with different permission models.
- Every event requiring another party's action has a defined notification type.
- Lockable/suspendable entities have status values and `BR-*` rules specifying downstream data impact.

### Stories & Acceptance Criteria
- **INVEST:** One primary role and goal per story; split stories bundling 2+ roles or 3+ unrelated features.
- At least one happy-path scenario and one blocked/error scenario per story.
- Every scenario tests one behavior with explicit `Given` / `When` / `Then` (no vague `Then` like "appropriate error" — require exact HTTP code `400/401/403/404/409`, new state, or payload).
- Priority tiers are balanced (flag if >= 80% share the same priority).
- Baseline flows in scope (signup, login, password reset, profile) have stories.

### Scope
- Roadmap phases in `PRODUCT.md` align with MVP Must-Haves.
- Features requiring capabilities outside stated project goals are flagged as **scope risks** (never silently cut).

## Probe Patterns

| Pattern | Probe Question |
| --- | --- |
| Split records | When one action creates multiple child records (split orders/schedules), how are totals, fees, discounts, and partial cancellations handled? |
| Partial actions | Are partial refunds/cancellations allowed, and how does parent status reflect them? |
| Silent actor | If a required party never responds, after how long does the system auto-resolve? |
| Deadlines | How long does each cancellation/edit/dispute window stay open before becoming final? |
| Money | At what exact event does each payment method mark as paid, and who handles refunds? |
| Scarce resources | When is inventory/capacity reserved, decremented, and released under concurrent requests? |
| Edit after use | If an owner edits active data (published item, active order), what happens to existing references and approval status? |
| Deletion | For records with foreign-key history, is deletion soft-archive or hard-delete, and who can still view them? |
| Multi-role self-action | Can a user holding multiple roles act on their own data across roles? |
| Abuse & disputes | Who can report/dispute, what rate limits apply, and what rights does the reported party have? |
| External failure | When AI, payment gateway, or storage fails or stalls, which flows degrade gracefully vs block? |
| Private data | Who can view sensitive files/data, how are links scoped, and how is access revoked? |
