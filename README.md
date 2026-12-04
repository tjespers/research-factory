# research-factory

A Claude Code plugin that turns a question into a shaped, evidenced research package inside the
project you are working in. Questions go in; packages come out: a brief, the research the brief
produced, and a document assembled to a spec and checked against it.

Start here: [docs/getting-started.md](docs/getting-started.md).

## What makes it this factory

Three rules hold in every package, whatever the host repository's other conventions are:

1. **The brief and the spec stay apart.** The research brief says what to find out and goes to the
   research engine. The deliverable spec says how the result must look and never does. An engine
   handed the layout writes its own report shape over yours.
2. **Research runs on claude.ai, never from Claude Code.** Claude Code shapes the prompt and
   assembles the result. A research sweep from a Claude Code session can use a whole plan allowance
   in under an hour.
3. **Evidence markers and a gate.** Every load-bearing claim is a link, `[verified locally: …]`, or
   `[model knowledge]`. Nothing is done until the acceptance checklist is ticked and `research-gate`
   passes.

Everything else, including whether and how packages are committed, belongs to the host project.
The factory does not need git.

## What the plugin ships

| Piece | What it does |
| --- | --- |
| `research-package` skill | Shapes the brief and spec, writes the claude.ai prompt, assembles the dossier, runs the gate |
| `digest` skill | Sources in, explainer out, for material that already exists |
| `research-new` | Scaffolds a package under `research/` at the project root, or `$RESEARCH_ROOT` |
| `research-gate` | Refuses a package that is not finished |
| templates | The research-package and digest folders, and the packages folder's `CLAUDE.md` |

A host project gets one folder: its `CLAUDE.md` and the packages. No hooks, no config, no index.

## Repository layout

```text
.claude-plugin/marketplace.json     this repository is its own marketplace
plugins/research-factory/
  .claude-plugin/plugin.json        name and version
  skills/research-package/          SKILL.md, plus a scaffold, a worked spec and a worked brief
  skills/digest/                    SKILL.md
  bin/                              research-new, research-gate (on the PATH while enabled)
  templates/                        what research-new copies
docs/getting-started.md             from install to a gated package
tests/scripts.sh                    the scripts' test suite
```

## Developing

Run the scripts' tests, which use a throwaway repository and an empty `HOME`:

```bash
tests/scripts.sh
```

Try the plugin from a checkout without installing it:

```bash
claude --plugin-dir plugins/research-factory
```

Bump `version` in `plugins/research-factory/.claude-plugin/plugin.json` for any change consumers
should receive. A consumer holding a version stays on it until that string changes.

## Status

Version 0.1.0. Not yet included:

- Rendering. Themed PDF output (md2pdf) belongs to the factory and is the next piece to arrive.
- Multi-run packages: numbered dossiers, a run ledger in the handover, prompts that carry forward
  what earlier runs established.

The method was first developed in a personal learning workspace and extracted from it on
3 December 2026.

## Licence

Apache-2.0, as declared in the plugin manifest and in `skills/research-package/LICENSE.txt`.
