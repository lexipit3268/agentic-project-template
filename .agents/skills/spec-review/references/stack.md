# Stage 2 Checklist — Tech Stack

Documents: `STACK.md`, `docs/dev-logs/adr/*.md`, `docs/techs/decision-checklist.md` (if present). Cross-check against `PRODUCT.md` and `docs/business/business-rules.md`.

## Mechanical Checks

### Completeness & Alignment
- Every ADR-marked category has a corresponding ADR in `docs/dev-logs/adr/`.
- Every choice in `STACK.md` matches an active (non-`superseded`) ADR.
- Every approved library serves a chosen stack component; no duplicate libraries for the same concern without rationale.
- No library appears in both "Approved Libraries" and "Rejected / Not Used".
- Any blank stack cell is tracked under Open Questions.
- Every pinned version has a verified source (or is left blank under Open Questions).
- Every ADR includes Context, Alternatives considered, Decision, and Consequences (flag ADRs missing rejected alternatives).

### Business Coverage
Verify `STACK.md` addresses every requirement implied by business docs (or explicitly records it under Open Questions):
- Scheduled/delayed jobs (auto-expiry after N days).
- Long-running or slow workloads (AI, media processing, email queues).
- File/media uploads (storage target, size limits, access control).
- Payments (specific gateway/sandbox and webhook verification).
- Notifications (in-app, email, realtime transport if needed).
- Multi-criteria search/filtering (DB native vs dedicated search engine).
- Auth (session/JWT strategy, refresh tokens, password reset).
- AI (provider, model, cost bounds, offline/error fallback).
- Localization, currency, and timezone constraints from `PRODUCT.md`.

### Constraint Fit
- Choices fit team size, skillset, and timeline; flag unfamiliar tech with no ramp-up plan.
- Paid services, GPU, or high-storage items note cost or free-tier limits.
- Downstream implications cover backend layering, response envelope, frontend API client, testing, and migration ownership.

## Probe Patterns

| Pattern | Probe Question |
| --- | --- |
| Exit path | If a third-party service changes pricing or shuts down, what replaces it and at what effort? |
| Free-tier caps | What are the request, storage, and runtime limits, and could demos exceed them? |
| Team skill | Who already knows this stack, and how much learning time is budgeted? |
| Local dev | Can every developer run the full stack locally, or does it require cloud services? |
| Shared DB | Is the dev DB local per developer or shared, and who runs migrations? |
| Secrets | Where are API keys and connection strings stored and how are they kept out of git? |
| Sandboxes | Do payment and AI integrations have safe test modes without real charges? |
