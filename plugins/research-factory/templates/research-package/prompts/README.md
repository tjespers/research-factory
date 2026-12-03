# Prompts

Prompts written for the requester to paste **elsewhere**: claude.ai research mode, or any engine
that isn't this session. Research never runs from Claude Code itself.

A prompt that only ever existed in a chat message is lost work. Write it here, then tell the
requester the path.

**Naming:** `NNN-<what>.md` — `001-research-run.md`, `002-followup-vendor-pricing.md`. Numbers
are chronological, so the sequence of attempts stays legible. In a package that also runs Phase C
session prompts, namespace them `brief-NNN-` and `session-NNN-` so the two series don't drift.

**Each prompt file should record:**

```yaml
---
target: claude.ai research mode   # or: another engine outside this session
date: YYYY-MM-DD
purpose: one line — what this prompt is for
result: where the output landed (e.g. reports/dossier.md), or PENDING
---
```

...followed by the prompt itself, in a fenced block so it copy-pastes cleanly with no markdown
rendering surprises.

Keep superseded prompts. A prompt that produced weak output is evidence about the topic, not trash.

---

## The return contract

**Every prompt says what comes back, not only what to find out.** A brief that specifies the
questions perfectly and leaves the return shape to the engine gets a beautifully typeset PDF you
then have to parse by hand.

Five things belong in every prompt, near the end, inside the fence:

1. **Plain Markdown in the response.** Not a PDF, not a Word document, not a downloadable file, not
   an artifact. Live URLs in the text. This is a *transport* constraint and nothing more — it says
   how the bytes arrive, never how the deliverable is laid out. Layout is the deliverable spec's
   job and the engine must not see it.
2. **Raw material, not the final document.** Say explicitly that structure is handled separately
   and is not the engine's concern. Without this, a research engine writes you a report — polished,
   readable, and smoothed over exactly the gaps you needed to see.
3. **Every claim attributed, at whatever tiers the package uses.** State plainly that an untiered
   finding is unusable, and that tiers must not be mixed inside one paragraph or bullet.
4. **Declare what could not be read.** Books, paywalled papers and anything behind a login. A claim
   sourced from a summary, review or talk *about* a book is weaker than one sourced from the book,
   and only the engine knows which it did.
5. **Three closing sections** — *Contradictions* (stated, not resolved), *What I could not
   establish*, and a *full source list* with title, author, publication, date, URL, and whether
   each source is independent, vendor-adjacent, or self-reporting.

Two more that earn their place in most briefs: **absence is a finding** — say so explicitly, or a
thin question comes back padded with plausible advice — and **the strongest case against**, asking
who credibly disagrees with each mainstream position, since an unopposed position and a contested
one are different findings and look identical once summarised.

## What never goes inside the fence

Anything addressed to the operator rather than the engine. Filing conventions, dossier naming,
commit rules, run sequencing. They are paid for as research tokens, confuse the engine about its
task, and get read as applying only to the one run they happen to sit in.

The prose *outside* the fence is for humans and is the right place for run-specific notes. Put
package-wide procedure in `research-brief.md` or `handover.md` instead.

## Self-contained, always

The engine cannot read this repository. Every fence carries its own context: the situation, the
reader, what earlier runs established. Never write "as described in the brief."
