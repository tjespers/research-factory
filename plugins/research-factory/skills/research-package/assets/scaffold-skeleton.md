<!--
  ============================================================
  SCAFFOLD SKELETON · the generic Pass-C assembly template
  ============================================================
  WHAT THIS IS
  - A deliverable-type-agnostic skeleton. ADAPT it per task: rename sections,
    define the repeating unit's fields, keep only the parts the spec needs.
    See assets/example-field-guide.md for one fully adapted instance.

  HOW TO USE
  - This is the scaffold for the ASSEMBLY pass (Phase C), not research.
    Arrive with a finished dossier (facts + every source's title + URL)
    from the research run and fill the slots below.
  - [BRACKETED TEXT] = a slot to replace.
  - <!-- comments --> = guidance. DELETE them all before shipping.
  - *(required)* slots must be filled. *(optional)* slots: keep only if they
    earn their place; delete the whole line otherwise.
  - EVIDENCE: a sourced claim carries a footnote [^slug] and no tag; the
    footnote opens **First-party** or **Third-party**. A claim established
    by running something carries [verified locally: experiments/<name>].
    Reasoning without a source goes in a blockquote that opens "> **Inference",
    never mixed into a sourced paragraph. A claim from the model alone
    carries [model knowledge]. If a dossier claim lost its source, write
    [NEEDS SOURCE] — never invent an attribution. Preserve any low-confidence
    signal from the research rather than laundering it.
  - SCOPE: the chrome (ToC, intro, references, checklist) is TEMPLATED. The
    NUMBER and selection of content items is DISCOVERY-DRIVEN — add as many as
    the research surfaced; do not pad, do not duplicate.
  - Before delivering, run the Acceptance Checklist at the bottom as a hard gate.
  ============================================================
-->

# [TITLE]
<!-- A specific, descriptive title. Not "Research Report on X" — name the actual finding/scope. -->

> [One-line subtitle stating what this document is and who it serves.]

## Table of Contents
<!--
  Working in-document anchor links, MAX 3 heading levels.
  Every ## / ### you want navigable must appear here.
  Anchor format: lowercase, spaces -> hyphens, punctuation dropped.
  USE PLAIN HEADINGS: avoid "/" and "&" in any heading the ToC links to — they
  produce renderer-dependent anchors (double-hyphens) that break links. Write
  "and" instead. Before delivering, confirm every anchor resolves.
  Delete this whole section only if the document is short enough not to need it.
-->

- [Introduction](#introduction)
- [Orientation](#orientation)
- [Findings](#findings)
- [At-a-glance comparison](#at-a-glance-comparison)   <!-- optional: keep if items are comparable -->
- [Synthesis](#synthesis)                              <!-- optional: recommendation / takeaways -->
- [What this could not establish](#what-this-could-not-establish)
- [What was cut](#what-was-cut)
- [References](#references)

## Introduction
<!-- What this document is · who it's for · how to read it · scope (what's in/out).
     Write TO the reader in the voice the spec asked for, and keep it short. -->

[Introduction.]

## Orientation
<!-- OPTIONAL. A brief framing of how the content is organized — the taxonomy,
     the dimensions of comparison, the timeline. A Mermaid diagram belongs here
     ONLY if it genuinely aids understanding (mindmap for a taxonomy, flowchart
     for a process, timeline for history). Delete if it doesn't earn its place. -->

[Orientation, optional diagram.]

## Findings

<!-- ===================== REPEATING UNIT — one block per item ===================== -->
<!-- ADAPT the field set below to the task. A landscape survey item, a technique,
     a vendor, a decision option — each needs different fields. Keep the field
     names consistent across all items so the document reads as a set. -->

### [Item name]
<!-- canonical name; this heading is the ToC anchor target -->

- **What it is** *(required)*: [plain sentences.]
- **Why it matters / when it applies** *(required)*: [concrete situations.]
- **Evidence / provenance** *(required)*: [key facts, origin, who/what backs this.][^slug]
- **Caveats / limits** *(required)*: [where it fails, costs, open questions, confidence level.]
- **[Task-specific field]** *(optional)*: [e.g. a copy-paste example, a metric, a tradeoff.]

<!-- ===================== /REPEATING UNIT ===================== -->

<!-- Repeat the block for every item the research surfaced. Group under
     "### Category — X" headings if that aids navigation; keep the per-item
     heading at one consistent level so the ToC anchors resolve. -->

## At-a-glance comparison
<!-- OPTIONAL. The index table. Use only when items are genuinely comparable on
     shared dimensions. One row per item; keep each cell to one line. Adapt columns. -->

| Item | [Dimension] | [Dimension] | [Primary use] | [Key watch-out] |
|---|---|---|---|---|
| [name] | [...] | [...] | [...] | [...] |

## Synthesis
<!-- OPTIONAL. Where the brief asked a question that needs an answer (a
     recommendation, a ranking, a "so what"), give it here — grounded in the
     findings above, not new claims. Resolve any misconception the brief flagged. -->

[Synthesis / recommendation.]

> **Inference — no source.** [Reasoning that no source states, written as its
> own block. Say what it reasons from and why that holds.]

## What this could not establish
<!-- REQUIRED. Every question the research looked into and could not settle, and
     every absence it found ("no source documents X"). Never empty: an honest
     list here is what makes the rest trustworthy. -->

[Open questions and absences.]

## What was cut
<!-- REQUIRED. Every dossier finding that did not make the document, one line
     each, with the reason. No silent curation. -->

[Cut findings.]

## References
<!--
  Consolidated source list. Footnote definitions live here; they render inline
  where their [^slug] markers appear above.
  Every footnote opens **First-party** (the subject's own material: docs, code,
  release notes, maintainer statements) or **Third-party**, optionally
  qualified (independent, vendor-adjacent, self-reporting), then at minimum
  source title + URL.
-->

[^slug]: **First-party.** [Source Title](URL), [date].

---

## Acceptance checklist — verify before delivering
<!-- ADAPT these to the deliverable, then run as a HARD GATE: reproduce in your
     final message with every box ticked [x] or flagged FAILING, each with one
     line of evidence. Do not deliver with unaddressed failures; loop back to
     assembly. Then DELETE this section — it's a build-time gate, not reader content. -->

- [ ] Document matches the agreed structure (sections present, in order).
- [ ] ToC present and links resolve in-document, ≤ 3 heading levels (if a ToC was required).
- [ ] Every content item has all *(required)* fields filled.
- [ ] Every core question from the brief is actually answered somewhere in the document.
- [ ] Every origin / attribution / statistic carries a footnote (title + URL); a consolidated references section exists.
- [ ] Every footnote opens **First-party** or **Third-party**. *(research-gate checks this)*
- [ ] Reasoning without a source sits only in `> **Inference` blocks; no block mixes sourced and reasoned claims.
- [ ] Nothing in the document contradicts reports/verification-notes.md.
- [ ] No invented attributions; anything unsourced is marked [NEEDS SOURCE], [model knowledge] or flagged uncertain.
- [ ] "What this could not establish" is present and not empty; "What was cut" lists every dropped finding. *(research-gate checks both are present)*
- [ ] Any required diagrams/tables present, and each earns its place (no decoration).
- [ ] Real breadth and no padding/duplicates; scope boundaries from the brief respected.
- [ ] Prose reads in the voice the spec asked for.
- [ ] Guidance comments and this checklist removed from the delivered document.
