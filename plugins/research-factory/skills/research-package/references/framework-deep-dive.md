# Framework deep-dive playbook

How to produce a book-length practitioner's guide to one framework or tool, from a cold session.

This is not a package type. The output is an ordinary research package, and this file extends the
`research-package` skill for one kind of package. **Where this file is silent, the skill governs.**
Read the skill first: its run loop, standing guards, return contract, evidence convention and gate
all apply here unchanged, and this file only adds what is specific to a deep-dive.

It was derived from the first deep-dive that worked, a practitioner's guide to OpenSpec (Aug 2026):
17 chapters, 101 footnotes, five research runs. A second, on GitHub Spec Kit, ran the same shape on a
framework it was not designed for, and its lessons are folded in.

## Before you commit to the full treatment

The full run costs four or five claude.ai research runs, a verification session, an assembly
session, and usually an enrichment cycle. Match the depth to the intent:

| Intent | Runs | Chapters | Use when |
| --- | --- | --- | --- |
| **Full** | 4–5 | 17 | You intend to adopt it, or to run a serious pilot. |
| **Serious look** | 2–3 | 8–10 | Deciding between two finalists. Drop parts IV and V to a single chapter each. |
| **Nothing** | 0 | 0 | You want a survey. Run one landscape package across the field instead, and don't rebuild it per framework. |

Never run the full treatment on a framework you are merely curious about. A survey entry plus one
narrow research run answers curiosity at a fraction of the cost.

## Phase A: scaffold and shape

Open the package with the scaffolder, as the skill's *The package* section shows, titled
`<framework> practitioners guide`.

Fill `README.md` first: the ask, the goals, and especially the non-goals. Then `research-brief.md`,
`deliverable-spec.md`, and the run prompts.

### The reader, and what makes this different from documentation

Write for a senior engineer who already has real mileage on other frameworks of the same kind, and
say which ones in the brief. Anchor everything to what they already know, and do not explain the
field.

This is the most important framing decision, and it changes per subject: **the comparison baseline
is whatever the reader already runs.** For the OpenSpec guide that was Spec Kit and Claude Code plan
mode. For the Spec Kit guide it became OpenSpec and plan mode, because by then OpenSpec had its own
deep-dive. Each new deep-dive becomes a documented baseline for the next one.

### The nine questions

These came from a real practitioner's ask about spec-driven development frameworks, and transferred
to a second framework without modification. Start from them, and adapt the wording for a framework
of another kind:

1. What it is, and what it claims to buy you.
2. How to install and get started, greenfield **and** on an existing codebase.
3. What the loop looks like: stages, what happens in each, what artifacts move.
4. Common practice for human-in-the-loop guards and gates.
5. How to structure and break up a single cycle, including whether it has an equivalent of a
   shaping-PR and implementation-PR split.
6. Quantitative measures for assessing the quality of its artifacts and of what came from them.
7. Best practice for organising work: how broadly to scope one change, keeping sizing consistent.
8. What changes moving from a single developer to a team.
9. How to work across related projects (a backend and an SPA), in a monorepo and in several repos.

Add a tenth only if the framework has a headline mechanic none of these reach.

### The chapter scaffold

Seventeen chapters in six parts. This shape held up across a framework it was not designed for; treat
it as the default and deviate with a reason.

```text
Part I. Ground        1 What it is · 2 The artifact model · 3 Installing and initialising
                      4 The command surface
Part II. The loop     5 The development loop · 6 A change from start to finish
Part III. Governance  7 Human-in-the-loop gates · 8 Structuring a change across pull requests
                      9 Scoping and sizing
Part IV. Quality      10 Assessing a specification · 11 Reviewing an implementation
                      12 Automating review
Part V. Scale         13 From one developer to a team · 14 Across projects and repositories
                      15 Organising specs across a monorepo and multiple repositories
Part VI. Fit          16 Against the frameworks you know · 17 Adopting it
```

**Chapter 6 is the one readers reread.** A complete worked example on an *existing* codebase, with
real artifact contents at every stage and every reconstructed portion labelled. Budget for it
explicitly: no framework has a single public source showing one change end to end, so you will
assemble it from fragments and must say which parts are real.

**Chapter 15 is the most framework-dependent.** One framework has a mechanism for it; another may
have nothing, in which case the chapter is short and says so. An empty finding stated plainly is
worth more than a padded chapter.

