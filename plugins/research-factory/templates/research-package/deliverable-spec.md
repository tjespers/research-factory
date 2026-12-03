---
title: Deliverable spec — {{TITLE}}
slug: {{SLUG}}
date: {{DATE}}
---

# Deliverable Spec — {{TITLE}}

<!--
  THIS FILE IS OWNED BY THE ASSEMBLY PASS (Phase C). It is NEVER shown to the research engine.

  It answers exactly one question: what must the final document LOOK like?

  HOW TO FILL IT:
  Start from the generic scaffold bundled with the research-package skill of the
  research-factory plugin (assets/scaffold-skeleton.md in the skill's folder) and adapt it:
  rename sections, define the repeating unit's fields, decide which diagrams genuinely earn a
  place. A fully worked example is bundled next to it (assets/example-field-guide.md). Don't
  reuse the example's sections unless the task really is a field guide.

  Paste the adapted scaffold below, and keep the acceptance checklist at the bottom. It is the
  Phase D hard gate: research-gate refuses the package while any box in it is unticked or
  marked FAILING.

  No numeric length targets. Say what each section must establish, and let the length follow.
-->

## Deliverable

- **Filename:** `reports/<name>.md`, with frontmatter that starts at `status: draft` and is
  flipped to `final` once the checklist passes
- **Document type:** <field guide | landscape survey | comparison report | study guide | playbook>
- **Audience & voice:** <who reads it, how expert, what tone>

---

## Evidence convention

The dossiers tag every claim with one of four tiers. In the deliverable, only the exceptions show.

| In the dossier | In the deliverable |
| --- | --- |
| `[DOCUMENTED]` | A footnote whose definition opens `**First-party**`. No tag in the text. |
| `[OBSERVED]` | A footnote whose definition opens `**Third-party**`, optionally qualified (independent, vendor-adjacent, self-reporting). No tag in the text. |
| `[OBSERVED — absence]` | Stated plainly in the text ("no source documents X"), and listed under *What this could not establish*. |
| `[EXTRAPOLATED]` | A blockquote that opens `> **Inference`, saying what it reasons from. The tag may stay inside that block and nowhere else. |

Two markers stay visible wherever they apply: `[verified locally: experiments/<name>]` for a claim
established by running something, and `[model knowledge]` for a claim from the model alone.

- **No block mixes tiers.** A paragraph, list item or table cell is wholly sourced or wholly
  reasoned. If a passage needs both, split it.
- **`reports/verification-notes.md` outranks every dossier.** A claim it corrected appears only in
  its corrected form.
- **Annotate every citation from before a cut line**, and carry the commit verified against
  wherever the deliverable makes a mechanical claim about a fast-moving subject.
- Square brackets inside a quotation are the deliverable's words; `[sic]` marks the source's own
  error.

## Closing sections

Every deliverable ends with these, before the references:

- **What this could not establish**: every question the research could not settle and every
  absence it found. Never empty.
- **What was cut**: every dossier finding that did not make the deliverable, one line each, with
  the reason.

---

## Scaffold

<!-- The adapted scaffold goes here: headings in order, the repeating-unit block with its
     field set, any required tables or diagrams. The evidence convention and closing sections
     above apply on top of it. -->

---

## Acceptance checklist — the Phase D hard gate

<!-- Adapt to this deliverable. Run it before delivering: every box ticked [x] or flagged FAILING,
     each with one line of evidence. Do not deliver with unaddressed failures; loop back to
     assembly, never to research. Check what a script can check with a script. Items marked
     (research-gate) are checked again by research-gate. Strip this section from the delivered
     document. -->

- [ ] Document matches the scaffold above (sections present, in order).
- [ ] ToC present and every anchor resolves in-document, ≤ 3 heading levels; no heading contains `/` or `&`. (research-gate)
- [ ] Every content item has all *required* fields filled.
- [ ] **Every numbered core question in `research-brief.md` is actually answered somewhere.**
- [ ] Every origin / attribution / statistic carries a footnote with title and URL; every footnote reference has a definition and every definition is used. (research-gate)
- [ ] Every footnote definition opens `**First-party**` or `**Third-party**`. (research-gate)
- [ ] No `[DOCUMENTED]` or `[OBSERVED]` tag left in the text; `[EXTRAPOLATED]` only inside `> **Inference` blocks; no block mixes tiers. (research-gate checks the tags)
- [ ] Nothing contradicts `reports/verification-notes.md`; every claim it corrected appears corrected.
- [ ] Every citation from before a cut line is annotated.
- [ ] No invented attributions; anything unsourced is marked `[NEEDS SOURCE]`, `[model knowledge]` or flagged uncertain.
- [ ] Diagrams and tables each earn their place; no decoration.
- [ ] Scope boundaries from the brief respected; no padding, no duplicates.
- [ ] *What this could not establish* is present and not empty; *What was cut* is present and lists every dropped finding. (research-gate checks presence)
- [ ] Guidance comments and this checklist removed from the delivered document. (research-gate)
