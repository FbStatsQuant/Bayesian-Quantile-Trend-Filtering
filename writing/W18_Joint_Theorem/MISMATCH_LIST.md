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
