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
| `methodology.tex:180`–`286` (Sections 2.6–2.7, Algorithm 2); `appendix_pmala.tex:78`–`83`, `:93`–`111`; runs: `simulations.tex:92`–`98`, Tables `tab:vs_ext_upper_mse`, `tab:s_ext_upper_mse`, the crossing tables of `appendix_simulations.tex` | The joint sampler with the support condition at every level: each $\lambda_j$ has the truncated Gamma prior, drawn exactly on $[\ell_n,\infty)$, and the constrained interweaving step keeps $\lambda_j\ge\ell_n$. | **Updated by W21 (2026-12-06): the joint sampler code is now floored (E30 built and tested); its validation is pending, and the joint runs are still to be redone with it.** The joint code that produced every joint number in the paper (`method/joint/`) has an untruncated $\mathrm{Gamma}(a_0,b_0)$ prior per level, no lower bound in either penalty move, a capped metric, no line draws, step sizes adapted over the whole run and $\lambda_j^{(0)}=m$. The paper describes the E30 sampler (`engineering/E30_Joint/sampler/Joint_Sampler_Floored.R`, `prox_box_sqrt.cpp`; description in `engineering/E30_Joint/JOINT_LAMBDA_SPEC.md`), which has the support condition at every level; W21 checked Sections 2.6–2.7, Algorithm 2 and the joint parts of Appendix C against that code (section J below). The E30 tests run so far passed (`engineering/E30_Joint/LOG.md`); the three-level reference test and the validation runs are not done, and there is no `JOINT_RESULT.md` yet. The row stays until that sampler is validated and the joint runs are redone. (Before W21 this row read "Joint sampler code being floored (E30); joint runs to be redone with it".) Section A above records that the old joint prior does not satisfy the support condition; the point here is that Section 2.6 and the joint runs are now two different samplers. |
| `appendix_pmala.tex:133`–`135` (Table `tab:pmala_settings`, the three extreme rows) | Version column: "old$^{d}$", with the caption note "Old prior and old kernel". Before W19b the rows said "Sec. 2". | Relabel only (HQ ruling 4); no number in the table changed. The extreme runs, individual and joint, used the untruncated prior $\mathrm{Gamma}(1,b_0)$ and the old kernel (metric coefficient capped at $10^8$, no line draws, step size adapted over the whole run, start at $\by$), now described in `appendix_pmala.tex:158`. The rows are to be replaced when the refits land. The W17 list (section B) flagged the old label; this row records that it is now corrected and that the runs are still the old ones. |
| `simulations.tex:19` | "For these interior levels the sampler of Section 2.4 is run with three updates, stated in Appendix C.7: the chain starts from a running-median fit of the data rather than from $\by$, $\lambda$ is held at its initial value during the warm-up, and the interweaving step keeps a spline component of the trend fixed, rather than only its polynomial component". | After W19b these three features are part of the algorithm of Section 2.4 itself, and Appendix C.7 lists other differences: the untruncated prior, $\lambda^{(0)}=m$, the capped metric, no line draws, and step-size adaptation over the whole run. The sentence now contrasts the interior runs with a start ("from $\by$") and an interweaving step ("only its polynomial component") that Section 2 no longer describes, and it omits the differences that remain. For the W20 polish. |
| All fits of Section 4 (`simulations.tex`, `air_simulation.tex`, `data_application.tex`); `appendix_pmala.tex:115`–`160` | Section 2 states one algorithm; Table `tab:pmala_settings` and Appendix C.7 state the versions that were run. | No reported fit uses the algorithm of Section 2 as it is now stated. The W17 list records the old prior. The new point is the kernel: the interior and air-quality fits have the capped metric, no line draws and whole-run adaptation; the extreme fits have, in addition, the start at $\by$ and the null-space interweaving step (or none); the growth fits and the timings have no recorded version. |
| `abstract.tex:2`, `introduction.tex:23`, `discussion.tex:6` ("the cost per sweep is linear in the sample size $n$" / "grows linearly with $n$"); `scalability.tex` (timings) | The cost of a sweep is linear in $n$. | True of the P-MALA move, the conjugate draws and the interweaving step. The sweep of Section 2.4 now also has the line draws: $n_{\mathrm{dir}}$ directions per sweep at $O(n\log n)$ each, with $n_{\mathrm{dir}}=\lceil1.1\,n\tilde\lambda^{-1/(k+1)}\rceil$ up to $n-k-2$, and one dense eigendecomposition of $D^\top D$ per $(n,k)$ to build the directions. Since $\tilde\lambda\ge\ell_n$, $n_{\mathrm{dir}}\le\lceil1.1\,\kappa^{-1/(k+1)}n^{1/(2k+2)}\rceil$, about $24\,n^{1/6}$ for $k=2$ and $\kappa=10^{-4}$, so the sweep cost can grow slightly faster than $n\log n$. The timed sweeps of `scalability.tex` have no line draws (the W17 row there covers only the untruncated draw). `methodology.tex:178` now says "the work of a P-MALA move is therefore linear in $n$"; the three summary sentences were not edited (W20, HQ). |
| `appendix_pmala.tex:165`–`169` (Appendix C.8, exactness checks) | Individual paragraph: checks of the trend move, the interweaving chain and the step of Appendix C.7. Joint paragraph: now headed "Joint sampler, earlier version". | The W17 list records that the checks were run with the untruncated draw of $\lambda$. The new points: (i) the paper reports no check of the truncated draw of $\lambda$, of the interweaving step with the lower bound, of the line draws or of the square-root metric, for either sampler; the harness has such tests, and their results are not in the paper. (ii) The joint paragraph was relabelled (HQ ruling), with no number changed, as checks of the earlier joint sampler; E30's gates are to replace it. |

