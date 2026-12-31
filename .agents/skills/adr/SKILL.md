---
name: adr
description: Write a new Architecture Decision Record (ADR) in docs/dev-logs/adr/ for a technical decision, or write an ADR superseding an accepted one. Use when the user runs /adr, wants to record a decision, change an approved technology or approach, or when an agent needs to alter an accepted ADR.
argument-hint: "[decision to record, or ADR number to supersede]"
---

# ADR — Record a Technical Decision

> **Output language:** Write all ADR content and responses in **English by default**, unless the user explicitly asks for Vietnamese.

## When an ADR Is Needed

Write an ADR when a decision is hard to reverse or impacts multiple modules: programming language, framework, ORM, authentication strategy, deployment target, file storage, layering changes, or API/database conventions.

Do not write an ADR for local implementation details inside a single module (such as variable naming or helper structure). If asked for one, tell the user an ADR is unnecessary.

## Steps

1. **Understand the decision.** Ask briefly for missing context: what the problem is, which options were considered, which option is chosen, and why. Maximum 4 questions per turn. Never invent rationale the user did not state.
2. **Check existing ADRs.** Read files under `docs/dev-logs/adr/`. If this decision changes an `accepted` ADR, mark it as a superseding ADR and record the old ADR number in `supersedes`.
3. **Create the file.** Copy `docs/dev-logs/adr/adr-template.md` (or use standard ADR sections: Context, Decision, Alternatives, Consequences) into `NNNN-<short-slug>.md` using the next sequential number and lowercase hyphenated slug. Remove template comments and set `status: proposed`.
4. **Do not modify the old ADR yet.** Only change the old ADR's `status` to `superseded` after the user approves the new ADR.
5. **List follow-up work** under Consequences: updates needed in `STACK.md`, architecture docs, or `.agents/rules/`. Do not perform those follow-up edits during the ADR turn unless explicitly asked.

## Completion

Report: path to the new ADR, which ADR it supersedes (if any), and the follow-up checklist. Remind the user to review and manually change `status: proposed` to `status: accepted`.
