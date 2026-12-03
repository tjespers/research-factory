---
name: research-package
description: >
  Shape, run and assemble a research package inside the project you are working in: a research
  brief that says what to find out, a deliverable spec that says how the result must look, a
  research run on claude.ai, and an assembled report that passes an acceptance gate, all kept as
  files on disk so the work survives a dead session. Use whenever someone wants a researched
  report, landscape survey, comparison, field guide, study guide or playbook; says "research X",
  "do deep research on X", "write a research brief", "carry out this brief", "assemble the
  dossier"; brings back research output to turn into a document; or wants a sourced answer to a
  question their project faces. For "explain this link, paper or video to me", where the material
  already exists and nothing has to be found, use the digest skill instead.
license: Apache-2.0
metadata:
  author: Tim Jespers
  version: 0.1.0
---

# Research package

A research engine gathers and verifies sources well, then writes them up in its own report shape.
When the requester needed a particular document (a field guide with a per-item template, a
comparison with a master table, a study guide with footnotes), that shape gets overwritten. A vague
brief does the opposite damage: thin findings, however good the engine.

This skill splits the work into two passes and keeps them apart. The research pass owns facts and
sources. The assembly pass owns the shape of the document. Every step is written to disk, so a
fresh session can pick up where the last one stopped.

```mermaid
flowchart TD
  A["Phase A: shape<br/>brief + spec + handover on disk"] --> B["Phase B: research<br/>prompt run on claude.ai"]
  B --> C["Phase C: assemble<br/>fill the spec's scaffold"]
  C --> D{"Phase D: gate<br/>checklist + research-gate"}
  D -->|fail| C
  D -->|pass| E[Done]
```

## Three rules that make this the same factory everywhere

1. **The brief and the spec stay apart.** `research-brief.md` says what to find out and goes to the
   research engine. `deliverable-spec.md` says how the result must look and is never shown to the
   engine. Folding the layout into the research question makes the engine typeset instead of
   research.
2. **Research runs on claude.ai, never from Claude Code.** Claude Code writes the prompt, the
   requester runs it in claude.ai research mode, and Claude Code assembles what comes back. Do not
   start a deep-research workflow or a long WebSearch/WebFetch sweep from this session; one research
   sweep from Claude Code has used a whole Max plan allowance in under an hour. A few targeted
   fetches of pages you already know, to fill a gap during assembly, are fine. Ask before anything
   broader.
3. **Every load-bearing claim carries an evidence marker, and nothing ships past the gate.** See
   *Evidence markers* and *Phase D* below.

