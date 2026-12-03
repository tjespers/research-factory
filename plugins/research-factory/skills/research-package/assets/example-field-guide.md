<!--
  ============================================================
  WORKED EXAMPLE · a fully ADAPTED scaffold (study-guide style)
  ============================================================
  This is NOT the generic template — it is one concrete deliverable spec,
  adapted from scaffold-skeleton.md for a specific task ("a practitioner's
  field guide to thinking & ideation patterns"). Read it to see what a
  finished, task-specific scaffold looks like. Do NOT reuse its sections
  (Red-team vs. steel-man, pattern families, etc.) unless the task at hand
  actually is a field guide of thinking patterns. For a new task, start
  from scaffold-skeleton.md and adapt it the way this example was adapted.

  MATCHED PAIR: this is the DELIVERABLE-SPEC half (how the document must look)
  of the same example task whose RESEARCH-BRIEF half (what to find out) is in
  references/example-brief.md. Together they show one task correctly decoupled:
  the brief goes to the research engine; this spec is applied afterward in assembly.

  HOW TO USE (same conventions as the skeleton)
  - This is the scaffold for the ASSEMBLY pass, not the research pass.
    Arrive with a finished research dossier (facts + every source's
    title + URL) and fill the slots below.
  - [BRACKETED TEXT] = a slot to replace.
  - <!-- comments --> = guidance + examples. DELETE them before shipping.
  - *(required)* fields must be filled. *(optional)* fields: keep only if
    they add value; delete the whole line otherwise.
  - SOURCING: attach a footnote [^slug] to every origin / attribution /
    definition claim; the footnote opens **First-party** or **Third-party**.
    Reasoning without a source goes in a "> **Inference" blockquote. If no
    credible source exists, write [NEEDS SOURCE] and mark the claim
    folk/uncertain — never invent an attribution.
  - SCOPE: the chrome (ToC, intro, master table, references) and the
    per-pattern block are TEMPLATED. The selection and NUMBER of patterns
    is DISCOVERY-DRIVEN — add as many entries as the research surfaced;
    do not pad, do not duplicate.
  - Before delivering, run the Acceptance Checklist at the bottom.
  ============================================================
-->

# [TITLE]
<!-- e.g., "A Practitioner's Field Guide to Thinking & Ideation Patterns for LLM-Assisted Brainstorming" -->

> [One-line subtitle / positioning statement.]

## Table of Contents
<!--
  ACTION REQUIRED: working in-document anchor links, MAX 3 heading levels.
  Every ## / ### you want navigable must appear here.
  Anchor format: lowercase, spaces -> hyphens, punctuation dropped.
  USE PLAIN HEADINGS: avoid "/" and "&" in linked headings (they make
  renderer-dependent double-hyphen anchors that break); write "and" instead.
  e.g. "### Red-teaming"  ->  [Red-teaming](#red-teaming)
-->

- [Introduction](#introduction)
- [How the families fit together](#how-the-families-fit-together)
- [The patterns](#the-patterns)
  - [Family: Adversarial](#family-adversarial)
- [Master comparison table](#master-comparison-table)
- [Red-team vs. steel-man](#red-team-vs-steel-man)
- [Combining patterns into workflows](#combining-patterns-into-workflows)
- [How to choose a pattern](#how-to-choose-a-pattern)
- [What this guide could not establish](#what-this-guide-could-not-establish)
- [What was cut](#what-was-cut)
- [References and further reading](#references-and-further-reading)

## Introduction
<!-- What this resource is · who it's for · how to read it. Write TO the reader,
     study-guide voice: clear and substantive, not academic-dry, not breezy. -->

[Introduction.]

## How the families fit together
<!-- Brief orientation + a mind-map. Include the diagram ONLY if it earns its place. -->

```mermaid
mindmap
  root((Patterns))
    Adversarial
      [pattern]
      [pattern]
    Constructive
      [pattern]
```

[1–2 paragraphs introducing the taxonomy.]

## The patterns

<!-- ===================== REPEATING UNIT — one block per pattern ===================== -->

### [Pattern name]
<!-- canonical name; this heading is the ToC anchor target -->

- **Aliases** *(required)*: [a.k.a. ...]
- **Family** *(required)*: [Adversarial · Constructive · Divergent · Convergent · Perspective-shifting · Reflective/Meta · Decision-quality · LLM-native]
- **What it does** *(required)*: [2–4 plain-language sentences.]
- **Origin / provenance** *(required)*: [who coined / popularized it + canonical source.][^slug]
- **When to use it** *(required)*: [concrete situations where it shines.]
- **When *not* to use it** *(required)*: [failure modes, costs, where it misleads or wastes effort.]
- **Trigger with Claude** *(required)*:
  - *Bare trigger:* [keyword or short phrase]
  - *Full instruction:*
    > [Copy-paste-ready sentence the reader can lift straight into a Claude conversation.]
- **Worked micro-example** *(optional)*: [tiny before/after, or a one-line illustration.]
- **Combines well with** *(optional)*: [other patterns + the move the pairing enables.]

<!-- ===================== /REPEATING UNIT ===================== -->

<!-- Repeat the block above for every pattern. Group under "### Family: X" headings
     if that aids navigation; keep the per-pattern heading at one consistent level
     so the ToC anchors resolve. -->

## Master comparison table
<!-- The at-a-glance index. One row per pattern. Keep "what it does" to ONE line. -->

| Pattern | Family | What it does (1 line) | Best for | Primary trigger | Key watch-out |
|---|---|---|---|---|---|
| [name] | [family] | [one line] | [situation] | [phrase] | [main failure mode] |

## Red-team vs. steel-man
<!--
  ACTION REQUIRED: resolve the "are these opposites?" confusion explicitly.
  They are NOT opposites. State the correct relationship, give one correct-usage
  example of each, and recommend a sequence to run them in.
-->

[Prose clarification — the core correction.]

| | Steel-manning | Red-teaming |
|---|---|---|
| What it operates on | [representation of a position] | [stance you take toward it] |
| Its true opposite | [straw-manning] | [blue-teaming] |
| The move | [...] | [...] |
| Correct-usage example | > [...] | > [...] |

**Recommended sequence:** [e.g., steel-man → pre-mortem → red-team → synthesize, with one line on why that order.]

## Combining patterns into workflows
<!-- At least TWO reusable pipelines. A Mermaid flow helps here. -->

**Pipeline 1 — [name]:** [ordered steps].
> [one-message trigger the reader can paste]

**Pipeline 2 — [name]:** [ordered steps].
> [one-message trigger the reader can paste]

```mermaid
flowchart LR
  A[diverge] --> B[structure] --> C[stress-test] --> D[synthesize]
```

## How to choose a pattern
<!-- In-the-moment decision aid: a short "if you feel X → reach for Y" list,
     and/or a decision flowchart. -->

[Decision aid.]

```mermaid
flowchart TD
  Q{What's the problem right now?}
  Q -->|too few ideas| DIV[Divergent family]
  Q -->|messy / too many| CON[Convergent family]
  Q -->|might be wrong| ADV[Adversarial family]
  Q -->|stuck in one frame| PER[Perspective-shifting]
```

## What this guide could not establish
<!-- Every question the research looked into and could not settle, and every
     absence it found ("no source documents X"). Never empty: an honest list
     here is what makes the rest trustworthy. -->

[Open questions and absences.]

## What was cut
<!-- Every dossier finding that did not make the guide, one line each, with the
     reason. No silent curation. -->

[Cut findings.]

## References and further reading
<!--
  Consolidated source list. Footnote definitions live here; they render inline
  where their [^slug] markers appear above.
  Every footnote opens **First-party** (the subject's own material) or
  **Third-party**, optionally qualified (independent, vendor-adjacent), then
  source title + URL. Chicago-style preferred.
-->

[^slug]: **Third-party**, independent. [Source Title](URL), [publication], [date].

---

## Acceptance checklist — verify before delivering
<!-- Run this as a HARD GATE: reproduce it in your final message with every box
     ticked [x] or flagged FAILING. Do not deliver with unaddressed failures.
     Then DELETE this section (or move it to an appendix) — it's a build-time
     gate, not reader content. -->

- [ ] Single downloadable `.md` file (this), not an in-chat report.
- [ ] ToC present, links resolve in-document, ≤ 3 heading levels.
- [ ] Every pattern has all *(required)* fields filled.
- [ ] Red-team & steel-man both covered; relationship explicitly clarified (not left as "opposites").
- [ ] Master comparison table + ≥ 2 workflow pipelines + "how to choose" aid all present.
- [ ] Every trigger phrase sits in a block-quote and is realistic to paste into Claude.
- [ ] ≥ 1 Mermaid diagram included where it genuinely aids understanding.
- [ ] Every cited source appears as a footnote (title + URL) that opens with its source kind; a consolidated references section exists.
- [ ] Reasoning without a source sits in `> **Inference` blocks; no block mixes sourced and reasoned claims.
- [ ] "What this guide could not establish" is present and not empty; "What was cut" lists every dropped finding.
- [ ] Real breadth, including patterns the reader likely doesn't know; no padding or duplicates.
- [ ] Prose reads as an engaging study guide throughout.
