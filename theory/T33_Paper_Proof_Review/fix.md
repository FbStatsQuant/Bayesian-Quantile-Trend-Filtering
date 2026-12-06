# T33 fix record

- **Task:** `FIX_TASK.md` with its AMENDMENT (commit `2ba3d1b`; Felipe via HQ, D16).
- **Base:** W20 commit `3938db3`. Every line number below is a line at `3938db3`. No edit adds or removes a line, so the numbers are also the current ones.
- **Files edited:** `paper/sections/theory.tex` and `paper/sections/appendix_theory.tex` only. Nothing is committed.
- **Fixer:** Fable 5.2 on Claude Personal. No interpreter was run.

## Summary

| Fix | Status | Where |
|---|---|---|
| FIX-1 (T2-01) | applied | `theory.tex` l.77; `appendix_theory.tex` l.826 (and the source comment at l.805) |
| FIX-2 (T2-03), as amended | applied | `theory.tex` l.145; `appendix_theory.tex` l.828 and l.101 |
| FIX-3 (T1-01) | **not applied**: dropped by the amendment | none |
| FIX-4 (T1-02) | applied | `theory.tex` l.64 |
| FIX-5 (T1-05) | applied | `appendix_theory.tex` l.319 |
| FIX-6 | applied | `theory.tex` l.89 |
| T2-06 (optional) | applied, one sentence | `appendix_theory.tex` l.60 |

Three points need the Theory head's eye. They are marked **CHECK** below: the whole $g_0$ sentence of the Scope remark is dropped (FIX-2), the A.1 notation list is edited at l.101 (FIX-2), and "half the separation" is left as it is at `theory.tex` l.139 and l.142.

## FIX-1: the onset of Theorem 1 is free of τ

### Theorem 1 statement, `theory.tex` l.77
- **Old:** `…, $\kappa'$, and $B_1$, and not on $\tau$; $n_0$ may also depend on $n_1$.`
- **New:** `…, $\kappa'$, and $B_1$; $n_0$ depends only on these constants and on $n_1$. None of $M$, $C$ and $n_0$ depends on $\tau$.`
- The list of constants is unchanged. The new text is the text of `FIX_TASK.md`, verbatim.

### A.12, paragraph "Theorem 1 at each level", `appendix_theory.tex` l.826
- **Old:** `Let $M^{(l)}$, $C^{(l)}$ and $n_0^{(l)}$ be the constants of that theorem for this problem, with $n_0^{(l)}$ chosen as at the end of Appendix~\ref{pf:sec:main}. The constants $M^{(l)}$ and $C^{(l)}$ depend only on $(…)$, and $n_0^{(l)}$ depends only on these and on $n_1$; none of the three depends on $\tau_l$. For $n_0^{(l)}$ this is read from the proof of Theorem~\ref{thm:contraction}. Every threshold listed at the end of Appendix~\ref{pf:sec:main} … The level enters that proof in four ways, … which concern properness only.`
- **New:** `Let $M^{(l)}$, $C^{(l)}$ and $n_0^{(l)}$ be the constants of that theorem for this problem. The constants $M^{(l)}$ and $C^{(l)}$ depend only on $(…)$, and $n_0^{(l)}$ depends only on these and on $n_1$; by Theorem~\ref{thm:contraction}, none of the three depends on $\tau_l$.`
- The clauses on what the three constants depend on are kept.
- The clause "with $n_0^{(l)}$ chosen as at the end of Appendix~\ref{pf:sec:main}" is removed. It was there so that the freedom from $\tau_l$ could be read from the proof. The statement of Theorem 1 now gives it, so the clause is no longer needed.
- The four-way paragraph is removed. Its content is still in the proof of Theorem 1 (A.11, l.628: "No constant depends on $\tau$").

### Source comment, `appendix_theory.tex` l.805 (no effect on the PDF)
- **Old:** `% The sentence on n_0^{(l)} being free of tau_l condenses T32's justification paragraph (FINAL.tex l.391-404).`
- **New:** `% T33 FIX-1: that n_0^{(l)} is free of tau_l is cited from the statement of Theorem 1; T32's justification paragraph is FINAL.tex l.391-404.`
- The old comment described the sentence that FIX-1 removes.

## FIX-2, as amended: the Scope remark of Theorem 2

### Scope remark, `theory.tex` l.145
- **Old:**
  > Theorem 2 concerns the joint posterior restricted to $\mathcal C$, with independent penalties; a single penalty shared by several levels is not covered, because the posterior is then not, in general, a product of single-level posteriors conditioned on $\mathcal C$. The theorem is asymptotic. Its proof requires each single-level posterior to concentrate, in the supremum norm, within half the separation $\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\fu\}$ of the true curves, and the supremum-norm bound that the proof provides decreases slowly: for the default $k=2$ it is of order $n^{-13/70}$, up to a logarithmic factor. The sample size $n_0$ can therefore be very large, the more so for a small $\kappa$ or closely spaced levels, and the theorem does not describe the posterior at smaller sample sizes. The levels are fixed, so a grid of levels that becomes finer as $n$ grows is not covered.
- **New:**
  > Theorem 2 concerns the joint posterior restricted to $\mathcal C$, with independent penalties; a single penalty shared by several levels is not covered, because the posterior is then not, in general, a product of single-level posteriors conditioned on $\mathcal C$. The levels are fixed, so a grid of levels that becomes finer as $n$ grows is not covered.
