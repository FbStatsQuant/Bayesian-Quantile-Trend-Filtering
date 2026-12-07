# Sampler fact check: methodology §2.2–2.7, Algorithms 1–2, Appendix C (2026-12-07)

**Reviewer:** review sub-agent (Opus 5.5), read-only on code; no R or Python run.
**Scope:** `paper/sections/methodology.tex` (§2.2–2.7, Algorithms 1 and 2) and `paper/sections/appendix_pmala.tex` (all of C).
**Sources, in order:** E32 reviews (`engineering/E32_Sampler_Check/REVIEW_{H,J,E30,KERNELS,ONIZUKA}.md`); `engineering/E30_Joint/JOINT_LAMBDA_SPEC.md` (last changed f8f1361c; sampler unchanged since ab33d2c3); `engineering/PAPER_FACTS_W20.md`; `engineering/LAMBDA_SPEC_FOR_PAPER.md`. Code lines opened where a claim needed it.
**Not reopened:** the items the brief lists as handled, and everything in `writing/W18_Joint_Theorem/MISMATCH_LIST.md` A–K.

Code abbreviations: `H` = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`; `K` = `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` (H01); `JF` = `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R`; `JK` = `engineering/E30_Joint/sampler/prox_box_sqrt.cpp`; `J-pub` = `experiments/extreme_quantiles/packages/Extreme_Joint_Sampler/source/Joint/Joint_Sampler_PMALA_Augmented.R` (frozen copy of the published joint sampler).

Line numbers are those of the working tree after this check.

## 1. Findings

| # | File:line | Sentence (short) | What the code does (source; code file:line) | Action |
|---|---|---|---|---|
| 1 | `appendix_pmala.tex:133`–`134` (C.5, Safeguards) | (iv), (v) and the joint box / floor / line-draw checks sat on a line beginning with `%`, so the PDF omitted them, while `:136` and C.7 (`:177`) cite "(iv)", "(v)", "(iii)–(v)". | The checks exist: H:320 (non-finite log α rejected), H:802–803 (burn-in σ reset), JF:221–227, 240, 250, 258, 267, 277, 288–290. The comment line was introduced in ded6dea2. | **Fixed by WD in e7a87258** (14:04, during this check). I found it independently; I made no edit. |
| 2 | `appendix_pmala.tex:185` (C.7, "Extreme-quantile fits") | The earlier version's differences from C.5: floor $10^{-10}$, the standard form, no σ reset. Read with C.5 (i) ("the joint sampler … does not restrict the draws $z_{ij}$"), the earlier joint sampler appears unclipped. | The earlier joint sampler clips every z to $[10^{-8},10^4]$: J-pub:204–208, `pmin(pmax(1 / v, 1e-8), 1e4)`. The same holds for J at HEAD (REVIEW_J N2: `Joint_Sampler…R:216`). | **Fixed** (clause added; see §2). |
| 3 | `appendix_pmala.tex:130` (C.5, safeguard (iii), individual part) | "In the individual sampler, a ridge … is added to the diagonal of each banded system before its Cholesky factorization …; the square-root factor of safeguard (ii) uses no ridge." | In the P-MALA move the **ADMM system** $A$ is also factorized in square-root form, with no ridge: `pmala_move_sqrt` calls `build_system(..., sqrt_form = true)` (K:265), which returns `band_sqrt_factor(...)` with the comment "square-root factor, no ridge" (K:203–207). H passes `sqrtm = TRUE` (H:310, H:752). So in the current individual sampler the always-on ridge (`band_chol_ridge`, K:83–92) acts only in the warm-up step: `prox_admm_metric_conv` and the interior-point fallback `prox_box_metric` (H:275–280). REVIEW_KERNELS R3: "The square-root paths (`pmala_move_sqrt`, stage 1 of `tb_sqrt`) use no ridge." The joint part's "the square-root factors use no ridge **either**" is correct as code but leans on the individual sentence. | **Listed for HQ.** The brief closes safeguard (iii), so I made no edit. Suggested individual wording: "In the individual sampler, the square-root factors of the P-MALA move (the metric of safeguard (ii) and the ADMM system) use no ridge. In the warm-up step, a ridge $\epsilon\max_i A_{ii}$ with $\epsilon=10^{-12}$ is added to the diagonal of each banded system before its Cholesky factorization, and $\epsilon$ is multiplied by $100$, up to five times, if the factorization fails." |
| 4 | `methodology.tex:84` (§2.4, step 1) | Line draws along "the polynomials of degree at most $k$ and the smoothest directions orthogonal to them". | For $n\gtrsim1000$ the non-polynomial columns of `line_basis` (H:487–492) are **not** orthogonal to the polynomial columns. Their polynomial content is 0.064 at $n=1000$ and 0.42 at $n=1500$ (REVIEW_H H-2 table). C.5 (`appendix_pmala.tex:112`) was corrected under H-2 (MISMATCH_LIST K); this sentence in §2.4 was not. | **Listed for HQ** (H-2 wording is closed by the brief). Suggested wording: "the polynomials of degree at most $k$ and further smooth directions". |
| 5 | `appendix_pmala.tex:196` (C.8, "Individual sampler, current version", last sentence) | "No single test yet combines the lower bound of the prior with the interweaving step on the spline spaces ($q>k+1$) and the rule for $n_{\mathrm{dir}}$; the tests of the joint sampler …, run at $J=1$, are to cover this combination." | **Stale.** E32 test T-H1 runs exactly this combination through H (`engineering/E32_Sampler_Check/tests/results_TH1/STATE.md`; commits 4dae79d5, 9fff6c80, 364b0f5e). Results so far: part A all PASS (A-G0 to A-G6). B-G1 PASS. **B-G2 FAILED AS REGISTERED** (WRONG control max z 4.96 < 8; ED ruling: control-power shortfall). The re-registered B′: reference PASS, B′-G1 PASS (max z 0.93), B′-G2 PASS (WRONG max z 156). The B′-G3 result was not in STATE.md when I checked. Also, REVIEW_H H-1 says E30's $J=1$ tests run JF's own interweaving code, so they would not cover H's path; REVIEW_E30 §3 says JF calls H's `asis_step` at $J=1$. The two reviews disagree on this. | **Listed for HQ.** Reporting T-H1 adds new numerical statements and needs a ruling on the B-G2 failure, so I made no edit. |
| 6 | `appendix_pmala.tex:175` (C.7, opening) and `:177` ("safeguards (i) and (iii)–(v)") | Earlier versions: "$M$ is factorized by a banded Cholesky factorization"; the interior version uses safeguard (iii). | In the earlier kernels the metric factor has **no ridge and no retry**: `band_chol(Mc, "metric P")`, which stops if the factorization fails (`method/individual/prox_admm_metric.cpp:194`; `method/joint/prox_box_metric.cpp:417`; same code in K `pmala_move`). The Hastings norms use the assembled $M$ (`pnorm2`), while the noise uses the computed factor. So the ratio is exact only up to the factor error: about $10^{-8}$ per move in normal states, and up to 2% inside a σ spike (REVIEW_J R2 and Addendum 1, which addresses this "for Writing"). Safeguard (iii) as now worded does not describe that factor. | **Listed for HQ.** This touches the closed safeguard (iii) wording and an exactness statement about the earlier versions; the published numbers are unaffected (REVIEW_J). |
| 7 | `appendix_pmala.tex:134` (C.5, joint line draws) | "an interval with $t_+<t_-$ stops the run". | After E30 fix F2 (5b82a875) the line kernels also stop when $[t_-,t_+]$ excludes 0: JK:310, :331. The sentence stays true, and the extra stop cannot be reached for a trend inside its box (paper `:128`). | Listed for information; no edit needed. |
| 8 | `methodology.tex:283` (§2.7) | "When no bound binds, $T_j$ is the unconstrained map …, computed by the same ADMM; otherwise … interior-point". | Stage 1 returns the ADMM iterate whenever **the computed iterate** is feasible (JK header; REVIEW_E30 §3). This is close to "no bound binds" but not the same rule. C.3 (`appendix_pmala.tex:42`) states the exact rule. | Listed for information; no edit (the summary is not false at the level of §2.7). |

### Checked and found to match (no action)

- **§2.2–2.4.** The following match H and LAMBDA_SPEC §3: the prior and $\ell_n$; the $z$, λ and σ conditionals (H:239–253, 786, 283–287); the order θ → line draws → z → λ → interweaving → σ → δ (H:744–808); the hold of λ for $H=200$; the pilot-fit start, with window $\max(5,2\lfloor n/40\rfloor+1)$ (H:259–265); $\lambda^{(0)}=\mu_c\ell_n$; and the interweaving with $q\in\{10,20,40\}$ on cubic B-splines with equally spaced knots on $i/n$ (H:398–418, 452–466).
- **Algorithm 1.** Every line matches H, including the line draws inside the $t>H$ branch and $n_{\mathrm{dir}}$ fixed at $t=T_{\mathrm{burn}}$ (H:817–822).
- **§2.5.** $\kappa_M=3$, uncapped metric, $\rho$, 150 iterations, cold start (H:307–311; K:260–290). The cost statement matches PAPER_FACTS §1.
- **§2.6–2.7 and Algorithm 2.** These match JOINT_LAMBDA_SPEC §§1–5 and JF:203–303: box from this sweep and the previous sweep; per-level δ and $n_{\mathrm{dir},j}$; common $q$ per sweep; floored, boxed interweaving; $J=1$ reduces to H's calls (REVIEW_E30 "J = 1").
- **C.1.** The truncated draw matches `rtgamma_lower` (H:505–517; REVIEW_H §3.7).
- **C.2.** The ADMM increment form and $\rho=0.1(\bar w+c)/\gamma$ match K:160–207 and H:311.
- **C.3.** The stage-2 interior-point method at ab33d2c3 is a verbatim copy of `box_ipm` with only the Newton factorization changed (JK:36–45, 213). Start, $s_{\min}$, multipliers, thresholds, the stall rule (15/10/10%), 100 iterations and the predictor and corrector factorizations all match.
- **C.4.** Matches H:338–356 and JF:108–148.
- **C.5.**
  - Warm-up: ADMM with $M=W$, $\rho=\mathrm{median}(w)$, 300 iterations to $10^{-6}$; else the interior-point method with 200 iterations at $10^{-8}$ (H:266–280, 748; JF:235–240).
  - Adaptation (H:805–808), the $n_{\mathrm{dir}}$ rule (H:495–500) and the boxed line-draw interval (JK) also match.
  - Safeguards (i) and (ii) match H:249–251, JF:56–67 and K:203–207.
- **C.6.** Matches PAPER_FACTS §3 and JOINT_LAMBDA_SPEC §5.
- **C.7, interior version.** The stable inverse-Gaussian form holds for the interior/air version: I0 at 63f2a56 uses `mu / (1 + w + sqrt(w) * sqrt(w + 2))` with the $10^{-100}$ floor. So safeguard (i)'s "form that avoids cancellation" is right for that version.
- **REVIEW_ONIZUKA.** It concerns the comparator only and gives nothing for §2 or Appendix C.

## 2. Edits made (exact before → after)

Only `paper/sections/appendix_pmala.tex` was edited. Finding 1 was fixed by WD in e7a87258, not by me.

**Edit A: C.7, "Extreme-quantile fits" (finding 2).**

Before:
```
The floor on $|y_i - \theta_i|$ in safeguard~(i) is $10^{-10}$, the inverse Gaussian draw is computed in its standard form, and there is no reset of $\sigma$.
```
After:
```
The floor on $|y_i - \theta_i|$ in safeguard~(i) is $10^{-10}$, the joint sampler restricts each draw $z_{ij}$ to $[10^{-8}, 10^{4}]$, the inverse Gaussian draw is computed in its standard form, and there is no reset of $\sigma$.
```

**Edit B: source comment for edit A,** inserted on the two lines before `\paragraph{Extreme-quantile fits.}`:
```
% Fact check (12-07, E32 REVIEW_J N2): the earlier joint sampler clips z to [1e-8, 1e4] (frozen copy
% experiments/extreme_quantiles/packages/Extreme_Joint_Sampler/source/Joint/Joint_Sampler_PMALA_Augmented.R:204-208).
```

**Build.** `latexmk` in `paper/` (MiKTeX): 0 errors, 0 warnings, 0 undefined references, 0 overfull boxes. 78 pages. `paper/main.pdf` was rebuilt and is tracked; no commit was made.

## 3. Items for HQ

1. Finding 3: the individual wording of safeguard (iii) omits the square-root ADMM system of the P-MALA move. Suggested wording in the table.
2. Finding 4: §2.4's "orthogonal to them" is the residue of H-2 in the methodology.
3. Finding 5: C.8's "No single test yet combines …" is stale. HQ to decide whether and how to report T-H1, including B-G2 (failed as registered) and B′.
4. Finding 6: the metric factor of the earlier versions has no ridge, and the Hastings norms use the assembled $M$ (exact up to the factor error). This needs a decision on whether C.7 should state it.
