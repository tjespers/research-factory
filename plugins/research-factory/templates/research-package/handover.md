---
title: Handover — {{TITLE}}
slug: {{SLUG}}
date: {{DATE}}
type: research-package
status: seed
---

# Research package — handover

> **What this is:** the resume point for this package. A fresh session reads this file first, then
> `research-brief.md` and `deliverable-spec.md`, and picks up wherever the run ledger and the log
> say it stopped.
>
> **Method:** the `research-package` skill of the research-factory plugin. Runs are strictly
> sequential, each dossier is filed verbatim in `reports/` and folded forward into the prompts
> that have not run yet.

## Original request

<!-- The requester's ask that started this, verbatim where possible. -->

## Decisions locked in Phase A

- **Mission:** `<one sentence>`
- **Reader and baseline:** <who reads it, and what they already run>
- **Scope:** <IN: … / OUT: …>
- **Verification bar:** <what must be sourced to a primary origin; misconceptions to correct>
- **Run plan:** <how many runs and why; see research-brief.md>
- **Output shape:** <see `deliverable-spec.md`>

## Run ledger

<!-- One row per research run. State: drafted, ready, run, filed. A re-run adds a row (NNNa, NNNb)
     and keeps both dossiers. Research never runs from Claude Code. -->

| Run | Prompt | Dossier | Feeds | State |
| --- | --- | --- | --- | --- |
| 001 | `prompts/brief-001-<slug>.md` | `reports/dossier-001-<slug>.md` | | drafted |

## What each run changed

<!-- Filled in when a dossier is folded forward: what it established, and what that changed in the
     prompts still to run (questions repointed, rewritten or dropped). -->

## Question-to-section map

<!-- Which core questions feed which deliverable sections, and from which dossier. Provisional
     until assembly, which turns it into the coverage map and flags thin sections. -->

## Contradictions log

<!-- APPEND-ONLY. Never edit an entry in place; add beneath it, dated. One entry per disagreement
     between dossiers, or between a dossier and the subject's own documentation: what each side
     says, which sections depend on it, and the verification task it became. A dossier that
     contradicts an earlier dossier goes first: the fold-forward carried something wrong. -->

## Verification tasks

<!-- Load-bearing claims that reached a dossier through an intermediary, census questions, and
     contradictions. Each: the claim, why it is in doubt, the sections that depend on it. -->

## Phase C: two fresh sessions

**`reports/verification-notes.md` outranks every dossier wherever they disagree.**

1. **Verification** (`prompts/session-NNN-verification.md`): a fresh session, thrown away after.
   It works through *Verification tasks* above from source (clones, `gh`, experiments), with no
   web fetching, and writes `reports/verification-notes.md`. If this package skips it, that file
   says `status: skipped` and why.
2. **Assembly** (`prompts/session-NNN-assembly.md`, written after verification): a fresh session in
   plan mode. It reads `README.md`, `deliverable-spec.md`, this file, the verification notes and
   every dossier in full, puts the coverage map into *Question-to-section map* above, and only then
   writes the deliverable to `reports/`, section by section, starting at `status: draft`.
3. **Gate**: the acceptance checklist in `deliverable-spec.md`, ticked with evidence, then
   the plugin's `research-gate` on this folder until it passes (the research-package skill's
   Phase D gives the command).

## Gate result

<!-- Filled at Phase D: the checklist outcome, what the gate made you change, and the
     research-gate line. -->

## Known weak points

<!-- What the deliverable could not settle or rests on thin evidence, for whoever picks this up
     next. Not the same as the deliverable's own "could not establish" section: this one is for
     the operator. -->

## Log

<!-- Append-only. One line per session: what happened, what's next. This is how a cold session
     learns what the last one was thinking. -->

- {{DATE}}: package scaffolded.