## G. Added by W20 (2026-12-06): status after the polish

W20 edited every section file (log: `writing/W20_Polish/POLISH_LOG.md`). **No number, table value or result claim
changed.** The numerical sections now say what was run; the runs themselves are still the earlier ones, so every row
of sections A to F that concerns a setting stays open until the refits land. Line numbers below are those of
`paper/sections/` after W20. Line numbers quoted in sections A to F are those of the earlier states named there.
Equation numbers moved (five unreferenced equations lost their numbers): `POLISH_LOG.md`, Section 7, has the map.

### G1. Rows whose wording problem is now fixed (the setting mismatch remains)

| Earlier row | File:line after W20 | What the text says now |
|---|---|---|
| D row 2; F row 5 (`abstract.tex:2`) | `abstract.tex:2` | The cost claim is for the P-MALA step only. "The numerical results were obtained with an earlier version of the sampler, in which the prior on the penalty is not truncated." The bound $\bar V$ is named with the two distributional conditions. |
| D row 2; F row 5 (`introduction.tex:23`) | `introduction.tex:24`, `:26` | The cost of a P-MALA move is linear in $n$; the line draws cost $O(n\log n)$ per direction and each fit has one dense eigendecomposition. A new short paragraph says that the numerical results come from earlier versions of the samplers with the untruncated Gamma prior (Appendix C.7). |
| D row 2; F row 5 (`discussion.tex:6`, `:8`) | `discussion.tex:6`, `:8` | Same cost statement. "The numerical results illustrate the two samplers" is replaced by "were obtained with earlier versions of the two samplers ... they will be updated with the samplers of Section 2". The timing sentence says that the timed sweep has no line draws. |
| B row 3 (`numerical.tex:2`) | `numerical.tex:3` | Mandatory note (HQ ruling 3): the results were produced with the earlier prior and with earlier versions of the two samplers, and will be updated. |
| F row 3 (`simulations.tex:19`) | `simulations.tex:19` | Rewritten. The interior fits use the untruncated priors and an earlier version of the individual sampler; the sentence lists what that version shares with Section 2.4 (pilot-fit start, warm-up, spline interweaving step) and where it differs (no lower bound, $\lambda^{(0)}=m$, capped metric, no line draws, step size adapted over the whole run). |
| A rows 1 and 2 (`simulations.tex:92`) | `simulations.tex:92` | "An earlier version of the joint sampler ... in which the Gamma prior of each penalty is not truncated". A new sentence states that these runs do not illustrate Theorem 2 (asymptotic; $n_0$ depends on the spacing, $0.01$ at $n=500$; the support condition and fixed scales do not hold). The two tables moved up to follow this paragraph; their content is unchanged. |
| E row 2 (`air_simulation.tex:9`) | `air_simulation.tex:9` | The prior is called untruncated, and the conditional is described as that of these runs: \eqref{eq:lambdaupdate} "with the rate $b_0$ in place of $b_0n^{-(k+1)}$ and without the restriction". The point about $a_0=n$ and Proposition 2 is unchanged and stays open. |
| B rows 1 and 2; E rows 3 and 4 (`data_application.tex`) | `data_application.tex:5` | "We apply earlier versions of the individual sampler". Nothing else changed in this file. |
| F row 5 (`scalability.tex`) | `scalability.tex:6`, `:46`, `:48` | The text says what was timed: an earlier version whose sweep has no line draws, with an $O(n)$ sweep. A third qualification says that the sweep of Section 2.4 adds the line draws and one eigendecomposition per fit, and that its time per sweep is not reported. **No timing changed.** |
| F row 6 (Appendix C.8) | `appendix_pmala.tex:171`–`175` | The first paragraph is headed "Individual sampler, earlier versions". A new paragraph, "Individual sampler, current version", reports the tests that passed (from `engineering/PAPER_FACTS_W20.md`, Section 4) and states the gap: no single test combines the lower bound of the prior with the spline-space interweaving step and the rule for $n_{\mathrm{dir}}$. No check of the joint sampler of Section 2.6 is reported. |

