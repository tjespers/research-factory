# Prompts

Prompts written for the requester to paste **elsewhere**: claude.ai research mode for a research
run, or a fresh Claude Code session for verification and assembly. Research never runs from Claude
Code itself.

A prompt that only ever existed in a chat message is lost work. Write it here, then tell the
requester the path.

## Naming

Two series, so they never drift apart:

- `brief-NNN-<slug>.md`: one claude.ai research run. Its response is saved verbatim as
  `reports/dossier-NNN-<slug>.md`, with the same number. A re-run becomes `brief-NNNa`/`NNNb` and
  keeps both dossiers.
- `session-NNN-<slug>.md`: one Claude Code session (verification, assembly, an enrichment pass). It
  produces no dossier.

Keep superseded prompts. A prompt that produced weak output is evidence about the topic, not trash.

## Frontmatter

```yaml
---
run: "001"                      # for a session: session: "001"
target: claude.ai research mode # or: Claude Code, fresh local session (plan mode)
date: YYYY-MM-DD
feeds: deliverable sections this run feeds
state: drafted                  # drafted, then ready (folded forward), run, filed
output: reports/dossier-001-<slug>.md
---
```

`research-gate` refuses a package while any `brief-` prompt is short of `state: filed` or its
`output` file is missing.

## Two parts, and the fence between them

**Operator notes, outside the fence.** For the requester: when to run it ("not before 001 is
filed"), where to save the response, and after a fold-forward, what changed in this prompt and why.

**The prompt, inside one fenced block**, so it pastes cleanly. Use a four-backtick fence when the
prompt itself contains code blocks. Nothing addressed to the operator goes inside: filing
conventions, dossier naming, run order. They are paid for as research tokens, confuse the engine
about its task, and get read as applying only to that one run. Package-wide procedure belongs in
`research-brief.md` or `handover.md`.

## Self-contained, always

The engine cannot read this folder. Every fence carries its own context: the situation, the reader,
the standing guards, and what earlier runs established. Never write "as described in the brief."

## The return contract

**Every prompt says what comes back, not only what to find out.** A prompt that specifies the
questions perfectly and leaves the return shape to the engine gets a beautifully typeset PDF you
then have to parse by hand.

Five things belong in every research prompt, near the end, inside the fence:

1. **Plain Markdown in the response.** Not a PDF, not a Word document, not a downloadable file, not
   an artifact. Live URLs in the text. This is a *transport* constraint and nothing more: it says
   how the bytes arrive, never how the deliverable is laid out. Layout is the deliverable spec's
   job and the engine must not see it.
2. **Raw material, not the final document.** Say explicitly that structure is handled separately
   and is not the engine's concern. Without this, a research engine writes you a report, polished
   and readable and smoothed over exactly the gaps you needed to see.
3. **Every claim tagged with exactly one tier**, never mixed inside one paragraph or bullet:
   `[DOCUMENTED]`, `[OBSERVED]`, `[OBSERVED — absence]`, `[EXTRAPOLATED]`, as defined in
   `research-brief.md`. State plainly that an untagged finding is unusable, and ask for the absence
   tier by name.
4. **Declare what could not be read.** Books, paywalled papers and anything behind a login. A claim
   sourced from a summary, review or talk *about* a book is weaker than one sourced from the book,
   and only the engine knows which it did.
5. **Three closing sections**: *Contradictions* (stated, not resolved), *What I could not
   establish*, and a *full source list* with title, author, publication, date, URL, and whether
   each source is independent, vendor-adjacent, or self-reporting.

Two more that earn their place in most prompts: **absence is a finding** (say so explicitly, or a
thin question comes back padded with plausible advice) and **the strongest case against**, asking
who credibly disagrees with each mainstream position, since an unopposed position and a contested
one look identical once summarised.

## The standing guards

Every research prompt carries all three, filled in from `research-brief.md`:

- **Name collision**: the official addresses that are the subject, and an instruction to flag a
  namesake rather than cite it.
- **Cut lines**: the dated table, and a demand for a *sources against the cut lines* table in the
  response: each third-party source, its date, and which side of each line it falls on.
- **Which way each source leans**: label every source by the direction of its interest on each
  dimension.

## The assumed-known block

Added inside the fence of every remaining prompt when a dossier is folded forward. Copy and fill:

```markdown
## Already established: go past it

Earlier research established the following. Do not spend budget re-deriving it. It is ground to
build on, not a boundary on what you may find: if you find evidence that any of it is wrong or
out of date, say so plainly.

- <fact, with version and date where it matters>
- <number, with its source>

Still open from earlier research, and worth pushing on:

- <question the last run could not settle>
```
