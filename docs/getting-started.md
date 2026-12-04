# Getting started

This walks through one research package in a project that has never used research-factory, from
installing the plugin to a deliverable that passes its gate. You need Claude Code, bash, and a
claude.ai account with research mode. Expect about 20 minutes of your own time to shape the
brief, a few minutes per research run to paste and save it, and however long the runs take on
claude.ai.

## 1. Add the marketplace and install the plugin

This repository is its own plugin marketplace. In a Claude Code session, add it from a local
checkout or from wherever the repository is hosted:

```text
/plugin marketplace add /path/to/research-factory
/plugin install research-factory@research-factory
```

The install asks for a scope. Pick by where you want the factory to be available:

| Scope | Available in | Recorded in |
| --- | --- | --- |
| user | every project on this machine | `~/.claude/settings.json` |
| project | this repository, for everyone who clones it | `.claude/settings.json` (committed) |
| local | this repository, for you only | `.claude/settings.local.json` |

From a terminal, the same install with an explicit scope:

```bash
claude plugin install research-factory@research-factory --scope project
```

A project-scope install records the plugin for collaborators, but each of them still runs the
install command once. Start a new session (or run `/reload-plugins`) after installing, so the
skills load.

The plugin's two scripts, `research-new` and `research-gate`, are not on your PATH. The skills call
them by their full path inside the plugin. To run one yourself from a terminal, use its path in your
checkout of this repository, as the examples below do.

**Following updates or holding a version** is your choice too. A marketplace you add yourself does
not auto-update unless you turn it on under `/plugin` → Marketplaces. The plugin declares a
`version`, so you stay on the version you installed until that changes. See the Claude Code docs on
[keeping plugins updated](https://code.claude.com/docs/en/plugins/install.md#keep-plugins-updated).

**Cloud sessions** (Claude Code on the web) have not been tried yet. They see neither user-scope
plugins nor marketplaces declared in a repository, and get plugins only through your claude.ai
account ([docs](https://code.claude.com/docs/en/cloud-environments.md#what-carries-over-from-your-setup)).
That route refuses a plugin with files in a top-level `bin/` directory
([docs](https://code.claude.com/docs/en/plugins/components)). Up to 0.2.0 this plugin kept its
scripts there; since 0.2.1 they live in `scripts/`, and `claude plugin validate --strict`, which
checks for this from Claude Code 2.1.336, passes. Whether the plugin then installs and runs in a
cloud session has not been observed.

## 2. Open a package

Tell Claude what you want to find out ("I want to research how teams version their data contracts").
The `research-package` skill picks it up. Or open the package yourself from a terminal:

```bash
/path/to/research-factory/plugins/research-factory/scripts/research-new research-package "data contract versioning"
```

It creates `research/YYYY-MM-DD-data-contract-versioning/` at the project root (the repository's
top level, or the current folder outside git). The first time, it also writes `research/CLAUDE.md`, which carries the factory's rules into any session
that touches that folder, without changing your repository's own `CLAUDE.md`.

Want the packages somewhere else? Set `RESEARCH_ROOT`, either relative to the project root
(`RESEARCH_ROOT=docs/research`) or as an absolute path.

## 3. Shape the brief, the spec and the run plan (you and Claude, about 20 minutes)

Claude interviews you and fills four files:

- `README.md`: what this is, why you asked, goals, and non-goals. Non-goals age better than goals.
- `research-brief.md`: what to find out. Mission, reader, scope, numbered core questions, the
  verification bar, three standing guards, and the run plan: which questions go in which run, ground
  truth first. A narrow question needs one run. It holds no layout instructions.
- `deliverable-spec.md`: how the result must look. A scaffold, the evidence convention, and an
  acceptance checklist, which becomes the gate.
- `handover.md`: the decisions and a run ledger, so a fresh session can resume.

Push back if the brief is vague. It is the single biggest lever on what comes back.

## 4. Run the research on claude.ai, one run at a time (you, while it runs)

Claude writes a self-contained prompt per run to `prompts/brief-NNN-<slug>.md`. It does not run the
research itself: a research sweep from Claude Code costs far more than the same run in claude.ai.
For each run, in order:

1. Open claude.ai, turn on research mode, and paste the fenced prompt.
2. When it finishes, save the full result to the file the prompt names
   (`reports/dossier-NNN-<slug>.md`) without editing it, and tell Claude it's there.
3. Claude reads it and rewrites the remaining prompts with what it established. Only then run the
   next one.

Runs are never parallel: the first result often changes what the second should ask. The dossiers are
evidence, so keep them out of any formatter or linter your project runs on Markdown.

## 5. Verify, assemble and gate (Claude, in fresh sessions)

Claude writes two session prompts to `prompts/`, each for a fresh Claude Code session:

1. **Verification** settles the facts the deliverable leans on from source (clones, `gh`, small
   experiments), with no web browsing, and writes `reports/verification-notes.md`. That file
   outranks every dossier. A small package can skip it on purpose.
2. **Assembly** starts in plan mode, maps every section of the spec to its evidence, then writes the
   deliverable to `reports/<name>.md`. Sourced claims carry footnotes that say whether the source is
   first-party or third-party; reasoning sits in `> **Inference` blocks; what could not be
   established and what was cut each get their own section.

Then Claude runs the acceptance checklist, ticks each box in `deliverable-spec.md` with evidence,
flips the deliverable from `status: draft` to `status: final`, and runs the gate. To run it
yourself:

```bash
/path/to/research-factory/plugins/research-factory/scripts/research-gate research/YYYY-MM-DD-data-contract-versioning
```

The gate refuses leftover template text, a deliverable still at draft, a run prompt not yet filed,
verification notes still pending, any unticked or FAILING checklist item, and a deliverable with
broken footnotes or anchors, loose evidence tags, or a missing closing section. When it passes, the
package is done.

## A digest instead

When the material already exists (a paper, a video, a docs page) and the job is to understand it,
use a digest. There is no brief, spec or research run. Ask Claude for one, which loads the
`digest` skill, or open it yourself:

```bash
/path/to/research-factory/plugins/research-factory/scripts/research-new digest "attention is all you need"
```

Sources go in `sources/links.md`, the explainer in `reports/digest.md`, and the same gate applies.

## Keeping packages

Packages are ordinary files, and the factory does not need git. Keep them the way the project keeps
everything else. The one thing the factory asks is order: each dossier is saved verbatim before any
work is done on it, because it is the research run you paid for.

## Troubleshooting

- **Claude says it cannot find the `research-new` script**: the plugin is not loaded properly in
  this session. Check `/plugin`, then start a new session.
- **`research-new: command not found` in a terminal**: expected since 0.2.1, which took the scripts
  off the PATH. Run them by their path, as in step 2.
- **Claude doesn't follow the rules in a package**: it loads `research/CLAUDE.md` the first time it
  touches a file in that folder. Ask it to load the `research-package` skill.
- **Packages landed in the wrong folder**: inside git, `research-new` uses the repository's top
  level as the project root; outside git, it uses the current folder. Run it from the project root,
  or set `RESEARCH_ROOT` to an absolute path.