### G2. New rows

| File:line | What it says | Why it does not match, or what stays open |
|---|---|---|
| `appendix_pmala.tex:123`–`124` (Appendix C.6) | The current sampler is run with four chains of 30,000 sweeps (10,000 burn-in including the warm-up, 20,000 retained), a rerun with 60,000/20,000 after a failed convergence check, and no thinning of estimates (`PAPER_FACTS_W20.md`, Section 3). | None of the fits of Section 4 was run with these settings; the paragraph says so. The row closes when the refits land. |
| `methodology.tex:178` (Section 2.5), `appendix_pmala.tex:108` (Appendix C.5) | A sweep costs $O(In+n_{\mathrm{dir}}\,n\log n+Sn)$ operations, plus one dense eigendecomposition of $D^\top D$ per fit, $O(n^3)$ time and $O(n^2)$ memory (`PAPER_FACTS_W20.md`, Section 1). | No timing of the current sweep is in the paper. The timings that `PAPER_FACTS_W20.md` gives (about 9, 43 and 90 ms per sweep at $n=500$, 2,000 and 4,000) were **not** used: its source, `engineering/E_T21_Harness/SELECTION_SPEC.md` l.202–205, says that $n=4000$ is extrapolated and that the paper's prior takes about 950 s, not 1,300 s, per chain at $n=2000$. **Update:** Engineering has since corrected PAPER_FACTS to the logged runtimes of the selection runs (8.5, 34 and 86 ms per sweep; $n=4000$ measured; acb3a6f). HQ ruled that measured times stay out of the paper and the cost order is enough. Closed. |
| `theory.tex:151` (Section 3.5) | "The posteriors that the samplers of Section 2 target ... have a prior on the penalty that Theorems 1 and 2 cover" (HQ ruling on W19b item 5). | A statement about the targets, true by construction. It says nothing about the joint code; F row 1 stays until E30 is validated. |
| `appendix_pmala.tex:98` (Appendix C.5) | The warm-up is stated without a rationale; the hold of $\lambda$ has Engineering's reason. | The earlier rationale for the warm-up ("From a start that is rough in $D\theta$ ...") was removed under HQ's ruling, because `PAPER_FACTS_W20.md` cites no support for it. Its text is kept in `POLISH_LOG.md`, Section 5. |

### G3. Rows that are unchanged and still open

A (all rows: the joint runs are outside Theorem 2; the text now says so), B, C (numbering by `\ref`; still correct),
D row 1, E (all rows), F rows 1, 2, 4 and the first point of 6. The W17 list still applies in full.

## H. Figures (HQ ruling on W20 item 6, 2026-12-06)

| Where | What | Status |
|---|---|---|
| Figure 3 (`fig:spod_pmala`) | Redrawn at print size by Engineering (acb3a6f) from the saved E-18 curves. Data and layers are unchanged. | Closed. |
| Figure 5 (SPod ADMM) and Figure 6 (growth appendix) | Axis text is too small to read in print. The repo has no generator and no saved curves for either (`applications/README.md`:14). | Open: redraw with the reruns. |

