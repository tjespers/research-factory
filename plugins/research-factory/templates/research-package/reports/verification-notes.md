---
title: Verification notes — {{TITLE}}
slug: {{SLUG}}
date: {{DATE}}
status: pending   # done once every check has a verdict, or skipped (say why below)
---

# Verification notes — {{TITLE}}

<!--
  WRITTEN BY PHASE C SESSION 1, a fresh Claude Code session that is thrown away afterwards.
  Everything here is read first-hand: clones, gh for what only lives on the hosting site (say so
  when you use it), and experiments. No web fetching, no research runs, no subagent summaries.

  If this package skips verification, set status: skipped and replace everything below with one
  paragraph saying why. research-gate refuses status: pending.
-->

**Verified against:** <repository> at commit `<full SHA>`, committed <ISO date>
**Method:** <how it was read: shallow clone, gh, which experiments>

**This file outranks every dossier wherever they disagree.**

## Summary

| # | Check | Verdict |
| --- | --- | --- |
| 1 | | CONFIRMED / CORRECTED / UNRESOLVED |

## Claims that did not survive

<!-- One line each: what the dossiers said, what is true, and the deliverable sections that must
     not repeat it. Assembly reads this list before anything else. -->

## 1. <check>

<!-- Order the checks by priority: the ones the deliverable cannot ship without come first. -->

**Verdict:** CONFIRMED / CORRECTED / UNRESOLVED

**Evidence:** the quoted lines that settle it, with `path/to/file:line`.

**If corrected:** what the dossiers said, what is actually true, and which deliverable sections
depend on it.

**If unresolved:** what was looked at and why it did not settle the question. Do not reason your
way to a verdict the files do not support.
