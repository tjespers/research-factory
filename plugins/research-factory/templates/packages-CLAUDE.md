# Research packages

Every folder here is a research package made with the research-factory plugin. One folder is one
question: what was asked and why, the prompts used, the sources, and the output. Folder names are
`YYYY-MM-DD-slug`, dated the day the package was opened, and are never renamed.

Before working on a package, load the plugin's skill for its type (the `type:` in its README):
`research-package` or `digest`. They hold the method. If neither skill is available, the plugin is
not enabled in this session. Install it with `/plugin` from the research-factory marketplace rather
than working from memory.

Rules that hold in every package, whatever this repository's other conventions are:

1. **The brief and the spec stay apart.** `research-brief.md` says what to find out, and the run
   prompts carry it to the research engine. `deliverable-spec.md` says how the result must look and
   never goes to the engine.
2. **Research runs on claude.ai, never from Claude Code, one run at a time.** Write each prompt to
   `prompts/`, hand it to the requester, file what comes back verbatim, and fold it into the next
   prompt before that one runs. Do not start a deep-research workflow or a broad web sweep from
   this session.
3. **Every load-bearing claim carries its evidence**: a footnote that says whether its source is
   first-party or third-party, an `> **Inference` block for reasoning, `[verified locally:
   experiments/<name>]`, or `[model knowledge]`. Nothing ships until the acceptance checklist is
   ticked and the plugin's `research-gate` script passes on the package. The skill's gate step
   gives the command.
4. **No numeric length targets.** Specify coverage and let the length follow.

`reports/dossier*.md` is research output filed verbatim. It is evidence: do not reformat it.
`reports/verification-notes.md`, where present, outranks every dossier.

New package: load the `research-package` or `digest` skill. It creates the folder with the
plugin's `research-new` script.
