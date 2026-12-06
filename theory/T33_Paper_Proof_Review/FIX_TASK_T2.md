# T33 fix task, Theorem 2 list (HQ triage of R-T2; Felipe order 12-06)

You are the T33 fixer: a fresh Fable 5.2 on Claude Personal at effort high. You edit the paper, but **only** the edits listed below. Felipe's order via HQ covers these edits to the paper.

## Base
- Writing freezes `paper/sections/theory.tex` and `paper/sections/appendix_theory.tex` for you, at the W20 commit **`<W20>`** (the Theory head fills this in when it spawns you). Work on that version in the working tree.
- The triage cites line numbers at `cd4a9e9`. W20 moves `theory.tex` l.150 and after down by one line. It renames $M_j$, $C_j$, $c_j$ to $M_{(j)}$, $C_{(j)}$, $c_{(j)}$, along with the other renames in `writing/W20_Polish/POLISH_LOG.md` §3. So locate each edit by its text, not by its line number, and use the W20 notation.

## Edits (apply ONLY these)

### FIX-1: the onset of Theorem 1 is free of τ (T2-01)
- **Where:** the statement of Theorem 1 (`thm:contraction`), in `theory.tex`; at `cd4a9e9` this is l.77.
- **Replace** "…, and not on $\tau$; $n_0$ may also depend on $n_1$."
- **With** "…; $n_0$ depends only on these constants and on $n_1$. None of $M$, $C$ and $n_0$ depends on $\tau$."
- **Keep** the rest of the sentence (the list of constants) exactly as it is.

**Supporting edit in A.12.** In `appendix_theory.tex` A.12, in the paragraph headed "Theorem … at each level" (at `cd4a9e9` it is around l.826):
- **Replace** the argument that reads τ-freeness of $n_0^{(l)}$ out of the proof: from "For $n_0^{(l)}$ this is read from the proof of Theorem…" through "…which concern properness only."
- **With** a citation of the statement: "…; by Theorem~\ref{thm:contraction}, none of the three depends on $\tau_l$."
- **Keep** the preceding clauses on what $M^{(l)}$, $C^{(l)}$ and $n_0^{(l)}$ depend on.
- **Also keep** the phrase "with $n_0^{(l)}$ chosen as at the end of Appendix~\ref{pf:sec:main}" only if it is still needed; if it is not, drop it.

### FIX-2: $g_0$ is a lower bound on the separation (T2-03)
- **Scope remark,** `theory.tex` l.145 at `cd4a9e9`: $g_0=\min\{L,\min_j(\tau_{j+1}-\tau_j)/\bar f\}$ is "a lower bound on the separation of the true curves", not "the separation". Change only that phrase.
- **A.12, where $g_0$ is introduced** (`cd4a9e9` l.828, "Let $g_0$ be the separation of Lemma…"): change it to "Let $g_0$ be the lower bound on the separation given by Lemma…". Keep the label reference.

### OPTIONAL: T2-06 (apply only if it is a single line)
In A.1's convention paragraph (`cd4a9e9` around l.60), add one sentence: in A.12 the lemma is applied at level $j$ with the constants $(\underline\kappa,\sigma_{0j}\kappa')$. If it needs more than one line, skip it and say so.

### SKIP
T2-02, T2-04, T2-05, T2-07, T2-08, T2-09 and T2-10.

## Build and record
- Compile `paper/main.tex` with latexmk or pdflatex and bibtex, the way `paper/compile.bat` does. It must have no undefined references and no new warnings.
- Write `theory/T33_Paper_Proof_Review/fix_T2.md`, containing:
  - each edit, with its old and new text and its line at `<W20>`;
  - the page count before and after;
  - the build result.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason. LaTeX only.
- **Files.** Edit only `paper/sections/theory.tex` and `paper/sections/appendix_theory.tex`. Write only `fix_T2.md`. Do not commit `paper/main.pdf` unless the Theory head says to.
- **Git.** Do not commit; the Theory head commits after verification. Never run git push.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.
