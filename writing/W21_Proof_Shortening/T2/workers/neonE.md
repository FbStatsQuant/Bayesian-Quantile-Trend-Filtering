# W21 / T2 — Worker neonE Report (Paper Proof of Theorem 2)

Draft file: `writing/W21_Proof_Shortening/T2/workers/neonE_paper_proof.tex` (drop-in replacement for `writing/W21_Proof_Shortening/T2/paper_proof.tex`). Neither `T2/paper_proof.tex` nor any file under `paper/` was edited.

## 1. Before and after

| Measure | Original W18 (`appendix_theory.tex` l.643–866) | Before (`T2/paper_proof.tex`) | After (`workers/neonE_paper_proof.tex`) | Change vs. before |
|---|---:|---:|---:|---:|
| Source lines | 224 | 131 | 129 | −2 |
| Non-comment lines | 204 | 121 | 119 | −2 |
| `wc -w` (all tokens incl. markup & comments) | — | 1,815 | 1,415 | −400 (−22.0%) |
| Proof text words (comments stripped) | 2,466 | 1,649 | 1,249 | −400 (−24.3%) |
| Lemmas / propositions | 6 | 3 | 3 | 0 |
| `pf:sec:joint` / `pf:sec:prior` start (`--clearpage`, `main.aux`) | 52 / 59 | 52 / 56 | 52 / 56 | same span |
| Subsection length on its own pages (`--clearpage`) | ~6.3 pages | ~4.0 pages (p. 55 full, 51 lines) | ~3.5 pages (p. 55 has 29 text lines + footer vs. 57–66 on pp. 52–54) | −0.5 pages |
| Total PDF pages (`--clearpage`) | 78 | 76 | 76 | 0 |

**Word-count method (proof text alone):** identical to `T2/PAPER_DIFF.md` §5 — strip full-line `%` comments and trailing text after unescaped `%`, then count whitespace-separated tokens (Python `re.sub(r'(?<!\\)%.*', '', line)` per line, then `.split()`). All 12 required labels (`pf:sec:joint`, `pf:eq:joint`, `pf:lem:tp` with parts (a)–(d), `pf:eq:tonelli`, `pf:eq:tp`, `pf:lem:gap`, `pf:lem:sup`, `pf:eq:sup`, `pf:eq:sup-l`, `pf:eq:MC`, `pf:eq:n0`, `pf:eq:Cc`) and all `%` provenance comments are preserved.

## 2. Changes (one line per change, mapped to the old step)

