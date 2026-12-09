#!/bin/bash
# Build a copy of the paper, outside paper/, with the shortened proof of Theorem 1.
#
# The copy replaces lines 106-628 of sections/appendix_theory.tex (subsections A.2 to A.11, up to the
# \qed of the proof of Theorem 1) by T1/paper_proof.tex, and applies T1/tools/notation_edit.py to the
# shared notation section (lines 1-105). paper/ itself is never written.
#
# usage: build_paper.sh [build-dir]     (default: $HOME/lean-build/w21/T1/paper/new)
# Set PROOF=/path/to/file.tex to build with another draft than T1/paper_proof.tex.
set -e
here="$(cd "$(dirname "$0")/.." && pwd)"
repo="$(cd "$here/../../.." && pwd)"
out="${1:-$HOME/lean-build/w21/T1/paper/new}"
proof="${PROOF:-$here/paper_proof.tex}"
rm -rf "$out"
mkdir -p "$(dirname "$out")"
cp -r "$repo/paper" "$out"
cd "$out"
rm -f main.aux main.bbl main.blg main.fdb_latexmk main.fls main.log main.out main.toc main.pdf
src="$repo/paper/sections/appendix_theory.tex"
# guard: find the replaced range dynamically (works before or after HQ's round-1 splice)
start_ln=$(grep -n 'label{pf:sec:outline}' "$src" | head -n 1 | cut -d: -f1)
joint_ln=$(grep -n 'label{pf:sec:joint}' "$src" | head -n 1 | cut -d: -f1)
[ -n "$start_ln" ] && [ -n "$joint_ln" ] || { echo "could not locate pf:sec:outline / pf:sec:joint"; exit 1; }
end_ln=$(sed -n "${start_ln},${joint_ln}p" "$src" | grep -n '\\qed' | tail -n 1 | cut -d: -f1)
[ -n "$end_ln" ] || { echo "could not locate \\qed before pf:sec:joint"; exit 1; }
end_ln=$((start_ln + end_ln - 1))
head -n $((start_ln - 1)) "$src" > head.tmp
if grep -q 'label{pf:eq:post}' head.tmp; then
  python "$here/tools/notation_edit.py" head.tmp
fi
{ cat head.tmp; cat "$proof"; tail -n +$((end_ln + 1)) "$src"; } > sections/appendix_theory.tex
rm head.tmp
latexmk -silent main.tex > build.log 2>&1 || { echo "latexmk failed"; grep -n '^!' main.log | head; exit 1; }
grep 'Output written' main.log
echo "undefined references or citations: $(grep -c 'Warning: Reference\|Warning: Citation' main.log)"
echo "errors: $(grep -c '^!' main.log)"
grep -n 'pf:sec:outline}\|pf:sec:joint}' main.aux | sed 's/.*newlabel{\([^}]*\)}{{\([^}]*\)}{\([0-9]*\)}.*/\1: section \2, page \3/'
