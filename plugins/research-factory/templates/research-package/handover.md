---
title: Handover — {{TITLE}}
slug: {{SLUG}}
date: {{DATE}}
type: research-package
status: seed
---

# Research Package — Handover / State

> **What this is:** the resume point for this research deliverable. If you are a fresh session
> picking this up, read this file first, then `research-brief.md`, `deliverable-spec.md`, and
> `reports/dossier.md`, and proceed at **Phase C** below.
>
> **Method:** this package follows the `research-package` skill of the research-factory plugin.
> The dossier and the assembled deliverable live in `reports/`.

## Original request

<!-- The requester's ask that started this, verbatim where possible. -->

## Decisions locked in Phase A

- **Mission:** `<one sentence>`
- **Scope / breadth:** <IN: … / OUT: …>
- **Coverage:** <which categories, traditions, or dimensions are in play>
- **Verification bar:** <what must be sourced to a primary origin; misconceptions to correct>
- **Output shape:** <see `deliverable-spec.md`>

## Phase B — how the research is / was run

- **Engine:** claude.ai research mode (research never runs from Claude Code)
- **Prompt used:** <path under `prompts/`>
- **Output format required:** Markdown (plain text/file — NOT PDF or Word).
- **Status:** `PENDING` — brief not yet run
  <!-- On completion: RECEIVED — dossier saved to reports/dossier.md on YYYY-MM-DD -->

## To resume at Phase C (assembly) — works in a cold session

1. Read this file, `research-brief.md`, `deliverable-spec.md`, and `reports/dossier.md`.
2. Assemble the dossier into the structure defined by `deliverable-spec.md`. Do **not** keep the
   dossier's native report shape — fill the scaffold. This is the whole point.
3. Use **plain headings** (avoid `/` and `&`) so every ToC anchor resolves.
4. If you curate items out, **say which and why** — no silent cuts.
5. Run the acceptance checklist in `deliverable-spec.md` as a **hard gate**: tick each box
   `[x]` there with one line of evidence, or mark it FAILING and loop back to assembly.
6. Write the final `.md` to `reports/`; strip the checklist and guidance comments from it, and
   flip its frontmatter from `status: draft` to `status: final`.
7. Run `research-gate <this folder>` until it passes, then set `status: done` here and in the
   README.

## Log

<!-- Append-only. One line per session: what happened, what's next. This is how a cold session
     learns what the last one was thinking. -->

- {{DATE}} — package scaffolded.
