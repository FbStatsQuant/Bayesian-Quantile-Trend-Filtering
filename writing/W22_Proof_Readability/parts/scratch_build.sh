#!/bin/sh
# Build a private copy of the paper with the current parts, without touching paper/.
# Usage (from the repo root): sh writing/W22_Proof_Readability/parts/scratch_build.sh <scratch_dir>
set -e
S="$1"; [ -n "$S" ] || { echo "usage: scratch_build.sh <dir>"; exit 2; }
rm -rf "$S"; mkdir -p "$S"
cp -r paper/main.tex paper/references.bib paper/sections paper/figures paper/latexmkrc "$S"/
cat writing/W22_Proof_Readability/parts/T1.tex writing/W22_Proof_Readability/parts/T2.tex > "$S/sections/appendix_theory.tex"
cd "$S" && latexmk -pdf -bibtex -interaction=nonstopmode -quiet main.tex >/dev/null 2>&1 || true
grep -a -c '^! ' main.log | sed 's/^/errors: /'
grep -a -E 'undefined|multiply defined|Overfull' main.log | head -20
grep -a 'Output written' main.log | tail -1