- **Intro (lines 4–11):** Tightened the notation pointer ("We use the notation of Appendix~\ref{pf:sec:notation} for $J\ge2$ quantile levels; $\Psi_j$ depends on $y$"), merged the `pf:sec:mix` / `pf:eq:uniform-proper` finiteness sentence with the identification of $\Pi_j(\cdot\mid y)$ as \eqref{eq:post-random} (dropping the unused term "single-level posterior"), and compressed the `pf:eq:joint` lead-in and marginal sentence; matches the old intro (keeping the uniformity-in-$\lambda$ justification from `PAPER_DIFF.md` §6 Doubt 1).
- **Lemma `pf:lem:tp`, statement (lines 16–34):** Tightened the preamble ("atoms allowed, no moment assumed", "Fix $y\in\R^n$ in (a)–(c)") and the wording of parts (a), (b) and (d) without altering any hypothesis, display (`pf:eq:tonelli`, `pf:eq:tp`), or conclusion; matches old Lemma `tp`, Proposition `proper` and Lemma `cond`.
- **Lemma `pf:lem:tp`, proof (lines 38–41):** Reduced "Tonelli's theorem" from five occurrences in this proof to two (once in (a), once in (d), while keeping every nonnegativity/measurability check); replaced `\{\theta_j:\ j<\theta_{ij}<j+1\ \text{for all }i\le n\}` by the equivalent open box `(j,j+1)^n` in (b); wrote the one-line monotonicity inequality in (c) in one chain; noted explicitly in (d) that $\mathcal C$ is closed; matches the old proofs of Lemma `tp`, Proposition `proper`(b) and Lemma `cond`.
- **Lemma `pf:lem:gap`, statement and proof (lines 46–54):** Minor prose tightening (removed redundant articles and combined the final two sentences of the proof); matches old Lemma `gap` step for step.
- **Lemma `pf:lem:sup`, statement (lines 60–69):** Replaced the 80-word hypothesis/symbol restatement ("Work in the setting of Appendix `pf:sec:main`… Here $C_I$ is…") with "Under the hypotheses of Theorem~\ref{thm:contraction} at $\sigma_0=1$, with the notation of Appendices~\ref{pf:sec:notation} and~\ref{pf:sec:main}" (all hypotheses are in Theorem~\ref{thm:contraction} and all symbols $C_I,\Omega_E,\Omega_G,n_D,n_L,C_1',B_2,C_D,\mathcal A_n,d_n,x$ are listed in `pf:sec:notation` ll.96–100 and `pf:sec:main`), and condensed the dependence sentence; matches old Lemma `sup`.
- **Lemma `pf:lem:sup`, proof (lines 73–79):** Dropped the three `\emph{...}` mini-headings and the re-definition of $\mathcal A_n$ (already in `pf:sec:main`), merged the derivation of \eqref{pf:eq:sup} into one paragraph, added the explicit union-bound conclusion for $\pr\{(\Omega_E\cap\Omega_G)^c\}\le c_{\sup}n^{-1/(2r)}$, and compacted "Limits and dependence" into two sentences citing the constant dependencies after \eqref{pf:eq:M1} and in Lemmas~\ref{pf:lem:den} and~\ref{pf:lem:local} without re-listing their tuples; matches old Lemma `sup` proof.
- **Proof of Theorem~\ref{thm:joint}, Step 1 ("The rescaled problems…", line 87):** Replaced the wordy explanation of why $\underline\kappa/\sigma_{0l}\le\kappa\le\kappa'$ preserves the prior conditions with the two set inclusions $(0,(\underline\kappa/\sigma_{0l})n^{r-1/2})\subset(0,\ell_n)$ and $[\ell_n,\kappa'n^{r-1/2}]\subset[(\underline\kappa/\sigma_{0l})n^{r-1/2},\kappa'n^{r-1/2}]$, and merged the two rescaling sentences into one; matches old Step 0 (`cor:raw`).
- **Proof of Theorem~\ref{thm:joint}, Step 2 ("The supremum norm at each level", lines 89–96):** Folded the setup sentence and the scaling equivalence `\|\theta-\thetas_l\|_\infty=\sigma_{0l}\|\theta/\sigma_{0l}-\thetas_l/\sigma_{0l}\|_\infty` cleanly into the sentence leading into \eqref{pf:eq:sup-l}; matches old Step 1.
- **Proof of Theorem~\ref{thm:joint}, Step 3 ("Theorem~\ref{thm:contraction} at each level", line 98):** Removed the overlapping dependence sentence (consolidated into Conclusion, where all dependencies are proved together); matches old Step 2.
- **Proof of Theorem~\ref{thm:joint}, Step 3 — *separate proposed cut* (line 98):** Cut the clause `"; its proof at this scale is the reduction to the rescaled problem of level $l$"` (15 words). Because Step 1 already shows $G_n$ satisfies the prior conditions with $(\underline\kappa/\sigma_{0l},\kappa',B_1,n_1)$, Theorem~\ref{thm:contraction} applies directly at scale $\sigma_{0l}$ without referring to its internal proof; the correspondence with the old step is already documented in `PAPER_DIFF.md` row 48. Easy to restore verbatim if the lead wants it kept.
- **Proof of Theorem~\ref{thm:joint}, Step 4 ("Constants", lines 100–108):** Shortened the prose around \eqref{pf:eq:MC} and \eqref{pf:eq:n0}, and moved the definition $\Omega_{\sup}=\bigcap_{l=1}^J\Omega_{\sup,l}$ out of \eqref{pf:eq:MC} to right after `Fix $n\ge n_0$ and a law of $y$...` (see §3 below); matches old Step 2/Constants.
- **Proof of Theorem~\ref{thm:joint}, Steps 5–7 ("The constraint", "Transfer", "Expectation", lines 110–128):** Tightened prose transitions, explicitly cited \eqref{pf:eq:n0} alongside \eqref{pf:eq:sup-l} for \eqref{pf:eq:Cc}, omitted the redundant set-inclusion sentence for $M\ge M_{(j)}$ (immediate from $A_j$'s definition), and clarified "Theorem~\ref{thm:contraction} at level $j$ (as applied above)"; matches old Steps 3–4.
- **Proof of Theorem~\ref{thm:joint}, Step 8 ("Conclusion", line 130):** Consolidated the constant-dependence argument here (noting explicitly that $\underline\kappa=\kappa\min_l\sigma_{0l}$) while tightening wording; matches old Conclusion.

## 3. Issues or unclear points found in `T2/paper_proof.tex`

1. **Line 41 (proof of Lemma `pf:lem:tp`(d)):** Applies \eqref{pf:eq:tp} to deduce Borel measurability of $y\mapsto\Pi_{\mathcal C}(B\mid y)$ from that of $\Pi^{\otimes}(\cdot\mid y)$ without stating that $B\cap\mathcal C$ and $\mathcal C$ are Borel because $\mathcal C$ is closed (part (a) mentions $\mathcal C$ is closed, so it was implicit). Fixed in our draft.
2. **Line 77 (proof of Lemma `pf:lem:sup`):** Writes $2/(2r+1)\ge1/(2r)$ although line 79 uses the strict inequality $1/(2r)<2/(2r+1)$, and bounds $\pr(\Omega_E^c)$ and $\pr(\Omega_G^c)$ separately without explicitly noting the final summation/union bound giving $\pr\{(\Omega_E\cap\Omega_G)^c\}\le c_{\sup}\,n^{-1/(2r)}$. Fixed in our draft.
3. **Lines 102 and 108 (proof of Theorem~\ref{thm:joint}, Constants):** Defines $\Omega_{\sup}=\bigcap_{l=1}^J\Omega_{\sup,l}$ inside \eqref{pf:eq:MC} alongside the class-level constants $M$ and $C$, before $n\ge n_0$ (which guarantees $n\ge n_{\sup,l}$ so $\Omega_{\sup,l}$ is defined) and a law of $y$ are fixed on line 108. Fixed in our draft by placing $\Omega_{\sup}=\bigcap_{l=1}^J\Omega_{\sup,l}$ immediately after fixing $n\ge n_0$ and the law of $y$ (note \eqref{pf:eq:MC} is cited only for $M$ and $C$).
4. **Line 114 (proof of Theorem~\ref{thm:joint}, The constraint):** Cites only \eqref{pf:eq:sup-l} before \eqref{pf:eq:Cc}, omitting the citation to \eqref{pf:eq:n0} for the final inequality $\sum_{l=1}^J\eta_{n,l}\le1/2$. Fixed in our draft.
5. **Line 125 (proof of Theorem~\ref{thm:joint}, Expectation):** Writes "Theorem~\ref{thm:contraction} at the level $\tau_j$ and the scale $\sigma_{0j}$" without noting that it is applied with $\underline\kappa/\sigma_{0j}$ in place of $\kappa$ (as set up in Step 3). Clarified in our draft.
6. **Line 130 (proof of Theorem~\ref{thm:joint}, Conclusion):** Cites \eqref{pf:eq:MC}, Theorem~\ref{thm:contraction} and Lemma~\ref{pf:lem:sup} for the dependence of $M$ and $C$ on $\kappa$ and $\sigma_{01},\dots,\sigma_{0J}$ without mentioning that $\underline\kappa=\kappa\min_l\sigma_{0l}$ is how $\sigma_{01},\dots,\sigma_{0J}$ enter the single-level constant $\underline\kappa/\sigma_{0l}$. Made explicit in our draft.

No mathematical errors or gaps were found in the underlying proof.

## 4. Cuts considered and rejected, and "not done: different route"

**Considered and rejected:**
- Dropping `(atoms allowed, no moment assumed)` from Lemma `pf:lem:tp` — kept to retain the explicit generality carried over from Proposition `proper`.
- Dropping the clause `Since \eqref{pf:eq:uniform-proper} holds for each y uniformly in \lambda>0` in the intro — kept because it resolves `PAPER_DIFF.md` §6 Doubt 1 (making `pf:sec:mix` apply for fixed $y$ and any probability distribution $G_n$ without data-independence).
- Omitting the self-contained proof of $\eta_n\to0$ in Lemma `pf:lem:sup` by citing T1's prose after \eqref{pf:eq:out} — rejected because `COORDINATION.md` C3/C5 does not pin that prose sentence in T1, and the self-contained check is only one sentence.
- Merging the named steps of the proof of Theorem~\ref{thm:joint} (e.g., `Transfer` and `Expectation`) or compressing display equations inline to push onto 3 pages — rejected by the rules against changing the step structure or making typography denser.

**Not done: different route:**
- Avoiding $\underline\kappa$ altogether by applying Theorem~\ref{thm:contraction} at each level with $\kappa$ (not $\underline\kappa/\sigma_{0l}$) and taking a level-dependent radius $s_{n,l}$ in Lemma~\ref{pf:lem:sup} with $\max_l(\sigma_{0l}s_{n,l})\le g_0/2$ in \eqref{pf:eq:n0}. That would change the constants $M_{(j)}, C_{(j)}$ displayed in Section 3.4 and alter the rescaled-problems step, so it is out of scope.

## 5. Build result

Built outside `paper/` in `~/lean-build/w21/T2/paper_neonE` using `splice_paper.py --clearpage` and `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex`:

- `splice_paper.py`: `replaced lines 643-867 (225 lines) by 130 lines`
- `latexmk` exit code: `0`
- `grep -c "undefined\|multiply defined" main.log`: `0`
- `grep "newlabel{pf:sec:joint}\|newlabel{pf:sec:prior}" main.aux`:
  - `\newlabel{pf:sec:joint}{{A.12}{52}{Proof of Theorem~\ref {thm:joint}}{subsection.A.12}{}}`
  - `\newlabel{pf:sec:prior}{{A.13}{56}{The truncated Gamma prior}{subsection.A.13}{}}`
- `pdfinfo main.pdf | grep Pages`: `Pages:           76`
- `grep "Overfull" main.log`: none (`0` overfull hboxes)
- `wc -w neonE_paper_proof.tex`: `1415`