One more rule applies to everything written here: **no numeric length targets.** Specify what each
section must cover and let the length follow. A word count invites padding a thin section and
compressing a rich one, and both are the same mistake. Descriptive counts ("the last run produced
about 30 pages") are fine; prescriptive ones are not.

## The package

Create it with the plugin's scaffolder, which is on the PATH while the plugin is enabled:

```bash
research-new research-package "vector database landscape"
```

It writes to `research/` at the root of the git repository, or to `$RESEARCH_ROOT` when that is
set, and prints the folder it made. The first time, it also writes a short `CLAUDE.md` into that
folder so later sessions pick up these rules. If `research-new` is not found, the plugin is not
enabled in this session: say so rather than recreating the files by hand.

```text
research/YYYY-MM-DD-slug/
├── README.md              what this is, why, goals, non-goals, status
├── handover.md            resume state: read first in a cold session
├── research-brief.md      what to find out (goes to the engine)
├── deliverable-spec.md    how the output must look (never goes to the engine)
├── prompts/               prompts the requester pastes into claude.ai, NNN-<what>.md
├── sources/links.md       seed material the requester brought
└── reports/
    ├── dossier.md         the research output, filed verbatim
    └── <deliverable>.md   the assembled document
```

Keep `status` in the README frontmatter honest: `seed`, `briefing`, `researching`, `assembling`,
`done`, or `parked`. It is what makes a cold resume work.

## Phase A: shape the brief and the spec

This is the half people can't do reliably alone, so do it with them. A sharp brief is the biggest
lever on output quality. If the requester already has a brief or template, read it, reflect it back,
and probe only the gaps.

**A1. Seed and reflect.** Ask what they want to know and what they want to walk away with, unless
they said. Reflect a first draft of the brief in two to four sentences so they can correct it early.

**A2. Refine against these lenses**, two or three gaps per round, in conversation rather than as a
form. Offer a recommended answer where you can.

- **Mission**: the one-sentence outcome. What question is really being answered?
- **Audience and purpose**: who reads this, how expert, what decision or action it feeds.
- **Scope**: what is in and what is out. Unbounded scope is the most common cause of a bloated report.
- **Core questions**: numbered. Vague questions produce vague findings, and the gate checks each one.
- **Verification bar**: what must trace to a primary source, what may stay directional, which
  misconceptions to correct.
- **Seed material**: sources and candidate items to start from, marked "validate and extend", never
  "accept".

**A3. Settle the deliverable spec.** Start from the skeleton at
`${CLAUDE_SKILL_DIR}/assets/scaffold-skeleton.md`: bracketed slots, a repeating-unit block, a
footnote convention, and an acceptance checklist. Adapt it: rename sections, define the repeating
unit's fields, keep only the diagrams that earn a place. A fully adapted example is at
`${CLAUDE_SKILL_DIR}/assets/example-field-guide.md`, and its matching brief is at
`${CLAUDE_SKILL_DIR}/references/example-brief.md`. Use that pair as the quality bar. The checklist
at the bottom of the spec becomes the Phase D gate, so make sure it checks what the requester cares
about.

**A4. Write it down.** Fill `README.md` first (what, why, goals, non-goals, in the requester's own
framing), then `research-brief.md`, `deliverable-spec.md`, and the *Decisions* section of
`handover.md`. Set the README status to `briefing`. Tell the requester the folder path.

## Phase B: hand the research to claude.ai

Restate the deliverable structure and the acceptance checklist in a few lines first. It catches a
misframed task before anyone spends a research run on it.

Write the prompt to `prompts/001-<what>.md`, with this frontmatter and the prompt itself in one
fenced block so it pastes cleanly:

```yaml
---
target: claude.ai research mode
date: YYYY-MM-DD
purpose: one line
result: PENDING            # becomes the path the output landed in
---
```

The prompt is the brief made self-contained. The engine cannot read this repository, so the fence
carries its own context: the situation, the reader, what earlier runs established. Never write "as
described in the brief". Near the end, inside the fence, it states the **return contract**:

1. **Plain Markdown in the response.** Not a PDF, Word file, download or artifact. Live URLs in the
   text. This is about how the bytes arrive, never about how the deliverable is laid out.
2. **Raw material, not a finished document.** Say that structure is handled separately. Without
   this, the engine writes a polished report smoothed over exactly the gaps you needed to see.
3. **Every claim attributed**, at whatever confidence tiers the brief uses, with tiers never mixed
   inside one paragraph or bullet.
4. **What could not be read**: books, paywalled papers, anything behind a login. A claim sourced
   from a review of a book is weaker than one sourced from the book, and only the engine knows which
   it did.
5. **Three closing sections**: *Contradictions* (stated, not resolved), *What I could not establish*,
   and a *full source list* with title, author, publication, date, URL, and whether each source is
   independent, vendor-adjacent or self-reporting.

Two more earn a place in most prompts: **absence is a finding** (say so, or a thin question comes
back padded with plausible advice), and **the strongest case against** each mainstream position.

Nothing addressed to the operator goes inside the fence: filing conventions, file names, commit
rules, run order. They cost research tokens and confuse the engine about its task. Put them in the
prose outside the fence or in `handover.md`.

Then stop. Tell the requester the prompt's path, and ask them to paste the full result into
`reports/dossier.md` without editing it. Set the README status to `researching` and record the run
in `handover.md`. A follow-up run gets its own prompt file (`002-…`), and its result is appended to
`dossier.md` under a heading that names the prompt.

The dossier is evidence. Do not reformat or tidy it, and keep it out of any formatter or linter the
repository runs.

## Phase C: assemble

Phase C can run in a fresh session. Read `handover.md`, `research-brief.md`, `deliverable-spec.md`
and `reports/dossier.md`, then build the deliverable by **filling the spec's scaffold**, not by
lightly reformatting the dossier. Write it to `reports/<name>.md` with frontmatter that starts at
`status: draft`. Set the README status to `assembling`.

- Map findings into the forms the spec asked for: tables for comparisons, footnotes with source title
  and URL, diagrams only where they help.
- Fill every required slot. Delete optional slots that don't earn their place.
- Use plain headings. A `/` or `&` in a heading makes an anchor that differs between renderers and
  breaks the table of contents.
- Report your curation. If you cut items the dossier surfaced, say which and why in one line. A silent
  cut reads as full coverage.
- Keep the dossier's confidence. A low-confidence or unsourced finding stays marked as such; carry
  `[NEEDS SOURCE]` rather than inventing an attribution.
- Do not reopen research. A small, targeted fetch to fill one gap is fine; restarting the engine is
  not.

## Phase D: the gate

The checklist is a gate you run, not context you read once at briefing time.

1. Run every item of the acceptance checklist in `deliverable-spec.md` for real. A quick script beats
   eyeballing: anchors resolve, every cited source has a footnote, no template text leaked. Tick each
   box `[x]` in the spec with one line of evidence, or write **FAILING** next to it.
2. Fix every failure by going back to Phase C (the facts are fine; the shape is not).
3. Strip the checklist and every guidance comment from the deliverable.
4. Flip the deliverable's frontmatter to `status: final`. This is deliberate: a fluent, complete-
   looking draft is the likelier way to ship something unfinished.
5. Run `research-gate <package-folder>`. It refuses leftover `{{placeholders}}` or `<!--` guidance,
   a deliverable still at `draft`, a missing dossier, and an acceptance checklist with unticked or
   FAILING items. Fix what it names and run it again.
6. Set `status: done` in the README and `handover.md`.

Show the requester the ticked checklist in your final message.

## Evidence markers

Every load-bearing claim in the deliverable carries one of these, inline and greppable:

| Marker | Means | Obligation |
| --- | --- | --- |
| a link or footnote | sourced | the link resolves and says what it is |
| `[verified locally: experiments/<name>]` | established by running something | the reproduction exists, with versions pinned |
| `[model knowledge]` | asserted from the model, unverified | say so plainly; never dress it as sourced |

An unverified claim that is labelled unverified is useful. An unverified claim that reads like a
cited one is what this convention exists to prevent.

## Experiments (optional)

Some questions are settled faster by running something than by reading: does this build reproduce,
what does this tool actually emit. Those go in `experiments/<short-name>/` inside the package:

- `findings.md` with separate *Observation* and *Conclusion* sections, plus every version pinned and
  the upstream commit tested against.
- `run.sh` that reproduces the result from a clean checkout and restores its own dependencies.
- Dependencies and build output are never committed.

A failed experiment is a result: if it did not settle the question, `findings.md` says so and the
claim drops back to `[model knowledge]`. A question about what the ecosystem is doing cannot be
settled by an experiment, and a question that can be settled by compiling something should never be
sent to a research engine. Split the two before anything runs.

## Anti-patterns

| Anti-pattern | Why it fails |
| --- | --- |
| Giving the engine the template along with the question | It typesets in its own report shape and overrides the spec |
| Shipping the dossier with light edits as the deliverable | The engine's shape wins and the required structure never appears |
| Running the research from Claude Code | It costs far more than a claude.ai run and burns the requester's allowance |
| Leaving Phase A as a chat message | It dies with the session and cannot be resumed |
| A word count in the spec or a prompt | It pads thin sections and squeezes rich ones |
| Cutting items silently | It reads as full coverage when it isn't |
| Reading the checklist once at briefing time | It is lost by assembly and never runs as a gate |

## Bundled resources

- `${CLAUDE_SKILL_DIR}/assets/scaffold-skeleton.md`: the generic scaffold to adapt in A3.
- `${CLAUDE_SKILL_DIR}/assets/example-field-guide.md`: a fully adapted scaffold.
- `${CLAUDE_SKILL_DIR}/references/example-brief.md`: a production-grade brief, the quality bar for
  Phase A.
