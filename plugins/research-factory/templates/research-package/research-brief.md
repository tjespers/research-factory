---
title: Research brief — {{TITLE}}
slug: {{SLUG}}
date: {{DATE}}
---

# Research brief — {{TITLE}}

<!--
  THE MASTER COPY OF WHAT TO FIND OUT. It is not pasted anywhere itself: each run gets a
  self-contained prompt in prompts/brief-NNN-<slug>.md, made from this file, because the research
  engine cannot read this folder. Change this file first when the mission moves, then carry the
  change into every prompt that has not run yet.

  It contains NO layout instructions. Those live in deliverable-spec.md and are never shown to the
  engine. Folding the output shape into the research question makes a research tool typeset
  instead of research.

  A worked example of the questions and verification bar is bundled with the research-package
  skill of the research-factory plugin (references/example-brief.md in the skill's folder).

  No numeric length targets, here or in any prompt.
-->

## Mission

<!-- ONE sentence. The outcome, not the process. -->

## Audience and purpose

<!-- Who reads the result, how expert they are, what they already know and use, and what decision
     or action it feeds. What the reader already runs is the comparison baseline: name it. -->

## Scope

**In scope:**

-

**Out of scope:**

-

## Already established

<!-- Optional. What an earlier package, an experiment or the requester already knows. Every
     prompt carries it as "established, go past it", never as "settled". Delete if empty. -->

## Core questions

<!-- Numbered. Vague questions produce vague findings, and the acceptance checklist verifies each
     one is answered. Mark any question that needs a count across public repositories as
     (census): it goes to verification in Phase C, not to a research run. -->

1.
2.
3.

## Verification bar

Every claim in a dossier carries exactly one tier:

- `[DOCUMENTED]`: first-party material (the project's own docs, code, release notes, maintainer
  statements). Must carry a URL.
- `[OBSERVED]`: third-party material or real use (articles, public repositories, issues, talks).
  Must carry a URL and say what kind of source it is.
- `[OBSERVED — absence]`: searched for and not found. Must say where the search went.
- `[EXTRAPOLATED]`: reasoned from adjacent evidence. Must say what it reasons from and why that
  holds.

<!-- Add what must trace to a primary source, what may stay directional, and any misconceptions
     the research should correct. -->

-

## Standing guards

<!-- Every prompt carries all three. Fill in what applies to this subject. -->

**Name collision.** <!-- The official addresses (domains, repositories, package names) that are
the subject. Anything else wearing the same name is flagged, not cited. -->

**Cut lines.** <!-- When the subject has versions: one row per release that reworked a surface,
with its date. The first run establishes them; every later prompt carries the table and asks for a
"sources against the cut lines" table back. Write "none" if the subject has no versions. -->

| Surface | Reworked in | Date | Before this, sources describe |
| --- | --- | --- | --- |
| | | | |

**Which way each source leans.** Every source is labelled by the direction of its interest on each
dimension (independent, vendor-adjacent, self-reporting). A maintainer's own talk or post is
vendor-adjacent.

## Standing comparison question

<!-- Optional. When the reader has a baseline, every run answers this for its own dimensions only:
     "Where does the subject differ from <baseline> on this dimension, and what does that cost or
     buy in practice?" Delete if there is no baseline. -->

## Seed material

<!-- Known sources and candidate items, marked "validate and extend", never "accept". The links
     themselves live in sources/links.md. -->

-

## The research runs

<!-- One run per group of questions that depend on each other, ground truth first. A narrow
     question needs one run. The "feeds" column is provisional: each run rewrites the next, and
     the live mapping is kept in handover.md. Runs are strictly sequential; the research-package
     skill describes the loop. -->

| Run | Prompt | Covers questions | Feeds sections |
| --- | --- | --- | --- |
| 001 | `prompts/brief-001-<slug>.md` | | |

**Sent to verification instead of a run:** <!-- census questions, and anything settled by running
something (experiments/). Write "none" if there are none. -->
