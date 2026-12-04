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
  version: 0.2.1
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
  A["Phase A: shape<br/>brief, spec, run plan on disk"] --> B["Phase B: research<br/>runs on claude.ai, one at a time"]
  B -->|"fold each dossier forward"| B
  B --> C1["Phase C, session 1: verify<br/>from source, throwaway"]
  C1 --> C2["Phase C, session 2: assemble<br/>cold, in plan mode"]
  C2 --> D{"Phase D: gate<br/>checklist + research-gate"}
  D -->|fail| C2
  D -->|pass| E[Done]
```

## Three rules that make this the same factory everywhere

1. **The brief and the spec stay apart.** `research-brief.md` says what to find out, and the run
   prompts carry it to the research engine. `deliverable-spec.md` says how the result must look and
   is never shown to the engine. Folding the layout into the research question makes the engine
   typeset instead of research.
2. **Research runs on claude.ai, never from Claude Code.** Claude Code writes the prompts, the
   requester runs them in claude.ai research mode, and Claude Code assembles what comes back. Do not
   start a deep-research workflow or a long WebSearch/WebFetch sweep from this session; one research
   sweep from Claude Code has used a whole Max plan allowance in under an hour. A few targeted
   fetches of pages you already know, to fill a gap during assembly, are fine. Ask before anything
   broader.
3. **Every load-bearing claim carries its evidence, and nothing ships past the gate.** See
   *Evidence* and *Phase D* below.

One more rule applies to everything written here: **no numeric length targets.** Specify what each
section must cover and let the length follow. A word count invites padding a thin section and
compressing a rich one, and both are the same mistake. Descriptive counts ("the last run produced
about 30 pages") are fine; prescriptive ones are not.

The factory has no opinion on version control. A package is a folder of files, and how the
project keeps them (git, a synced drive, nothing) is the project's business.

## The package

Create it with the plugin's scaffolder. Call it by the full path shown, since the plugin's scripts
are not on the PATH:

```bash
"${CLAUDE_PLUGIN_ROOT}/scripts/research-new" research-package "vector database landscape"
```

It writes to `research/` at the project root (the git repository's top level, or the current
folder outside git), or to `$RESEARCH_ROOT` when that is set, and prints the folder it made. The first time, it also writes a short `CLAUDE.md` into that
folder so later sessions pick up these rules. If the shell cannot find the script, the plugin is
not loaded properly in this session: say so rather than recreating the files by hand.

```text
research/YYYY-MM-DD-slug/
├── README.md                   what this is, why, goals, non-goals, status
├── handover.md                 resume state, run ledger, contradictions: read first
├── research-brief.md           what to find out: the master copy the prompts are made from
├── deliverable-spec.md         how the output must look (never goes to the engine)
├── prompts/
│   ├── brief-NNN-<slug>.md     one claude.ai research run each
│   └── session-NNN-<slug>.md   one Claude Code session each (verification, assembly)
├── sources/links.md            seed material the requester brought
├── experiments/                optional: questions settled by running something
└── reports/
    ├── dossier-NNN-<slug>.md   one per run, filed verbatim, numbered after its prompt
    ├── verification-notes.md   Phase C session 1; outranks every dossier
    └── <deliverable>.md        the assembled document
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
- **Audience and purpose**: who reads this, how expert, what they already know and use, and what
  decision or action it feeds. What the reader already runs is the comparison baseline.
- **Scope**: what is in and what is out. Unbounded scope is the most common cause of a bloated report.
- **Core questions**: numbered. Vague questions produce vague findings, and the gate checks each one.
- **Verification bar**: what must trace to a primary source, what may stay directional, which
  misconceptions to correct.
- **Seed material**: sources and candidate items to start from, marked "validate and extend", never
  "accept".

**A3. Settle the deliverable spec.** Start from the skeleton at
`${CLAUDE_SKILL_DIR}/assets/scaffold-skeleton.md`: bracketed slots, a repeating-unit block, the
evidence convention, the closing sections and an acceptance checklist. Adapt it: rename sections,
define the repeating unit's fields, keep only the diagrams that earn a place. A fully adapted example
is at `${CLAUDE_SKILL_DIR}/assets/example-field-guide.md`, and its matching brief is at
`${CLAUDE_SKILL_DIR}/references/example-brief.md`. Use that pair as the quality bar. The checklist
at the bottom of the spec becomes the Phase D gate, so make sure it checks what the requester cares
about.

