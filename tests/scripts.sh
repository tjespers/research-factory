#!/usr/bin/env bash
# Exercise research-new and research-gate in a throwaway repo, and in a plain folder outside git,
# with an empty HOME, so nothing on this machine (user skills, settings, memory) can make them pass
# by accident.
#
#   tests/scripts.sh          VERBOSE=1 shows what each case printed
#
# Exits 0 when every case behaves, 1 otherwise. Needs bash, git and coreutils.

set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN="${HERE}/plugins/research-factory"
SCRIPTS="${PLUGIN}/scripts"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export HOME="${WORK}/home"
export PATH="${SCRIPTS}:${PATH}"   # for these tests only; the skills call the scripts by full path
unset RESEARCH_ROOT
mkdir -p "$HOME" "${WORK}/repo"
cd "${WORK}/repo" && git init -q -b main

PASSED=0
FAILED=0
expect() { # expect <exit-code> <label> <command...>
  local want="$1" label="$2"; shift 2
  local out got
  out="$("$@" 2>&1)"; got=$?
  if [ "$got" -eq "$want" ]; then
    PASSED=$((PASSED + 1)); echo "ok    $label"
    [ -n "${VERBOSE:-}" ] && printf '%s\n' "$out" | grep -v '^research-gate:' | sed 's/^/      /' 
  else
    FAILED=$((FAILED + 1)); echo "FAIL  $label (wanted exit $want, got $got)"; printf '%s\n' "$out" | sed 's/^/      /'
  fi
}
contains() { # contains <label> <file> <fixed-string>
  if grep -qF -- "$3" "$2"; then PASSED=$((PASSED + 1)); echo "ok    $1"
  else FAILED=$((FAILED + 1)); echo "FAIL  $1 ('$3' not in $2)"; fi
}

# ---- plugin layout -------------------------------------------------------------------------
expect 0 "ships no top-level bin/ (claude.ai refuses one)" test ! -e "${PLUGIN}/bin"
expect 1 "calls no script by bare name"      grep -rnE '(^|`)research-(new|gate) ' "${PLUGIN}/skills" "${PLUGIN}/templates"
expect 1 "names CLAUDE_PLUGIN_ROOT only in SKILL.md" bash -c "grep -rl CLAUDE_PLUGIN_ROOT '${PLUGIN}' | grep -v '/SKILL\.md\$'"

D=2026-12-03
PKG="research/${D}-vector-db-landscape-pricing-2026"
DIG="research/${D}-attention-is-all-you-need"

# ---- research-new --------------------------------------------------------------------------
expect 0 "scaffolds outside git, in the current folder" bash -c "mkdir -p '${WORK}/plain' && cd '${WORK}/plain' && research-new digest plain '$D' && test -f '${WORK}/plain/research/${D}-plain/README.md'"
expect 0 "runs by full path, off the PATH"   bash -c "mkdir -p '${WORK}/offpath' && cd '${WORK}/offpath' && PATH=/usr/bin:/bin '${SCRIPTS}/research-new' digest offpath '$D' && test -f '${WORK}/offpath/research/${D}-offpath/README.md'"
expect 1 "gates by slug outside git"         bash -c "cd '${WORK}/plain' && research-gate '${D}-plain'"
expect 0 "scaffolds a research-package"      research-new research-package 'Vector DB: landscape & pricing | 2026' "$D"
expect 0 "scaffolds a digest"                research-new digest "Attention is all you need" "$D"
expect 1 "refuses an existing folder"        research-new digest "Attention is all you need" "$D"
expect 2 "refuses an unknown type"           research-new ephemeral "x" "$D"
expect 2 "refuses a malformed date"          research-new digest "x" "03-12-2026"
contains "writes the packages CLAUDE.md"     research/CLAUDE.md "Research packages"
contains "keeps & and | in the title"        "${PKG}/README.md" 'title: Vector DB: landscape & pricing | 2026'
expect 1 "leaves no placeholders"            grep -rq '{{' research
expect 0 "honours a relative RESEARCH_ROOT"  bash -c "mkdir -p src/deep && cd src/deep && RESEARCH_ROOT=docs/research research-new digest nested '$D' && test -f '${WORK}/repo/docs/research/${D}-nested/README.md'"
expect 0 "honours an absolute RESEARCH_ROOT" bash -c "cd '${WORK}' && RESEARCH_ROOT='${WORK}/abs' research-new digest absolute '$D' && test -f '${WORK}/abs/CLAUDE.md'"