## I. Cold read (2026-12-06)
- **Update to G1 (`simulations.tex:92`).** Under Felipe's no-asymptotic-caveats rule, the cold read removed the clauses "the theorem is asymptotic; $n_0$ depends on the spacing, $0.01$ at $n=500$". The sentence now reads: "These runs do not illustrate Theorem 2, which requires the support condition and fixed scales; neither holds in these runs." A rows 1–2 stand: the runs are still outside the theorem's setting.
- **Table 9, "Timings" row.** The Version cell is "---" (not recorded), while Section 4.2 now describes the timed version as the earlier one (ED, acb3a6f). This is for Engineering, at the reruns.

## J. Added by W21 (2026-12-06): the joint-sampler text follows the built code

W21 edited `methodology.tex` (Sections 2.6–2.7, Algorithm 2) and `appendix_pmala.tex` (C.3–C.6) only (log:
`writing/W21_Joint_Code_Match/LOG.md`). No numerical file and no number of a reported result was edited. Line numbers are
those of `paper/sections/` after W21. F row 1 was updated in place.

| File:line | What it says | Why it does not match, or what stays open |
|---|---|---|
| `methodology.tex:180`–`290`; `appendix_pmala.tex:37`–`57`, `:79`–`86`, `:88`–`132`, `:137`–`139` | The joint sampler as E30 built it: uncapped square-root metric in the box, boxed line draws with a number of directions per level, exact truncated draw of $\lambda_j$, boxed interweaving step with $\lambda_j\ge\ell_n$ on the spline cycle, $\delta_j$ fixed after the burn-in, latent draws without the clipping, pilot-fit start. | **Description matches the code; no reported run uses it.** Every joint number in Section 4.1.2 and Appendix D.2 is from the old joint code (F row 1; A rows). Validation of the E30 sampler is pending. |
| `appendix_pmala.tex:190`, `:194` (Appendix C.8) | "Individual sampler, current version": the joint tests at $J=1$ "are to cover this combination". "Joint sampler, earlier version": checks of the old joint code. | **No exactness test of the joint sampler of Section 2.6 is reported.** By the W21 order none was added; they come with `JOINT_RESULT.md`. E30's gate results exist (`engineering/E30_Joint/tests/results/`) and are not in the paper. F row 6 (ii) stands. |
| `appendix_pmala.tex:138`–`139` (Appendix C.6) | "A fit that fails a convergence check is rerun once with 60,000 sweeps and a burn-in of 20,000", followed by the joint run settings (four chains, 30,000/10,000). | The rerun rule is the individual sampler's (`PAPER_FACTS_W20.md`, Section 3). `JOINT_LAMBDA_SPEC.md` Section 5 gives no rerun rule for a joint production fit (the validation plan has one for the validation runs only). The joint sentence therefore states the chains and sweeps and no rerun rule. To settle when the joint refits are specified. |
| `methodology.tex:231`; `appendix_pmala.tex:130`, `:132` | "For $J=1$ the joint sampler reduces to the individual sampler, except for one numerical safeguard on the latent draws"; the joint sampler does not clip $z_{ij}$ and stops on an overflow. | The two samplers of Section 2 now differ in safeguard (i): the individual code clips each $z_i$ to $[10^{-8},10^4]$ and the joint code does not (ED ruling of 12-06, `engineering/E30_Joint/DESIGN_SPEC.md` Section 3.6). The paper states both. Whether the individual sampler should drop the clipping too is for HQ and Engineering. |

## K. ED sampler check E32, finding C1 (2026-12-07), checked by WD: no paper change
- **z draw.**
  - The current samplers (H, J, E30) use the numerically stable inverse Gaussian form with the $10^{-100}$ floor, and safeguard (i) in `appendix_pmala.tex` (~l.130) states this ("a form that avoids cancellation").
  - The published extreme and joint runs used the textbook root. Appendix C.7, "Extreme-quantile fits" (~l.179), already attributes "the standard form" and the $10^{-10}$ floor to that older version, and the earlier-version note opens the numerical part.
  - No sentence attributes the stable form to the published joint runs. The textbook root's inexactness for $|y-\theta|\lesssim10^{-8}$ (about 0.01 clamp events per run) is immaterial.