**A4. Split the research into runs.** Group the core questions by what depends on what, and give each
group its own run, ground truth first: identity, versions and mechanics before practice, practice
before quality and scale. A narrow question needs one run. A book-length guide needs four or more
(see `${CLAUDE_SKILL_DIR}/references/framework-deep-dive.md`). Record the plan as a table in
`research-brief.md`: run, what it covers, which deliverable sections it feeds. That mapping is
provisional, because each run rewrites the next.

While splitting, route three kinds of question away from the runs:

- **Census questions do not belong in a run.** Anything that needs a count across public
  repositories (how many projects do X, the median size of Y) is beyond the engine, which has no
  authenticated code search. Tell the engine to state the absence rather than approximate it, and
  put the question on the verification list for Phase C, which has a clone and `gh`.
- **Questions settled by running something go to an experiment.** See *Experiments* below.
- **Brief a run you expect to be thin as a thin run.** Tell the engine to expect little and that the
  questions are written to make an empty finding easy to state precisely. A run that expects to find
  little reports absences crisply; a run that expects to find much pads.

**A5. Write it down.** Fill `README.md` first (what, why, goals, non-goals, in the requester's own
framing), then `research-brief.md`, `deliverable-spec.md`, and the *Decisions* and *Run ledger*
sections of `handover.md`. Set the README status to `briefing`. Tell the requester the folder path.

## Phase B: the research runs

Restate the deliverable structure and the acceptance checklist in a few lines first. It catches a
misframed task before anyone spends a research run on it.

### Runs are strictly sequential

Runs are not parallel-safe, in any package, for any run. Each one feeds the next:

```text
for each run, in order:
    1. the requester pastes prompts/brief-NNN-<slug>.md into claude.ai research mode
    2. the whole response is saved, unedited, to reports/dossier-NNN-<slug>.md
       before any work is done on it
    3. read it in full, log what it changed, and rewrite every remaining prompt
       with an "assumed known" block carrying what it established
    4. only then run the next prompt
```

Step 3 is the highest-leverage habit in the process and the most expensive one to skip.

> **How we know.** On the OpenSpec guide (Aug 2026), run 001 found that a major version had replaced
> the framework's whole command model, which invalidated the central question of run 002 as written.
> Run in parallel, run 002 would have been paid for and wasted. On Spec Kit, run 001 showed that one
> of run 002's questions assumed a mechanism that no longer existed.

### Writing a run prompt

One file per run, `prompts/brief-NNN-<slug>.md`. Its dossier takes the same number. Claude Code
sessions get their own series, `session-NNN-<slug>.md`, and produce no dossier.

```yaml
---
run: "001"
target: claude.ai research mode
date: YYYY-MM-DD
feeds: the deliverable sections this run feeds
state: drafted       # drafted, then ready (folded forward), run, filed
output: reports/dossier-001-<slug>.md
---
```

Under the frontmatter, the file has two parts:

- **Operator notes**, outside the fence, for the requester: when to run it ("not before 001 is
  filed"), where to save the response, and after a fold-forward, what changed in this prompt and why.
- **The prompt**, in one fenced block so it pastes cleanly. Nothing else goes inside the fence.
  Filing conventions, file names, run order and anything else addressed to the operator cost
  research tokens, confuse the engine about its task, and get read as applying only to that run.

The prompt is the brief made self-contained. The engine cannot read this repository, so the fence
carries its own context: the situation, the reader, what earlier runs established. Never write "as
described in the brief". Near the end, inside the fence, it states the **return contract**:

1. **Plain Markdown in the response.** Not a PDF, Word file, download or artifact. Live URLs in the
   text. This is about how the bytes arrive, never about how the deliverable is laid out.
2. **Raw material, not a finished document.** Say that structure is handled separately. Without
   this, the engine writes a polished report smoothed over exactly the gaps you needed to see.
3. **Every claim tagged with exactly one tier**, never mixed inside one paragraph or bullet:
   `[DOCUMENTED]` (first-party, with URL), `[OBSERVED]` (third-party or real use, with URL and the
   kind of source), `[OBSERVED — absence]` (searched for and not found; say where you looked), and
   `[EXTRAPOLATED]` (reasoned, naming what it reasons from). Ask for the absence tier by name:
   "I looked and found nothing" is a different claim from "I reasoned about this", and it is the one
   a young subject produces most.
4. **What could not be read**: books, paywalled papers, anything behind a login. A claim sourced
   from a review of a book is weaker than one sourced from the book, and only the engine knows which
   it did.
5. **Three closing sections**: *Contradictions* (stated, not resolved), *What I could not establish*,
   and a *full source list* with title, author, publication, date, URL, and whether each source is
   independent, vendor-adjacent or self-reporting.

Two more earn a place in most prompts: **absence is a finding** (say so, or a thin question comes
back padded with plausible advice), and **the strongest case against** each mainstream position.

### Three standing guards, in every prompt

1. **Name collision.** Check whether the subject's name is shared by an unrelated product, and name
   the official domains and repositories explicitly, not only the project name. Ask the engine to
   flag a source about a namesake rather than cite it.
2. **Cut lines, dated and evidenced.** When the subject has versions, the first run establishes
   every release that reworked a surface. Later prompts carry them as a table with dates, one row per
   surface. A prose rule ("it was reworked at least once") is not enough: require a *sources against
   the cut lines* table in every dossier, listing each third-party source with its date and which
   side of each line it falls on. A rule the engine must produce output for can be checked; one it
   must merely obey cannot.
3. **Which way each source leans.** Label every source by the direction of its interest on each
   dimension, not only by its kind. A maintainer's own talk or blog post is vendor-adjacent evidence,
   not independent corroboration.

> **How we know.** On Spec Kit, run 003 carried the staleness rule verbatim and still let a source
> from before a cut line drive a live conclusion, because the wording had drifted to "reworked at
> least once" with no dates. The interest guard produced that package's sharpest finding: the
> framework's cost was measured by sceptics and its benefits asserted by vendors.

### Folding a dossier forward

After each dossier is filed and read, rewrite every remaining prompt:

- Add an **assumed known** block inside the fence: the facts, versions, numbers and open questions
  the run established. Phrase it as permission, "this is established, go past it", never as
  closure ("this is settled"). An enriched prompt goes deeper on what it aims at and misses the
  peripheral findings an unaimed run stumbles into, so leave the door open.
- Repoint or rewrite any question the dossier showed to be wrong as written.
- Update the operator notes outside the fence with what changed, and set `state: ready`.
- Add a row to *What each run changed* in `handover.md`.

### Re-running

These apply to any repeated run of any prompt.

- **A re-run is deliberate.** Re-run when new information invalidates a prompt already in flight, or
  when a run comes back visibly thin. Budget for it as a choice.
- **Keep both dossiers.** File them `dossier-NNNa-…` and `dossier-NNNb-…` and treat both as
  authoritative at assembly. Neither is reliably a superset of the other.

> **How we know.** The OpenSpec guide ran one prompt twice, once as written and once enriched. The
> enriched run gained depth on its target and lost six issues, a set of machine-readable signals and
> a whole community-tooling ecosystem. Both dossiers were needed at assembly.

### Contradictions

Log them; do not average them. Every disagreement between dossiers, or between a dossier and the
subject's own documentation, goes into the append-only *Contradictions* log in `handover.md`, dated,
with the deliverable sections that depend on it, and onto the verification list. Never edit an entry
in place; add beneath it. A dossier that contradicts an earlier dossier gets priority, because it
means the fold-forward carried something wrong. If verification cannot settle a contradiction, the
deliverable carries both readings and says the question is open.

Do not try to predict contradictions in advance. On Spec Kit two were forecast and both landed, and
seven more arrived that nobody foresaw. Writing each one down as it appears is what does the work.

### Filing a dossier

Tell the requester the prompt's path and where to save the response. Once it is saved, set the
prompt's `state: filed`, add it to the run ledger in `handover.md`, and set the README status to
`researching`.

The dossier is evidence. Do not reformat or tidy it, and keep it out of any formatter or linter the
project runs. Count its tier tags rather than trusting its own description of its mix.

## Phase C: two sessions, verification then assembly

Phase C runs in fresh sessions, each started from a `session-NNN-<slug>.md` prompt written into
`prompts/`, so neither depends on this conversation surviving.

### Session 1: verification, from source, then thrown away

Settle the handful of facts the deliverable leans on, from source, in a session whose context is
then discarded. What to check:

- anything load-bearing that reached a dossier through an intermediary (a documentation mirror, a
  write-up, a generated docs site) rather than from the source itself;
- the census questions held back in Phase A;
- every open entry in the contradictions log.

Method: clone what can be cloned (`git clone --depth 1`), use `gh` for what only lives on the
hosting site (an issue's state, a release date) and say so, and run experiments for behaviour.
**No web fetching, no research runs, and no subagent summaries.** A verification session that
browses is one more research run under another name, and it inherits the intermediary errors it
exists to catch.

It writes `reports/verification-notes.md` (the skeleton is in the package): the commit read at and
its date at the top, a summary table, *claims that did not survive*, and one section per check with
a verdict of CONFIRMED, CORRECTED or UNRESOLVED, the quoted lines and `file:line` that settle it,
and the deliverable sections that depend on it. An honest UNRESOLVED is a result.

**`verification-notes.md` outranks every dossier wherever they disagree**, even where two dossiers
agree with each other. Say so in `handover.md`.

A one-run package with nothing load-bearing from an intermediary can skip this session. Record that
decision in `handover.md`, with the reason.

### Session 2: assembly, cold, in plan mode

Write its prompt after verification, so it can name the claims that must not appear. The session
reads, in order: `README.md`, `deliverable-spec.md`, `handover.md`, `reports/verification-notes.md`,
then every dossier in full.

**Coverage map before prose.** Still in plan mode, map every deliverable section to the dossier
sections and verification checks that feed it, and mark the thin ones. Decide then whether a thin
section is honestly short or whether its evidence sits somewhere not yet read. Finding out at the
last section that the evidence is not there is the expensive, avoidable failure. The map goes into
the question-to-section map in `handover.md`.

Then fill the spec's scaffold. Write it to `reports/<name>.md` with frontmatter that starts at
`status: draft`, section by section to disk rather than holding the whole document in context. Set
the README status to `assembling`.

- **Fill the scaffold; do not reformat the dossiers.** Their shape must not survive into the
  deliverable. A section that reads like a research summary has failed.
- **Read the dossiers yourself.** Do not delegate reading them to a subagent: the dossiers are the
  payload, and a section written from a summary is the second-hand prose the package exists to avoid.
- **Carry the commit read at** wherever the deliverable makes a mechanical claim about a fast-moving
  subject, and annotate every citation from before a cut line. Do not silently modernise a quote.
- **Say when the evidence is one case.** A single practitioner's numbers are a single case.
- **Report your curation.** Every dossier finding that did not make the deliverable goes into *What
  was cut*, one line each. A silent cut reads as full coverage.
- **Keep the dossier's confidence.** A low-confidence finding stays marked as such; carry
  `[NEEDS SOURCE]` rather than inventing an attribution.
- Use plain headings. A `/` or `&` in a heading makes an anchor that differs between renderers.
- Do not reopen research. A small, targeted fetch to fill one gap is fine; restarting the engine is
  not.

## Phase D: the gate

The checklist is a gate you run as the last action, not context you read once at briefing time.

1. Run every item of the acceptance checklist in `deliverable-spec.md` for real, and the checkable
   ones with a script rather than by eye. Tick each box `[x]` in the spec with one line of evidence,
   or write **FAILING** next to it. A subagent's measurement of its own work is not verification;
   run the checks yourself.
2. Fix every failure by going back to assembly, never to research: the facts are fine, the shape is
   not.
3. Strip the checklist and every guidance comment from the deliverable.
4. Flip the deliverable's frontmatter to `status: final`. This is deliberate: a fluent, complete-
   looking draft is the likelier way to ship something unfinished.
5. Run `"${CLAUDE_PLUGIN_ROOT}/scripts/research-gate" <package-folder>`. It refuses what a script can see: leftover
   `{{placeholders}}` or `<!--` guidance, a deliverable still at `draft`, a missing dossier, a run
   prompt that is not filed, verification notes still pending, an acceptance checklist with
   unticked or FAILING items, and in the deliverable: footnotes without a definition or a source
   kind, tier tags left in the text, anchors no heading produces, a heading with `/` or `&`, and a
   missing or empty closing section. Fix what it names and run it again.
6. Record the gate result in `handover.md`, with anything still weak, and set `status: done` there
   and in the README.

Show the requester the ticked checklist in your final message.

## Enrichment cycles

Expect one. A dimension will turn out to deserve more than the run that covered it could give.
Reopen the package (`status: researching`), write a targeted `brief-NNN` for it, fold the result in,
and run the whole gate again. Two traps:

- **Harvest before rewriting.** If a convention change strips information from the deliverable
  (moving qualifiers into footnotes, say), collect that information first. Once rewritten it is
  gone, short of re-reading every source.
- **Renumbering breaks prose.** Adding a section moves every "see section N" after it, and anchors
  resolving does not catch prose pointing at the wrong place. Grep for every numbered reference,
  and fix the section count wherever the package states it.

## Evidence

Every load-bearing claim says where it came from. In a dossier, the engine tags each claim with one
tier; in the deliverable, only the exceptions show, because a tag on every sourced sentence makes a
document unreadable and tells the reader nothing the footnote marker beside it doesn't.

| In the dossier | In the deliverable |
| --- | --- |
| `[DOCUMENTED]`, first-party | a footnote whose definition opens `**First-party**`; no tag in the text |
| `[OBSERVED]`, third-party or real use | a footnote whose definition opens `**Third-party**`, optionally qualified (independent, vendor-adjacent, self-reporting); no tag |
| `[OBSERVED — absence]`, searched and not found | said plainly in the text, and listed under *What this could not establish* |
| `[EXTRAPOLATED]`, reasoned | a blockquote opening `> **Inference`, naming what it reasons from; the tag may stay inside that block and nowhere else |

Two markers stay visible wherever they apply:

| Marker | Means | Obligation |
| --- | --- | --- |
| `[verified locally: experiments/<name>]` | established by running something | the reproduction exists, with versions pinned |
| `[model knowledge]` | asserted from the model, unverified | say so plainly; never dress it as sourced |

**No block mixes tiers.** A paragraph, list item or table cell is wholly sourced or wholly reasoned;
split a passage that needs both. An unverified claim that is labelled unverified is useful. An
unverified claim that reads like a cited one is what this convention exists to prevent.

Every deliverable ends with **What this could not establish** (never empty) and **What was cut**,
before the references. The full convention, ready to adapt, is in the package's
`deliverable-spec.md`.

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
| Running two prompts in parallel | The first dossier often invalidates the second prompt, which is then paid for and wasted |
| An assumed-known block written as "this is settled" | The run stops looking past it and misses the findings an unaimed run stumbles into |
| Discarding a run because a better-briefed re-run exists | Neither dossier is a superset of the other |
| A census question in a research run | The engine cannot count across repositories and approximates instead |
| A verification session that browses | It is one more research run, inheriting the errors it was meant to catch |
| Operator notes inside the fence | They cost research tokens and read as rules for that one run |

## Bundled resources

- `${CLAUDE_SKILL_DIR}/assets/scaffold-skeleton.md`: the generic scaffold to adapt in A3.
- `${CLAUDE_SKILL_DIR}/assets/example-field-guide.md`: a fully adapted scaffold.
- `${CLAUDE_SKILL_DIR}/references/example-brief.md`: a production-grade brief, the quality bar for
  Phase A.
- `${CLAUDE_SKILL_DIR}/references/framework-deep-dive.md`: the playbook for a book-length
  practitioner's guide to one framework or tool: how much to spend, the reader and baseline, nine
  starting questions, a 17-chapter scaffold and a four-run split. It extends this skill; where it is
  silent, this skill governs.