- **Removed, as the amendment orders:** "The theorem is asymptotic." and "The sample size $n_0$ can therefore be very large, … at smaller sample sizes."
- **Kept:** the shared-penalty limitation and the fixed-levels sentence, both unchanged.
- **CHECK: the $g_0$ sentence is dropped too** ("Its proof requires … up to a logarithmic factor."). This is my reading of "if the $g_0$ mention no longer serves a purpose, drop it":
  - The sentence was the premise of the "$n_0$ can therefore be very large" sentence. Without that conclusion, "decreases slowly: … $n^{-13/70}$" is the same caveat in a weaker form, and D16 removes such caveats.
  - Its first half repeats `theory.tex` l.139 and l.142.
  - The rate $n^{-13/70}$ is now stated nowhere in the paper.
- **If the head wants the sentence back**, this version has the corrected $g_0$ wording. Insert it before "The levels are fixed":
  `Its proof requires each single-level posterior to concentrate, in the supremum norm, within half of $\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\fu\}$, a lower bound on the separation of the true curves.`

### A.12, paragraph "Constants", `appendix_theory.tex` l.828
- **Old:** `Let $g_0$ be the separation of Lemma~\ref{pf:lem:gap}, and put`
- **New:** `Let $g_0$ be the lower bound on the separation given by Lemma~\ref{pf:lem:gap}, and put`

### A.1 notation list, `appendix_theory.tex` l.101 (**CHECK**: not in the original FIX-2)
- **Old:** `the separation $g_0$ (Lemma~\ref{pf:lem:gap});`
- **New:** `$g_0$, a lower bound on the separation (Lemma~\ref{pf:lem:gap});`
- Reason: the amendment says that wherever $g_0$ is still mentioned, it is described as a lower bound on the separation. This is the only other place in the paper that describes $g_0$ in words. To undo it, restore the old text.
- The first wording I tried, `the lower bound $g_0$ on the separation`, gave an overfull box of 0.94pt. The wording above gives none.

### Left unchanged (**CHECK**)
- `theory.tex` l.139 ("within half the separation of the true curves") and l.142 ("below half the separation"). T2-03 proposed "half the lower bound on the separation" for both. `FIX_TASK.md` does not list them, and neither line names $g_0$ or its formula, so I did not edit them.
- The title of Lemma `pf:lem:gap`, "Separation of the true curves".

## FIX-3: not applied
The amendment drops it. No paragraph was added after Theorem 1, and none was there to remove.

## FIX-4: what the prior conditions involve, `theory.tex` l.64
- **Old:** `The conditions involve $n$ and $k$ only; they do not involve $\Vb$ or the constants of Assumptions~\ref{ass:A} and~\ref{ass:B}.`
- **New:** `The conditions involve $n$, $k$, and the constants $\kappa$, $\kappa'$, $B_1$, and $n_1$; they do not involve $\Vb$ or the constants of Assumptions~\ref{ass:A} and~\ref{ass:B}.`

## FIX-5: quantify $C_2$, `appendix_theory.tex` l.319 (Lemma `pf:lem:jc`)
- **Old:** `Let $W'\subset(0,\infty)$ be a Borel set, $x>0$, and $\mathcal G\subset\R^n$ a deterministic Borel set …`
- **New:** `Let $W'\subset(0,\infty)$ be a Borel set, $x>0$, $C_2>0$, and $\mathcal G\subset\R^n$ a deterministic Borel set …`

## FIX-6: the linear lower bound, `theory.tex` l.89
- **Old:** `the exponent of the lower bound for linear estimators over this class \citetext{…}`
- **New:** `the exponent of the lower bound for linear estimators over this class in Gaussian mean regression \citetext{…}`
- The citations are unchanged.

## T2-06 (optional): applied, `appendix_theory.tex` l.60 (A.1)
- **Added**, after "… are the prior and the constants of the rescaled problem of Appendix~\ref{pf:sec:reduction}.":
  `In Appendix~\ref{pf:sec:joint}, Lemma~\ref{pf:lem:sup} is applied at level $l$ with $(\underline\kappa,\sigma_{0l}\kappa')$ in place of $(\kappa,\kappa')$.`
- It is one sentence, about one printed line. It uses the level index $l$, as A.12 does, where `FIX_TASK.md` wrote $j$.

## Skipped, as ordered
- From R-T2: T2-02, 04, 05, 07, 08, 09 and 10.
- From R-T1: T1-03, 04, 06, 07 and 08.
- $A_0$ is unchanged.

## Build
- **Command:** the four passes of `paper/compile.bat`, run by hand from `paper/`: `pdflatex -interaction=nonstopmode main.tex`, `bibtex main`, then `pdflatex` twice. All four exit with code 0.
- **Baseline:** the same four passes were run on the working tree before any edit.

| | Before | After |
|---|---|---|
| Pages | 77 | 77 |
| Errors (lines starting with `!`) | 0 | 0 |
| Undefined references or citations | 0 | 0 |
| Lines with "Warning" in `main.log` | 0 | 0 |
| Overfull or underfull boxes | 0 | 0 |
| BibTeX warnings | 0 | 0 |

- **Result:** clean. There are no undefined references and no new warnings.
- `paper/main.pdf` is the rebuilt file and is left in place.
- While I worked, commit `b37f17b` (W20 follow-up) committed `methodology.tex` and `appendix_pmala.tex`. I did not touch either file.
- `appendix_pmala.tex` was saved by its owner 8 seconds after my baseline build ended, so the two builds may differ in that file. The "After" build uses the files as committed at `b37f17b`. The PDF committed at `b37f17b` also has 77 pages, so the page count before is 77 on either reading.