- **Growth figure.** `data_application.tex:58` says "The five fits are independent, so non-crossing is not enforced". No sentence in the abstract, introduction, discussion or the plots appendix implies a joint or non-crossing growth fit. The joint growth copy (`applications/Growth/results_joint_k2/`) is not used in the paper.
- **Line-draw directions (E32 H-2, `REVIEW_H.md`). Fixed in the paper.** C.5 (`appendix_pmala.tex` ~l.112) said "the eigenvectors of $D^\top D$ with the smallest positive eigenvalues". For $n\gtrsim1000$ the dense eigensolver cannot resolve them, so the code (`line_basis`, H:487–492) uses fixed, state-independent smooth directions computed numerically, not the exact eigenvectors. The sentence now says so, and adds that the directions are fixed before sampling, so the draws remain exact. No asymptotic caveat was added.
- **Cholesky ridge, safeguard (iii) (E32 kernels review R3, `REVIEW_KERNELS.md`). Individual side fixed in the paper.** The text described the ridge as a retry on failure. In the individual sampler's solver, `band_chol_ridge` (K:83–92) always adds $10^{-12}\max_i A_{ii}$ before factorizing, and the square-root paths use no ridge. (iii) now says this for the individual sampler. The ridge changes only the accuracy of the deterministic proposal mean, not exactness. **Joint side open:** E30 is being changed to factor plain first, with the ridge only on failure. WD words it after ED's final-sha note.
- **Cholesky ridge, joint side (E30 final sha ab33d2c3, ED note). Fixed in the paper.** Safeguard (iii) now states the joint behaviour:
  - the square-root factors use no ridge;
  - the Newton systems of the interior-point stage of $T_B$ are factorized plainly first, with the ridge ($10^{-12}\max A_{ii}$, ×100, up to 6 tries) only on failure;
  - the joint warm-up step adds the ridge always, as in the individual sampler.

  The ridge row above is closed.
- **Correction (ED):** at most 6 ridge tries means $\epsilon$ is multiplied by 100 up to **five** times, as in the individual sampler (`prox_box_sqrt.cpp`:43 at ab33d2c3). The paper is fixed.
- **Sampler fact check (12-07, `writing/W20_Polish/SAMPLER_FACT_CHECK.md`). Fixed in the paper:** C.7, "Extreme-quantile fits" (`appendix_pmala.tex` ~l.185). The earlier joint sampler clips each $z_{ij}$ to $[10^{-8},10^4]$ (frozen copy `Extreme_Joint_Sampler/.../Joint_Sampler_PMALA_Augmented.R`:204–208; E32 REVIEW_J N2). C.5 (i) says the current joint sampler does not clip, and C.7 did not list the clipping as a difference. The sentence now says that the earlier joint sampler restricts each draw $z_{ij}$ to $[10^{-8}, 10^{4}]$. The same check found the (iv)–(v) comment bug, which WD had already fixed in e7a87258. Four items are open for HQ, listed in that file: the individual wording of safeguard (iii) omits the square-root ADMM system; §2.4's "orthogonal to them" (H-2 residue); C.8's stale "No single test yet combines …" (T-H1); and the earlier versions' metric factor (no ridge; norms on the assembled $M$).
- **HQ rulings on SAMPLER_FACT_CHECK (12-07).** Fixed in the paper:
  1. Safeguard (iii), individual sampler: the square-root factors of the P-MALA move (the metric and the proximal-map system) use no ridge, and the always-on ridge acts only in the warm-up (`pmala_move_sqrt` K:265, K:203–207; `band_chol_ridge` K:83–92; H:275–280, 310, 752).
  2. §2.4: the line directions are now "further smooth directions computed once before sampling", matching C.5 (E32 H-2).
  3. C.7, earlier versions: their metric factor has no ridge, and the acceptance ratio is exact only up to that factor's rounding error (E32 REVIEW_J R2).
- **C.8, closed (HQ, after ED's final T-H1 at abc2e7c3).** "No single test yet combines …" is replaced by test (e): at $n=8$ against an exact reference (A-G0..G6), and at $n=24$ with $q$ cycling through 4/5/6 (B′-G1..G3). The intro now says that the original Part B's control (B-G2) failed as registered and was replaced.
