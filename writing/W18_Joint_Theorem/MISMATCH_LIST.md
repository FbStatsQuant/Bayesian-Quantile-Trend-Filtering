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
