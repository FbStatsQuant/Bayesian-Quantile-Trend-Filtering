# W18 mismatch list: places in the untouched sections that do not fit Theorem J (paper Theorem 2)

Scope: the numerical sections and their appendices (`simulations.tex`, `air_simulation.tex`, `data_application.tex`,
`scalability.tex`, `numerical.tex`, `appendix_simulations.tex`, `appendix_data_application_plots.tex`), plus the parts
of `appendix_pmala.tex` that W18 did not edit. **None of these was edited in W18** (flag, don't fix).
Line numbers are those of `writing/W18_Joint_Theorem/paper_draft/sections/`; these files are byte-identical to
`paper/sections/` at 1d35a4f.

The W17 list (`writing/W17_Paper_Update/MISMATCH_LIST.md`) still applies in full; it covers the old prior. The
rows below are only what is new because the paper now has Theorem J (paper Theorem 2).

**Result of the sweep: no sentence in the untouched sections contradicts Theorem J (paper Theorem 2), and none
cites it.** The rows are differences of setting between the joint runs and the theorem. A reader could take the
runs as an illustration of the theorem, and they are not.

## A. The joint runs are outside the setting of Theorem J (paper Theorem 2)

| File:line | What it says | Why it does not match |
|---|---|---|
| `simulations.tex:92` | "The joint sampler of Section 2.6 fits $\tau\in\{0.90,0.93,0.96,0.97,0.98,0.99\}$ together", at $n=500$. | Theorem J (paper Theorem 2) is asymptotic, and its $n_0$ depends on the smallest spacing of the levels, here $0.01$. With the margin constants of `appendix_assumptions.tex` (Table `tab:ass:margins`, $L=0.1$), the separation $\min\{L,\min_j(\tau_{j+1}-\tau_j)/\bar f\}$ of the true curves at these six levels is about $0.011$ (Gaussian, $\bar f=0.890$), $0.004$ (Beta, $\bar f=2.59$) and $0.037$ (mixed normal, $\bar f=0.271$). This arithmetic is mine, from the table's grid estimates; it is not in the paper. The theorem says nothing about $n=500$ at such spacings (Remark "Scope" in Section 3.4 says so in general terms). |
| `simulations.tex:92`–`98`; Tables `tab:vs_ext_upper_mse`, `tab:s_ext_upper_mse` (`simulations.tex:103`, `:137`) | MSE of the joint sampler at the six levels. | The joint fits sample $\sigma_j$ at every level. Theorem J (paper Theorem 2) holds the scales fixed at $\sigma_{0j}$. Section 3.5 states that neither theorem covers a random $\sigma$, so the text is consistent; the tables are not evidence for the theorem. |
| `appendix_pmala.tex:101` | Table `tab:pmala_settings`, row "Extreme, joint": $b_0$ (VS / S) $=10^{-2}/10^{-3}$. | The joint runs used the old untruncated Gamma prior, with a rate set per signal (W17 list, section B). Theorem J (paper Theorem 2) needs the support condition at every level. The old prior does not satisfy it. Within one run the prior was the same at all levels and independent across them, which matches the theorem's "same law $G_n$, independent penalties". |
| `appendix_simulations.tex:83`, `:90`, `:119` | Crossing counts; "Every retained draw of the joint sampler is ordered at every index". | Consistent with the theorem's posterior (restricted to $\mathcal C$). No conflict. Listed because it is the only numerical statement about $\mathcal C$. |

## B. No data application uses the joint posterior

| File:line | What it says | Note |
|---|---|---|
| `data_application.tex:39` | "The joint sampler of Section 2.6, which excludes crossings, was not run on these data." | The SPod fits are single-level fits. Theorem J (paper Theorem 2) is not illustrated by this application. |
| `data_application.tex:58` | "The five fits are independent, so non-crossing is not enforced." | Same for the growth data. |
| `numerical.tex:2` | "In every example ... $\lambda$ and $\sigma$ are sampled with the trend." | Consistent with Section 3.5 after W18 ("neither theorem covers the posterior with a random $\sigma$"). No conflict. |

## C. Numbering that moved (all by `\ref`, so nothing is wrong in the build)

| What | Before W18 | After W18 | Places that point at it |
|---|---|---|---|
| "The penalty and the scale in practice" (`sec:theory-remarks`) | Section 3.4 | Section 3.5 | `air_simulation.tex:9` (by `\ref`) |
| Truncated Gamma prior (`pf:prop:exprior`) | Proposition 1 | Proposition 2 | `theory.tex` (by `\ref`) |
| "The truncated Gamma prior" (`pf:sec:prior`) | Appendix A.11 | Appendix A.12 | `theory.tex` (by `\ref`) |

I searched the section files for hard-coded "Section 3.4", "Proposition 1", "Lemma n", "Theorem n" and "Appendix A.n":
there is none.

## D. For the WD head (not a conflict with the theorem)

| File:line | Note |
|---|---|
| `appendix_assumptions.tex:31`–`85` (draft numbering; the verification paragraph and the two tables, not edited) | The verification is level by level (33 combinations). Theorem J (paper Theorem 2) needs common constants over the levels fitted together. The new paragraph "Several quantile levels" (`appendix_assumptions.tex:28`) states that the minimum of $\underline f$ and the maximum of $\bar f$ over the levels are admissible, so nothing is missing; the tables do not print these common values or the separation. Adding them would be a new numerical statement, so I did not. |
| `abstract.tex:2`, `introduction.tex:23`, `discussion.tex:8` | The numerical sentences are unchanged (W17 list, section C). Only the theorem sentences were edited in W18. |

## E. Added by the consistency review (2026-12-06): settings of the numerical sections outside Theorems 1 and 2

Line numbers are those of `paper/sections/` (the numerical files are unchanged since 1d35a4f). None of these files
was edited. No row repeats sections A to D above or the W17 list; where a W17 row covers the same line, the point
here is a different one and says so.

| File:line | What it says | Why it does not match |
|---|---|---|
| `air_simulation.tex:7`, `:9`; Table `tab:air_n500` (`:19`) | "the estimand is the $\tau$-quantile of the peak-free series, $q_{\tau,i}=b_i+0.25\,\Phi^{-1}(\tau)$"; "the working likelihood treats $s_i+e_i$ as the error". | Theorems 1 and 2 are about the $\tau$-quantile of $y_i$ itself. Here $y_i=b_i+s_i+e_i$, so the theorems' target includes the peaks $s_i$, and the MSE of the table is measured against a different curve. The table is not an illustration of either theorem. |
| `air_simulation.tex:9`; `data_application.tex:14`; summary in `discussion.tex:8` ("with the prior shape $a_0=n$") | $\lambda\sim\mathrm{Gamma}(n,b_0)$: the shape grows with $n$. | The W17 list records that this is the old, untruncated family. A second point: Section 3.2 says the truncated Gamma prior satisfies the conditions "for all $a_0$, $b_0$, $\kappa>0$", and Proposition 2 treats $a_0$ as a constant (its $c_1$ and $n_1$ depend on $a_0$). A shape $a_0=n$ is not an instance of that statement, with or without the truncation, and the paper does not say whether ($\Lambda1$) holds for it. A reader can combine the two sentences wrongly. A fix on the theory side is proposed in `CONSISTENCY_REVIEW.md` (edit T2). |
| `data_application.tex:12` | "The aggregation attenuates the strong serial correlation of the 1-Hz noise, which the ALD working likelihood does not model." | Theorems 1 and 2 assume independent $y_1,\dots,y_n$. The SPod series is serially dependent after aggregation as well, so it is outside the setting of both theorems. The text does not claim otherwise. |
| `data_application.tex:50` | Growth data: $\theta\in\R^{G}$ on a grid of $G=220$ or $221$ ages, with about twenty children per grid point; "The ALD likelihood sums the check loss over all children at a grid point". | Theorems 1 and 2 have one observation per entry of the trend ($\theta\in\R^n$, $i=1,\dots,n$). A design with replicates at each point is not covered as stated. (The prior $\mathrm{Gamma}(1,\sqrt G)$ of `:52` is in the W17 list.) |
| `simulations.tex:19`; `air_simulation.tex:7`; `data_application.tex:14`, `:52` | Interior simulations (five levels), air-quality simulation and SPod data (three levels each), growth data (five levels): every level is fitted by a separate run of the individual sampler. | Only Theorem 1 is relevant to these fits, level by level, and only up to the prior (W17 list). Sections A and B above list the SPod and growth data; this row adds the interior and air-quality simulations, so that the list of fits to which Theorem J (paper Theorem 2) could apply is complete: the six-level joint runs of `simulations.tex:92` only. |

## F. Added by W19b (2026-12-06): the methodology now states the current treatment of $\lambda$

W19b edited `methodology.tex` and `appendix_pmala.tex` only (log: `writing/W19b_Lambda_Methodology/LOG.md`). Line
numbers are those of `paper/sections/` after W19b. No numerical file was edited. No row repeats sections A to E or
the W17 list; where an earlier row covers the same line, the point here is a different one and says so.

| File:line | What it says | Why it does not match |
|---|---|---|
| `methodology.tex:180`–`286` (Sections 2.6–2.7, Algorithm 2); `appendix_pmala.tex:78`–`83`, `:93`–`111`; runs: `simulations.tex:92`–`98`, Tables `tab:vs_ext_upper_mse`, `tab:s_ext_upper_mse`, the crossing tables of `appendix_simulations.tex` | The joint sampler with the support condition at every level: each $\lambda_j$ has the truncated Gamma prior, drawn exactly on $[\ell_n,\infty)$, and the constrained interweaving step keeps $\lambda_j\ge\ell_n$. | **Joint sampler code being floored (E30); joint runs to be redone with it.** The joint code that produced every joint number in the paper (`method/joint/`) has an untruncated $\mathrm{Gamma}(a_0,b_0)$ prior per level, no lower bound in either penalty move, a capped metric, no line draws, step sizes adapted over the whole run and $\lambda_j^{(0)}=m$. The paper describes the sampler that E30 is building (`engineering/E30_Joint/DESIGN_SPEC.md`). The row stays until that sampler is validated and the joint runs are redone. Section A above records that the old joint prior does not satisfy the support condition; the point here is that Section 2.6 and the joint runs are now two different samplers. |
| `appendix_pmala.tex:133`–`135` (Table `tab:pmala_settings`, the three extreme rows) | Version column: "old$^{d}$", with the caption note "Old prior and old kernel". Before W19b the rows said "Sec. 2". | Relabel only (HQ ruling 4); no number in the table changed. The extreme runs, individual and joint, used the untruncated prior $\mathrm{Gamma}(1,b_0)$ and the old kernel (metric coefficient capped at $10^8$, no line draws, step size adapted over the whole run, start at $\by$), now described in `appendix_pmala.tex:158`. The rows are to be replaced when the refits land. The W17 list (section B) flagged the old label; this row records that it is now corrected and that the runs are still the old ones. |
| `simulations.tex:19` | "For these interior levels the sampler of Section 2.4 is run with three updates, stated in Appendix C.7: the chain starts from a running-median fit of the data rather than from $\by$, $\lambda$ is held at its initial value during the warm-up, and the interweaving step keeps a spline component of the trend fixed, rather than only its polynomial component". | After W19b these three features are part of the algorithm of Section 2.4 itself, and Appendix C.7 lists other differences: the untruncated prior, $\lambda^{(0)}=m$, the capped metric, no line draws, and step-size adaptation over the whole run. The sentence now contrasts the interior runs with a start ("from $\by$") and an interweaving step ("only its polynomial component") that Section 2 no longer describes, and it omits the differences that remain. For the W20 polish. |
| All fits of Section 4 (`simulations.tex`, `air_simulation.tex`, `data_application.tex`); `appendix_pmala.tex:115`–`160` | Section 2 states one algorithm; Table `tab:pmala_settings` and Appendix C.7 state the versions that were run. | No reported fit uses the algorithm of Section 2 as it is now stated. The W17 list records the old prior. The new point is the kernel: the interior and air-quality fits have the capped metric, no line draws and whole-run adaptation; the extreme fits have, in addition, the start at $\by$ and the null-space interweaving step (or none); the growth fits and the timings have no recorded version. |
| `abstract.tex:2`, `introduction.tex:23`, `discussion.tex:6` ("the cost per sweep is linear in the sample size $n$" / "grows linearly with $n$"); `scalability.tex` (timings) | The cost of a sweep is linear in $n$. | True of the P-MALA move, the conjugate draws and the interweaving step. The sweep of Section 2.4 now also has the line draws: $n_{\mathrm{dir}}$ directions per sweep at $O(n\log n)$ each, with $n_{\mathrm{dir}}=\lceil1.1\,n\tilde\lambda^{-1/(k+1)}\rceil$ up to $n-k-2$, and one dense eigendecomposition of $D^\top D$ per $(n,k)$ to build the directions. Since $\tilde\lambda\ge\ell_n$, $n_{\mathrm{dir}}\le\lceil1.1\,\kappa^{-1/(k+1)}n^{1/(2k+2)}\rceil$, about $24\,n^{1/6}$ for $k=2$ and $\kappa=10^{-4}$, so the sweep cost can grow slightly faster than $n\log n$. The timed sweeps of `scalability.tex` have no line draws (the W17 row there covers only the untruncated draw). `methodology.tex:178` now says "the work of a P-MALA move is therefore linear in $n$"; the three summary sentences were not edited (W20, HQ). |
| `appendix_pmala.tex:165`–`169` (Appendix C.8, exactness checks) | Individual paragraph: checks of the trend move, the interweaving chain and the step of Appendix C.7. Joint paragraph: now headed "Joint sampler, earlier version". | The W17 list records that the checks were run with the untruncated draw of $\lambda$. The new points: (i) the paper reports no check of the truncated draw of $\lambda$, of the interweaving step with the lower bound, of the line draws or of the square-root metric, for either sampler; the harness has such tests, and their results are not in the paper. (ii) The joint paragraph was relabelled (HQ ruling), with no number changed, as checks of the earlier joint sampler; E30's gates are to replace it. |