# ---- research-gate: fresh packages fail ----------------------------------------------------
expect 1 "fails a fresh research-package"    research-gate "$PKG"
expect 1 "fails a fresh digest, by slug"     research-gate "${D}-attention-is-all-you-need"
expect 2 "refuses a folder that isn't a package" research-gate src

# ---- research-gate: a filled research-package passes ---------------------------------------
printf '# Findings\n\nA cited fact [DOCUMENTED]. https://example.org\n' > "${PKG}/reports/dossier-001-landscape.md"
printf -- '---\nrun: "001"\ntarget: claude.ai research mode\ndate: %s\nfeeds: all\nstate: filed   # done\noutput: reports/dossier-001-landscape.md\n---\n\n```text\nprompt\n```\n' "$D" > "${PKG}/prompts/brief-001-landscape.md"
cat > "${PKG}/reports/guide.md" <<'GUIDE'
---
title: Guide
status: final
---

# Guide

- [Findings](#findings)
- [Findings, again](#findings-1)
- [What this could not establish](#what-this-could-not-establish)

## Findings

A sourced claim.[^docs] Another, from a third party.[^blog] Writing `[DOCUMENTED]` in code is
fine, and so is a span that runs `across
[OBSERVED] a line break`.

> **Inference — no source.** A reasoned point, from the two sources above. [EXTRAPOLATED]

```text
[^nodef] and [OBSERVED] inside a code block are not checked
```

## Findings

A second section with the same name gets the anchor findings-1.

## What this could not establish

Nobody has measured X.

## What was cut

Nothing.

## References

[^docs]: **First-party.** [Docs](https://example.org/docs)
[^blog]: **Third-party**, independent. [Blog](https://example.org/blog)
GUIDE
sed 's/^- \[ \]/- [x]/' "${PKG}/deliverable-spec.md" > "${WORK}/spec" && cp "${WORK}/spec" "${PKG}/deliverable-spec.md"
sed 's/^status: pending.*/status: done/' "${PKG}/reports/verification-notes.md" > "${WORK}/v" && cp "${WORK}/v" "${PKG}/reports/verification-notes.md"
expect 0 "passes a filled research-package"  research-gate "$PKG"

# ---- research-gate: each failure on its own ------------------------------------------------
cp "${PKG}/deliverable-spec.md" "${WORK}/spec.ok"
awk '/^- \[x\] Diagrams and tables/ { print "<!-- one-line note -->"; print "- [x] Diagrams: FAILING, table 3 is decoration"; next } { print }' \
  "${WORK}/spec.ok" > "${PKG}/deliverable-spec.md"
expect 1 "fails a FAILING checklist item"    research-gate "$PKG"
awk '/^- \[x\] Diagrams and tables/ { print; print "  Evidence: FAILING, table 3 is decoration"; next } { print }' \
  "${WORK}/spec.ok" > "${PKG}/deliverable-spec.md"
expect 1 "fails FAILING on an item's next line"  research-gate "$PKG"
awk '/^## Acceptance checklist/ { print; print ""; print "Tick every box, or flag the item FAILING with one line of evidence."; next } { print }' \
  "${WORK}/spec.ok" > "${PKG}/deliverable-spec.md"
expect 0 "passes FAILING in the checklist prose" research-gate "$PKG"
sed 's/^- \[x\] Diagrams and tables/- [ ] Diagrams and tables/' "${WORK}/spec.ok" > "${PKG}/deliverable-spec.md"
expect 1 "fails an unticked checklist item"  research-gate "$PKG"
cp "${WORK}/spec.ok" "${PKG}/deliverable-spec.md"

G="${PKG}/reports/guide.md"
cp "$G" "${WORK}/guide.ok"
guide_case() { # guide_case <label> <shell snippet that rewrites $G from ${WORK}/guide.ok>
  bash -c "G='$G'; OK='${WORK}/guide.ok'; $2"
  expect 1 "$1" research-gate "$PKG"
  cp "${WORK}/guide.ok" "$G"
}
guide_case "fails a deliverable at draft"             'sed "s/^status: final/status: draft/" "$OK" > "$G"'
guide_case "fails a leftover guidance comment"        '{ cat "$OK"; printf "\n<!-- todo -->\n"; } > "$G"'
guide_case "fails a leaked checklist"                 '{ cat "$OK"; printf "\n## Acceptance checklist\n\n- [x] x\n"; } > "$G"'
guide_case "fails a footnote with no definition"      'sed "s/^Nobody has measured X\./Nobody has measured X.[^gone]/" "$OK" > "$G"'
guide_case "fails a footnote never referenced"        '{ cat "$OK"; printf "[^spare]: **First-party.** [x](https://example.org)\n"; } > "$G"'
guide_case "fails a footnote without its source kind" 'sed "s/^\[^blog\]: \*\*Third-party\*\*, independent\./[^blog]:/" "$OK" > "$G"'
guide_case "fails a tier tag left in the text"        'sed "s/^Nothing\./Nothing [OBSERVED — absence]./" "$OK" > "$G"'
guide_case "fails EXTRAPOLATED outside an Inference"  'sed "s/^Nothing\./Nothing [EXTRAPOLATED]./" "$OK" > "$G"'
guide_case "fails a link to a missing anchor"         'sed "s/^Nothing\./See [x](#nowhere)./" "$OK" > "$G"'
guide_case "fails a heading with & in it"             'sed "s/^## What was cut/## What was cut \& why/" "$OK" > "$G"'
guide_case "fails an empty could-not-establish"       'grep -v "^Nobody has measured X" "$OK" > "$G"'
guide_case "fails a missing What was cut"             'sed "s/^## What was cut/## Leftovers/" "$OK" > "$G"'
sed -e 's/^## What this could not establish/## 11. What this could not establish/' \
    -e 's/^## What was cut/## 12. What was cut/' -e 's/(#what-this-could-not-establish)/(#11-what-this-could-not-establish)/' \
    -e 's/(#what-was-cut)/(#12-what-was-cut)/' "${WORK}/guide.ok" > "$G"
expect 0 "passes numbered closing headings"  research-gate "$PKG"
cp "${WORK}/guide.ok" "$G"
expect 0 "passes once the guide is restored" research-gate "$PKG"

B="${PKG}/prompts/brief-001-landscape.md"
cp "$B" "${WORK}/brief.ok"
sed 's/^state: .*/state: ready/' "${WORK}/brief.ok" > "$B"
expect 1 "fails a run prompt not yet filed"   research-gate "$PKG"
sed 's|^output: .*|output: reports/dossier-009-missing.md|' "${WORK}/brief.ok" > "$B"
expect 1 "fails a filed prompt with no dossier" research-gate "$PKG"
sed 's/^state: .*/state: dropped/' "${WORK}/brief.ok" > "$B"
expect 0 "passes a prompt dropped on purpose" research-gate "$PKG"
rm "$B"
printf -- '---\ntarget: claude.ai research mode\ndate: %s\npurpose: run 1\nresult: PENDING   # later\n---\n' "$D" > "${PKG}/prompts/001-research-run.md"
expect 1 "fails a 0.1.0 prompt still PENDING" research-gate "$PKG"
sed -i.bak 's|^result: .*|result: reports/dossier-001-landscape.md|' "${PKG}/prompts/001-research-run.md" && rm -f "${PKG}/prompts/001-research-run.md.bak"
expect 0 "passes a 0.1.0 prompt that was run" research-gate "$PKG"
rm "${PKG}/prompts/001-research-run.md"
cp "${WORK}/brief.ok" "$B"

cp "${PKG}/reports/dossier-001-landscape.md" "${WORK}/dossier.ok"
: > "${PKG}/reports/dossier-001-landscape.md"
expect 1 "fails an empty dossier"            research-gate "$PKG"
cp "${WORK}/dossier.ok" "${PKG}/reports/dossier-001-landscape.md"

sed 's/^status: done/status: pending/' "${WORK}/v" > "${PKG}/reports/verification-notes.md"
expect 1 "fails verification notes still pending" research-gate "$PKG"
sed 's/^status: done/status: skipped/' "${WORK}/v" > "${PKG}/reports/verification-notes.md"
expect 0 "passes verification skipped on purpose" research-gate "$PKG"
cp "${WORK}/v" "${PKG}/reports/verification-notes.md"
expect 0 "passes again once restored"        research-gate "$PKG"

# ---- research-gate: a filled digest passes -------------------------------------------------
printf -- '---\ntitle: Attention\ntype: digest\nstatus: final\n---\n\n# Attention\n\nTransformers use attention.[^1]\n\n[^1]: [Vaswani et al.](https://arxiv.org/abs/1706.03762)\n' > "${DIG}/reports/digest.md"
printf '# Sources\n\n| 1 | [Attention is all you need](https://arxiv.org/abs/1706.03762) | paper | primary | read |\n' > "${DIG}/sources/links.md"
expect 0 "passes a filled digest"            research-gate "$DIG"

echo
echo "${PASSED} passed, ${FAILED} failed"
[ "$FAILED" -eq 0 ]
