# T32 R1 unification record (merge by the original CT Fable proposer)

PRE-REVIEW. Inputs: `proposal_fable.tex`, `proposal_astra.tex`, `divergence_sol.md` (Sol: COMPATIBLE), `MERGE_TASK.md`. Output: `merged.tex` and its PDF (15 pp). Nothing in the merge has been reviewed; "derived by both proposers" is a statement about the two blind proposals, not a check.

## 1. Conflicts and resolutions

| # | Conflict | Resolution in `merged.tex` |
|---|---|---|
| 1 | **Scope of κ.** Fable stated the theorem with level-specific $\kappa_j$; the task and Astra use one $\kappa$. | Theorem J is stated for the task's common $\kappa$, with $\ell_n=\kappa n^{r-1/2}$ at every level. Then $T_n$, $K_n$ and $s_n$ are the same at all levels, and the half-gap condition reads $(\max_j\sigma_{0j})s_n\le g_0/2$. The window constants $(\kappa_j',B_{1j},n_{1j})$ stay level-specific, as in both proposals. Level-specific $\kappa_j$ is Remark 12 only, tagged single-proposer (Fable), outside the headline. |
| 2 | **Common-constants illustration.** Fable's illustration set all $\sigma_{0j}$ equal and called that the task setting. | Replaced by "common window constants, distinct scales" (Section 6): $C=2\sum_jC_{I,j}+\frac{5J}{16}(\kappa')^{1/r}+\frac{64}{\underline f^2}\sum_j\sigma_{0j}^{-2}$. The text says that $M_{I,j}$, $C_{I,j}$, $n_{I,j}$, $\eta_{n,j}$, $n_{S,j}$ still depend on $j$ through $\sigma_{0j}$. No display equates the scales. |
| 3 | **Label of Lemma cond.** Fable: NEW. Astra: EXISTING. | One label everywhere: **EXISTING, adapted** (paper `pf:lem:cond`). What changed, in one sentence: $\Pi_j$ is replaced by the mixture $\Pi^G_j$, and the two facts the paper takes from `pf:eq:proper` and `eq:joint-fixed` now come from the truncated-product lemma, which is the NEW part. |
| 4 | **Onset dependence.** Both put the levels into $n_0$ through the spacing only; Fable flagged in a late remark that $n_{I,j}$ might depend on $\tau_j$. | Theorem J now lists exactly what $n_0$ depends on, in four items: (i) $k$, $J$, $(L,\underline f,\overline f,\overline V)$, $\kappa$, $(\sigma_{0j},\kappa_j',B_{1j})_j$; (ii) the window onsets $n_{1j}$; (iii) the smallest spacing, through $g_0$; (iv) the single-level onsets $n_{I,j}$ of Theorem 1 (support condition). The source statement of that theorem lists no $\tau$ for $n_I$ and does not exclude one, so item (iv) says: $n_0$ may depend on each $\tau_j$, and if so only through $n_{I,j}$. $M$, $C$, $n_{S,j}$ are free of the levels by statements that say "only". Whether $n_I$ is in fact free of $\tau$ is check-list item 7. |

Sol's file lists three conflict bullets; the merge task splits the first into κ and the illustration, which gives the four rows above.

## 2. What was taken from each proposal

- **From Fable:** the layout (setting, unit-scale problem with ringed constants, level-wise constants, constants table); the weight $w_j$ as a Lebesgue density, which matches the paper's `eq:joint_target`; the separate fixed-$y$ and data-free statements in the properness proposition; the unit-scale reduction as its own lemma; the explicit $s_n$; the erratum guard for `lem:den`.
- **From Astra:** the common-κ statement; the conditions for the oracle bound written as the list $n\ge2r+2$, $r^r\le\kappa'n^{r-1/2}\le(n/2)^r$, $n\ge(\kappa')^2$ (now eq. (12)); Step 1 written with the adjacent difference $g_0-\sigma_{0j}s_n-\sigma_{0,j+1}s_n$; the sentence that the union bound over levels needs no independence between the events; "atoms allowed, no prior moment" in the properness statement; the EXISTING label for the conditioning inequality.
- **Convention.** Astra writes the target against the coordinate measure $\nu_{\lambda/\sigma_j}$, Fable against Lebesgue measure. They differ by the constant $j_n^J$, which cancels. The merge uses Lebesgue measure and says so (end of Section 2).
- **Notation map.** Astra's $P_j,P^\otimes,K,B_*,p_j,M_j',C_j',(L',f_-,f_+,V')$ are the merge's $\Pi^G_j,\Pi^\otimes,C_1',B,c_{S,j},M_{I,j},C_{I,j},(L^\circ,\underline f^\circ,\overline f^\circ,\overline V^\circ)$.

## 3. Label and tag changes (relative to the two proposals)