### Evidence

The skill's convention applies as it stands. Three points matter more at book length:

- **Ask for `[OBSERVED — absence]` by name in every prompt.** In a young framework, "I searched and
  found nothing" is the most common finding, and the guide's *What this guide could not establish*
  is built from it. It should arrive by instruction, not by luck.
- **Count the tags; never trust a dossier's description of its own mix.** One Spec Kit run described
  itself as extrapolation-heavy, and the counts put it below the run before.
- **Only the exceptions render.** At 285 visible tags the first guide became unreadable and the
  convention had to be rewritten after delivery. Start with the skill's convention, not with tags
  on every claim.

## Phase B: the research runs

The skill's Phase B applies in full: strictly sequential runs, fold-forward phrased as permission,
both dossiers kept on a re-run, the three standing guards, the append-only contradictions log, and
census questions sent to verification. What a deep-dive adds:

### The four-run split

| Run | Covers | Feeds |
| --- | --- | --- |
| 001 | Ground truth: identity, provenance, artifact model, install, init on an existing codebase, command surface, config, integrations, version history | ch 1–4 |
| 002 | The loop, gates, change structure, scoping, and the worked example | ch 5–9 |
| 003 | Quality: what makes a good spec, measurable signals, review, automation, failure modes | ch 10–12 |
| 004 | Scale: solo and team, ownership, merge behaviour, onboarding, cross-app features, monorepo and multi-repo, CI | ch 13–15 |

**Comparison is a standing question in every run**, scoped to that run's dimensions, rather than one
run at the end. Chapter 16 then assembles what the four runs each found.

**The chapter mapping is provisional.** The fold-forward rewrites it: on Spec Kit, run 001 was
re-scoped mid-flight to feed chapter 10 as well, and run 003 had five questions repointed by run
002's findings. Keep the live mapping in `handover.md`.

**Run 004 is usually the thin one; brief it that way.** Spec Kit's scale run was told to expect the
thinnest return, with questions "written to make an empty finding easy to state precisely rather
than easy to pad", and it produced the sharpest absences in the package.

## Phase C: verification, then assembly

The skill's two sessions apply. For a framework, verification means a shallow clone of its
repository and `gh` for issues, pull requests and releases:

```bash
git clone --depth 1 <framework repo> /tmp/verify
gh pr diff <n> --repo <org/repo>
```

Verify anything load-bearing that reached a dossier through an intermediary rather than from the
code. On OpenSpec that was the merge semantics, the validator constants and the generation-prompt
text, all of which had arrived through a documentation-generation site that cites real paths but is
not the code. On Spec Kit, verification overturned seven dossier claims, several of which two
dossiers agreed on. **Record the commit you read at**, and carry it in the guide wherever it makes a
mechanical claim: at a daily release cadence that is the difference between a dated fact and a
wrong one.

Write the assembly prompt after verification, and list in it the claims that must not appear.

## Phase D: the gate

The skill's gate applies, and `research-gate` checks the script-checkable items the deep-dives
learned to check: footnote definitions and their source kind, loose tier tags, anchors, and the two
closing sections. Run it yourself, with the command in the skill's Phase D: a subagent's measurement of its own work is not verification.

## Closing out

- Set `status: done`.
- Cross-link the package from its siblings: the survey it came from, and every other deep-dive whose
  subject it uses as a baseline.

## What the first runs got wrong

- **Runs were specified as parallel-safe.** They are not; each feeds the next.
- **The evidence tiers were rendered on every claim.** The guide became unreadable at 285 tags.
- **Prompt and dossier numbering drifted apart** once session prompts joined the same folder. The
  `brief-NNN` and `session-NNN` series exist because of it.
- **A subagent's measurement of its own work was taken as verification.** Re-run the checks
  yourself.
- **"This playbook overrides that skill" dropped everything the skill still got right.** A session
  told to read the playbook *instead of* the skill shipped ten prompts with no return contract.
  Overriding is a claim about the places the two differ, not a licence to stop reading. That is why
  this file says the skill governs wherever it is silent.
- **A rule placed after its story was read as part of the story.** An earlier playbook gave the
  keep-both-dossiers rule after three paragraphs about the run that produced it, and a cold session
  applied it to that run alone. State the rule first and fence the incident off as a *how we know*
  note.
