# Getting started

This walks through one research package in a project that has never used research-factory, from
installing the plugin to a deliverable that passes its gate. You need Claude Code, bash, and a
claude.ai account with research mode. Expect about 20 minutes of your own time, plus however long
the research run takes on claude.ai.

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
skills load and `research-new` and `research-gate` are on the PATH.

**Following updates or holding a version** is your choice too. A marketplace you add yourself does
not auto-update unless you turn it on under `/plugin` → Marketplaces. The plugin declares a
`version`, so you stay on the version you installed until that changes. See the Claude Code docs on
[keeping plugins updated](https://code.claude.com/docs/en/plugins/install.md#keep-plugins-updated).

**Cloud sessions** (Claude Code on the web) are not supported yet. They see neither user-scope
plugins nor marketplaces declared in a repository, and get plugins only through your claude.ai
account ([docs](https://code.claude.com/docs/en/cloud-environments.md#what-carries-over-from-your-setup)).
That route refuses this plugin: "claude.ai and Cowork don't install a plugin that has a top-level
`bin/` directory" ([docs](https://code.claude.com/docs/en/plugins/components)), and
`research-new` and `research-gate` live in `bin/`.

## 2. Open a package

Tell Claude what you want to find out ("I want to research how teams version their data contracts").
The `research-package` skill picks it up. Or open the package yourself:

```bash
research-new research-package "data contract versioning"
```

It creates `research/YYYY-MM-DD-data-contract-versioning/` at the root of the repository. The
first time, it also writes `research/CLAUDE.md`, which carries the factory's rules into any session
that touches that folder, without changing your repository's own `CLAUDE.md`.

Want the packages somewhere else? Set `RESEARCH_ROOT`, either relative to the repository root
(`RESEARCH_ROOT=docs/research`) or as an absolute path.

## 3. Shape the brief and the spec (you and Claude, about 15 minutes)

Claude interviews you and fills four files:

- `README.md`: what this is, why you asked, goals, and non-goals. Non-goals age better than goals.
- `research-brief.md`: what to find out. Mission, scope, numbered core questions, the verification
  bar. It holds no layout instructions.
- `deliverable-spec.md`: how the result must look. A scaffold and an acceptance checklist, which
  becomes the gate.
- `handover.md`: the decisions, so a fresh session can resume.

Push back if the brief is vague. It is the single biggest lever on what comes back.

## 4. Run the research on claude.ai (you, while it runs)

Claude writes a self-contained prompt to `prompts/001-<what>.md` and stops. It does not run the
research itself: a research sweep from Claude Code costs far more than the same run in claude.ai.

1. Open claude.ai, turn on research mode, and paste the fenced prompt.
2. When it finishes, paste the full result into `reports/dossier.md` without editing it.
3. Tell Claude it's there.

The dossier is evidence. Keep it out of any formatter or linter your repository runs on Markdown.

## 5. Assemble and gate (Claude, in a fresh session if you like)

Claude reads the handover, brief, spec and dossier, and fills the spec's scaffold into
`reports/<name>.md`. Every load-bearing claim gets an evidence marker: a link, `[verified locally:
experiments/<name>]`, or `[model knowledge]`.

Then it runs the acceptance checklist, ticks each box in `deliverable-spec.md` with evidence, flips
the deliverable from `status: draft` to `status: final`, and runs:

```bash
research-gate research/YYYY-MM-DD-data-contract-versioning
```

The gate refuses leftover template text, a deliverable still at draft, a missing dossier, a prompt
still marked `PENDING`, and any unticked or FAILING checklist item. When it passes, the package is
done.

## A digest instead

When the material already exists (a paper, a video, a docs page) and the job is to understand it,
use a digest. There is no brief, spec or research run:

```bash
research-new digest "attention is all you need"
```

Sources go in `sources/links.md`, the explainer in `reports/digest.md`, and the same gate applies.

## Keeping packages

Packages are ordinary files, and the factory does not need git. Keep them the way the project keeps
everything else. The one thing the factory asks is order: each dossier is saved verbatim before any
work is done on it, because it is the research run you paid for.

## Troubleshooting

- **`research-new: command not found`**: the plugin is not enabled in this session. Check `/plugin`,
  then start a new session.
- **Claude doesn't follow the rules in a package**: it loads `research/CLAUDE.md` the first time it
  touches a file in that folder. Ask it to load the `research-package` skill.
- **Packages landed in the wrong folder**: inside git, `research-new` uses the repository's top
  level as the project root; outside git, it uses the current folder. Run it from the project root,
  or set `RESEARCH_ROOT` to an absolute path.
