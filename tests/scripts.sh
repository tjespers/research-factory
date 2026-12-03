#!/usr/bin/env bash
# Exercise research-new and research-gate in a throwaway repo with an empty HOME, so nothing on
# this machine (user skills, settings, memory) can make them pass by accident.
#
#   tests/scripts.sh
#
# Exits 0 when every case behaves, 1 otherwise. Needs bash, git and coreutils.

set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BIN="${HERE}/plugins/research-factory/bin"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export HOME="${WORK}/home"
export PATH="${BIN}:${PATH}"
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
  else
    FAILED=$((FAILED + 1)); echo "FAIL  $label (wanted exit $want, got $got)"; printf '%s\n' "$out" | sed 's/^/      /'
  fi
}
contains() { # contains <label> <file> <fixed-string>
  if grep -qF -- "$3" "$2"; then PASSED=$((PASSED + 1)); echo "ok    $1"
  else FAILED=$((FAILED + 1)); echo "FAIL  $1 ('$3' not in $2)"; fi
}

D=2026-12-03
PKG="research/${D}-vector-db-landscape-pricing-2026"
DIG="research/${D}-attention-is-all-you-need"

# ---- research-new --------------------------------------------------------------------------
expect 1 "refuses outside a git repo"        bash -c "cd '${WORK}' && research-new digest x"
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
printf '# Findings\n\nA cited fact. https://example.org\n' > "${PKG}/reports/dossier.md"
printf -- '---\ntarget: claude.ai research mode\ndate: %s\npurpose: run 1\nresult: reports/dossier.md\n---\n\n```text\nprompt\n```\n' "$D" > "${PKG}/prompts/001-research-run.md"
printf -- '---\ntitle: Guide\nstatus: final\n---\n\n# Guide\n\nA claim.[^1]\n\n[^1]: [Example](https://example.org)\n' > "${PKG}/reports/guide.md"
sed 's/^- \[ \]/- [x]/' "${PKG}/deliverable-spec.md" > "${WORK}/spec" && cp "${WORK}/spec" "${PKG}/deliverable-spec.md"
sed 's/^status: pending.*/status: done/' "${PKG}/reports/verification-notes.md" > "${WORK}/v" && cp "${WORK}/v" "${PKG}/reports/verification-notes.md"
expect 0 "passes a filled research-package"  research-gate "$PKG"

# ---- research-gate: each failure on its own ------------------------------------------------
cp "${PKG}/deliverable-spec.md" "${WORK}/spec.ok"
awk '/^- \[x\] Diagrams and tables/ { print "<!-- one-line note -->"; print "- [x] Diagrams: FAILING, table 3 is decoration"; next } { print }' \
  "${WORK}/spec.ok" > "${PKG}/deliverable-spec.md"
expect 1 "fails a FAILING checklist item"    research-gate "$PKG"
sed 's/^- \[x\] Diagrams and tables/- [ ] Diagrams and tables/' "${WORK}/spec.ok" > "${PKG}/deliverable-spec.md"
expect 1 "fails an unticked checklist item"  research-gate "$PKG"
cp "${WORK}/spec.ok" "${PKG}/deliverable-spec.md"

cp "${PKG}/reports/guide.md" "${WORK}/guide.ok"
sed 's/^status: final/status: draft/' "${WORK}/guide.ok" > "${PKG}/reports/guide.md"
expect 1 "fails a deliverable at draft"      research-gate "$PKG"
{ cat "${WORK}/guide.ok"; printf '\n<!-- todo -->\n'; } > "${PKG}/reports/guide.md"
expect 1 "fails a leftover guidance comment" research-gate "$PKG"
{ cat "${WORK}/guide.ok"; printf '\n## Acceptance checklist\n\n- [x] x\n'; } > "${PKG}/reports/guide.md"
expect 1 "fails a leaked checklist"          research-gate "$PKG"
cp "${WORK}/guide.ok" "${PKG}/reports/guide.md"

sed 's|^result: .*|result: PENDING            # later|' "${PKG}/prompts/001-research-run.md" > "${WORK}/p" && cp "${WORK}/p" "${PKG}/prompts/001-research-run.md"
expect 1 "fails a prompt still PENDING"      research-gate "$PKG"
sed 's|^result: .*|result: reports/dossier.md|' "${WORK}/p" > "${PKG}/prompts/001-research-run.md"
: > "${PKG}/reports/dossier.md"
expect 1 "fails an empty dossier"            research-gate "$PKG"
printf '# Findings\n' > "${PKG}/reports/dossier.md"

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