| Item | Fable | Astra | Merged |
|---|---|---|---|
| Theorem J | NEW, with $\kappa_j$ | NEW, common κ | NEW, PROVED, PRE-REVIEW; common κ; derived by both proposers |
| Truncated product (Lemma 2) | NEW | NEW | NEW; derived by both proposers |
| Properness and measurability (Prop. 3) | NEW | NEW joint statement | NEW; derived by both proposers |
| Evidence bound (Lemma 1) | EXISTING, restated at scale $\sigma_{0j}$ | EXISTING (used inside the proof) | EXISTING, restated at scale $\sigma_{0j}$ |
| Sup-norm lemma (Lemma 9) | "restatement of EXISTING; new packaging" | EXISTING | EXISTING, restated |
| Lemma cond (Lemma 10) | NEW | EXISTING | EXISTING, adapted |
| Lemma gap (Lemma 11) | EXISTING, verbatim | EXISTING | EXISTING, verbatim |
| Level-specific $\kappa_j$ | part of the theorem | absent | Remark 12; NEW, single-proposer (Fable); not in the headline |
| `cor:tv` (a) TV identity, (b) ordered sup-norm bound | NEW corollary | (a) only, "NEW application" | Remark 13(i), **not claimed**; (b) noted as single-proposer (Fable). The proof of Theorem J does not use either part |
| Envelope $\eta_n\le e^{-\alpha_n/4}$ | in the sup-norm proof | absent | dropped; only $n^p\eta_n\to0$ is kept |
| "$q_j$ finite where $D\theta\ne0$" | in the product lemma | absent | dropped; replaced by "finite a.e. because $Z_j<\infty$" |
| $n\le r$ and $\lambda=0$; penalty tilt; scope remarks | remarks | absent | Remark 13(ii)–(iv), not claimed, single-proposer (Fable) |
| Solved onset $n_b$ | in the lemma | conditions unsolved | conditions (12) in the lemma; solved form in the status line, single-proposer (Fable) |

There is no single-proposer (Astra) claim: every claim in Astra's proposal is also in Fable's.

Source references to W16 were re-pointed to the committed version (`f2be79b`); its line numbers differ from the working copy the Fable proposal cited.

**Paper references.** All paper labels and line numbers are those of commit `4257cdc` (unchanged since `a180436`). During the merge, the working tree of `paper/sections/theory.tex` and `methodology.tex` carried uncommitted edits from another task (W17). In that working tree `thm:joint`, `eq:joint-fixed` and the Scope remark no longer appear; `appendix_theory.tex` (with `pf:lem:cond`, `pf:lem:gap`, `pf:lem:sup`, `pf:eq:proper`) was unchanged. The merge did not touch `paper/`. If W17 is committed as it stands, the references to `theory.tex` in `merged.tex` will need re-pointing.

## 4. Council check list (carried from Sol, plus the merge's additions)

1. **Level-specific $\kappa_j$** (Sol 1; single-proposer Fable). Remark 12. Check $T_{n,j}$, $s_{n,j}$, $\eta_{n,j}$ and the dependence of $M$, $C$, $n_0$.
2. **Ordered-posterior sup-norm bound `cor:tv`(b)** (Sol 2; single-proposer Fable). Remark 13(i), not claimed. Check only if it is to be restored.
3. **Density and properness remarks** (Sol; Fable). Pointwise finiteness dropped; $n\le r$ and $\lambda=0$ in Remark 13(ii), not claimed.
4. **Explicit envelope for $\eta_n$** (Sol; Fable). Dropped.
5. **Penalty posterior and model remarks** (Sol; Fable). Remark 13(iii)–(iv), not claimed. T31's large-λ heuristic stays unproved.
6. **Solved onset $n_b$** (Fable). Status line of Lemma 6; the lemmas use conditions (12).
7. **Is the onset of Theorem 1 (support condition) free of $\tau$?** The statement does not say; W16 l.704 lists thresholds with no stated $\tau$. If confirmed, item (iv) of the onset list in Theorem J shortens.
8. **Label of Lemma 10** (EXISTING, adapted). Confirm the attribution.
9. **The core, derived by both proposers:** Lemma 2, Proposition 3, the restatement in Lemma 9 (the passage from $x$ to $4C_1'd_n$, the constant $c_S$), the scale conversions in Step 0, Steps 1–3. Agreement of two blind derivations is not review.
10. **EXISTING inputs used as proved, re-derived by neither proposal:** T-11 `lem:den` (with `lem:jc`, `lem:bias`), T-11 `lem:local`, Theorem 1 (support condition). The `lem:den` erratum ($m\ge2$) is covered by $n\ge2r+2$.

## 5. Not proved

Nothing within the scope of the task. Theorem 2 (lower-tail condition), a learned scale, the faster rows and priors that are dependent across levels were not attempted.
