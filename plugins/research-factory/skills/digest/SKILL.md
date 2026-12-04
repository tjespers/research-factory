---
name: digest
description: >
  Turn material that already exists (a link, article, paper, video transcript, thread or docs
  page) into an explainer kept on disk in the project you are working in: sources in, a digest out,
  every claim traceable. Use when someone says "explain this to me", "digest this paper", "what is
  this video actually saying", "summarise this for the team", or drops a link and wants to understand
  it. The job is comprehension, not discovery. If the question needs material to be found (a survey,
  a comparison, "what's the state of X"), use the research-package skill instead.
license: Apache-2.0
metadata:
  author: Tim Jespers
  version: 0.2.0
---

# Digest

A digest explains material that already exists. Nothing has to be found, so there is no research
brief, no spec, and no research run. It is usually one session.

## Create it

Call the plugin's scaffolder by the full path shown, since its scripts are not on the PATH:

```bash
"${CLAUDE_PLUGIN_ROOT}/scripts/research-new" digest "attention is all you need"
```

It writes to `research/` at the project root (the git repository's top level, or the current
folder outside git), or to `$RESEARCH_ROOT`, and prints the folder. If the shell cannot find the script, the plugin is not loaded properly in this session: say so.

```text
research/YYYY-MM-DD-slug/
├── README.md          what this is, why, goals, non-goals, status
├── sources/links.md   every source that fed it, and why each one is there
└── reports/digest.md  the explainer
```

## Work it

1. **README first.** What the requester wants to walk away understanding or able to do, in their own
   framing, plus non-goals: the rabbit holes this is not going down.
2. **Sources.** Record every source in `sources/links.md` before using it, with a line on why it is
   there and any provenance flag: contested, outdated, vendor-authored, primary or secondary.
3. **Read the material.** Fetching the pages the requester gave you is fine. If understanding them
   turns into a search across many sources, stop: that is a research package, and its research runs
   on claude.ai. Say so and offer to open one.
4. **Write `reports/digest.md`** to its template's sections: context, the core idea, how it actually
   works, what is non-obvious, limitations and criticism, takeaways, where to go deeper. Write the
   one-paragraph summary at the top last. A digest is never a press release: say where the source is
   weak, contested or self-serving.
5. **Evidence.** Every load-bearing claim carries a footnote to a source in `sources/links.md`, or is
   marked `[model knowledge]` when it comes from you rather than the material. Never blend the two.

No numeric length targets: cover what the material needs and stop.

## Gate it

1. Strip every guidance comment from `reports/digest.md`.
2. Flip its frontmatter from `status: draft` to `status: final`.
3. Run `"${CLAUDE_PLUGIN_ROOT}/scripts/research-gate" <package-folder>`. It refuses leftover `{{placeholders}}` or `<!--` guidance and
   a digest still at `draft`. Fix what it names and run it again.
4. Set `status: done` in the README.

If the digest grows teeth and becomes a real research question, open a research package with
`"${CLAUDE_PLUGIN_ROOT}/scripts/research-new" research-package "<title>"` and link the two folders from their READMEs.
