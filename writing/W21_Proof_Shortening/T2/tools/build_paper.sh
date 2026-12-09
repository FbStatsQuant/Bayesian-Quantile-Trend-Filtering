#!/usr/bin/env bash
# W21 / T2: build two copies of the paper with the shortened proof of Theorem 2, outside paper/.
# Usage: bash build_paper.sh   (run from anywhere; needs latexmk and pdftotext)
set -e
REPO="$(cd "$(dirname "$0")/../../../.." && pwd)"
T2="$REPO/writing/W21_Proof_Shortening/T2"
B="$HOME/lean-build/w21/T2"
for v in new new_cp; do
  d="$B/paper_$v"
  rm -rf "$d"; mkdir -p "$d"; cp -r "$REPO/paper/." "$d/"
  git -C "$REPO" show c3cee839:paper/sections/appendix_theory.tex > "$d/sections/appendix_theory_base.tex"
  flag=""; [ "$v" = new_cp ] && flag="--clearpage"
  python "$T2/tools/splice_paper.py" "$d/sections/appendix_theory_base.tex" \
    "$T2/paper_proof.tex" "$d/sections/appendix_theory.tex" $flag
  rm -f "$d/sections/appendix_theory_base.tex"
  (cd "$d" && rm -f main.aux main.pdf main.fdb_latexmk main.fls main.log main.out main.toc main.bbl main.blg \
    && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex > build_w21.log 2>&1; echo "$v: latexmk exit $?")
  (cd "$d" && grep -c "undefined\|multiply defined" main.log | sed "s/^/$v: undefined or multiply defined lines in main.log: /"; \
    grep -c "^LaTeX Warning\|^Package .* Warning\|^Overfull\|^Underfull" main.log | sed "s/^/$v: warning lines: /"; \
    grep -o "newlabel{pf:sec:joint}{{[^}]*}{[0-9]*}\|newlabel{pf:sec:prior}{{[^}]*}{[0-9]*}" main.aux; \
    pdfinfo main.pdf | grep Pages)
done
