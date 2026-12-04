# Validation basis of the banded Onizuka engine (written before any production run)

**Engine, in the words HQ approved:** "Onizuka et al.'s published sampler with an exact Cholesky θ update, retaining its auxiliary updates and numerical clamps."

**Status:** HQ ruling P7b, 2026-12-04, after the Astra verification (`hq/T21_menu/advisers/BANDED_HS_VERIFY_2026-12-04.md`). The banded engine is **adopted for the horseshoe**. For **Laplace** it was conditionally adopted pending the targeted rerun in section 4, and is now **CLEARED** (HQ P7b, 2026-12-04; section 5). **Both banded engines (HS and Laplace) are the Onizuka cycle engines.** This file records:
- the original rule and its verdict;
- why that rule cannot be the acceptance criterion for HS;
- the basis that replaces it;
- the Laplace clearance.

Nothing below changes the original rule or its verdict.

## 1. The original pre-registered rule (verbatim from `README.md`, written before the layer-2 run)

(README heading: "Pre-registered agreement rule (written before any validation run)")

The banded sampler is accepted as equivalent to the pinned file **only if** every layer below passes. A single violation means "not accepted": investigate, do not reinterpret. The rule is evaluated by `banded_unit_checks.R` (layers 0-1) and `banded_validate_read.R` (layer 2); thresholds in the code are the ones written here.

**Layer 0, band checks (`banded_unit_checks.R` (i)).** Sparse `D` equals the pinned dense `D` to relative 1e-12 for TForder 0, 1, 2 and X = 1..n, i/n and an irregular grid; banded `Q` equals dense `Q` to relative 1e-10, is symmetric and has no entry beyond half-bandwidth 3; the banded solve equals the dense solve to relative 1e-8 for the benign state (all weights 1), and for the wide-range state (weights over six decades) has backward error ≤ 1e-10 and relative difference ≤ 1e-5; at n = 50, 500, 2000. The `L`/`Lt` guard passes.

**Layer 1, the θ conditional (`banded_unit_checks.R` (ii)).** n = 500, two fixed states (all-ones, and a wide-range random state), M = 20,000 banded draws against the dense conditional N(Q⁻¹B, σ²Q⁻¹): maximum |z| of the 500 coordinate means ≤ 4.5 and at most 10% of them with |z| > 2; the Mahalanobis statistic σ⁻²(θ − μ)′Q(θ − μ) has mean within 4 Monte-Carlo standard errors of n and variance ratio var/(2n) within 1 ± 0.06; the 41 × 41 covariance block has maximum standardised entry error ≤ 5. The pinned dense `mvrnorm` is run through the same statistics as a control (reported; a control outside the rule means the thresholds, not the sampler, are suspect).

**Layer 2, full chains (`banded_validate_read.R`).** 12 cells (prior {Laplace, HS} × baseline {VS, S} × τ:noise {0.05:Beta, 0.50:Normal, 0.95:Mixed}), data seed 1, n = 500, K = 4 chains per arm, 8,000 sweeps with 2,000 burn-in, independent seeds for every chain and both arms. Coordinates are the 41 equally spaced ones.
- **A. Posterior means of θ at the 41 coordinates.** z = difference / √(sd²/ESS_pinned + sd²/ESS_banded), ESS pooled over the arm's chains. Per cell: max |z| ≤ 4.5 and share(|z| > 2) ≤ 0.15. Over all cells: share(|z| > 2) ≤ 0.10.
- **B. Posterior sd and the 2.5% and 97.5% pointwise quantiles at the 41 coordinates.** Welch t over the 4 chains per arm. Per cell: no p < 1e-5 and share(p < 0.05) ≤ 0.15. Over all cells: share(p < 0.05) ≤ 0.10.
- **C. Run-level metrics**: posterior-mean MSE, coverage, MCIW, ESS (minimum and median over the 41 coordinates), σ² posterior mean, σ² posterior sd, σ² ESS, in each cell (8 × 12 = 96 tests), Welch t over chains: none with p < 1e-4 and at most 12 with p < 0.05.
- Informational only, not in the rule: seconds per chain and the speedup, and the share of w² draws at the floor in the banded arm.

The reader ends with `AGREEMENT_RULE_PASS` or `AGREEMENT_RULE_FAIL` and the list of violations. The extreme clauses (|z| > 4.5, p < 1e-5 for coordinate statistics, p < 1e-4 for run-level metrics) are gross-failure guards with about a 1% chance of a false alarm in total under the null; the share clauses carry the power against systematic differences (they sit above the nominal 5% because coordinates are correlated). A mean bias of a few Monte-Carlo errors across the coordinates, or a variance error of a few percent, fails.


## 2. The verdict of job 3078464 (verbatim, `results/banded_validate_3078464/verdict.txt`; read by job 3080085)

```
AGREEMENT_RULE_FAIL
A: hs|S|0.05|Beta max|z| = 9.99
A: hs|S|0.05|Beta share(|z|>2) = 0.805
A: hs|S|0.50|Normal max|z| = 9.66
A: hs|S|0.50|Normal share(|z|>2) = 0.659
A: hs|S|0.95|Mixed max|z| = 35.58
A: hs|S|0.95|Mixed share(|z|>2) = 0.951
A: hs|VS|0.05|Beta max|z| = 20.15
A: hs|VS|0.05|Beta share(|z|>2) = 0.902
A: hs|VS|0.50|Normal max|z| = 22.44
A: hs|VS|0.50|Normal share(|z|>2) = 0.78
A: hs|VS|0.95|Mixed max|z| = 29.46
A: hs|VS|0.95|Mixed share(|z|>2) = 0.927
A: lap|S|0.50|Normal max|z| = 4.9
A: overall share(|z|>2) = 0.457
B: hs|S|0.05|Beta has 9 coordinate statistic(s) with p < 1e-5
B: hs|S|0.05|Beta share(p<0.05) = 0.984
B: hs|S|0.50|Normal has 3 coordinate statistic(s) with p < 1e-5
B: hs|S|0.50|Normal share(p<0.05) = 0.935
B: hs|S|0.95|Mixed has 18 coordinate statistic(s) with p < 1e-5
B: hs|S|0.95|Mixed share(p<0.05) = 0.87
B: hs|VS|0.05|Beta has 20 coordinate statistic(s) with p < 1e-5
B: hs|VS|0.05|Beta share(p<0.05) = 0.902
B: hs|VS|0.50|Normal has 16 coordinate statistic(s) with p < 1e-5
B: hs|VS|0.50|Normal share(p<0.05) = 0.894
B: hs|VS|0.95|Mixed has 20 coordinate statistic(s) with p < 1e-5
B: hs|VS|0.95|Mixed share(p<0.05) = 0.837
B: overall share(p<0.05) = 0.465
C: p < 1e-4 for hs|S|0.05|Beta:mciw; hs|S|0.05|Beta:sigma2_mean; hs|S|0.05|Beta:sigma2_ess; hs|S|0.50|Normal:mciw; hs|S|0.50|Normal:sigma2_mean; hs|S|0.50|Normal:sigma2_sd; hs|S|0.50|Normal:sigma2_ess; hs|S|0.95|Mixed:mse; hs|S|0.95|Mixed:coverage; hs|S|0.95|Mixed:mciw; hs|S|0.95|Mixed:sigma2_mean; hs|S|0.95|Mixed:sigma2_ess; hs|VS|0.05|Beta:mciw; hs|VS|0.05|Beta:sigma2_mean; hs|VS|0.05|Beta:sigma2_ess; hs|VS|0.50|Normal:mse; hs|VS|0.50|Normal:mciw; hs|VS|0.50|Normal:sigma2_mean; hs|VS|0.50|Normal:sigma2_ess; hs|VS|0.95|Mixed:mse; hs|VS|0.95|Mixed:mciw; hs|VS|0.95|Mixed:sigma2_ess
C: 42 of 96 run-level tests have p < 0.05 (limit 12)
cells 12, run-level tests 96 (p<0.05: 42), coordinate tests 1968 (means share |z|>2: 0.457; sd/q share p<0.05: 0.465)
median speedup (pinned seconds / banded seconds) over cells: 9.63 (range 6.76 to 16.55)
banded: share of w^2 draws at the 1e-6 floor (retained sweeps), mean over cells 0.0653, max sweep 0.2294
```

The rule failed, and it stays failed: **AGREEMENT_RULE_FAIL** is the recorded verdict of that job. Layer 0 and layer 1 passed (band structure, solves, the θ conditional on the milder states).

## 3. Why agreement with the pinned HS sampler cannot be the acceptance criterion

The rule takes the pinned sampler as the reference. The diagnose job 3080615 (`results/banded_diagnose_3080615/diagnose_log.txt`) shows that on a realistic horseshoe state the pinned reference **fails its own conditional**:

- the state (sweep 1500, n = 500, VS / Normal / τ = 0.5) has 1/(w τ²) up to 9.74e10 (τ² = 1.03e-5, with the w² floor 1e-6 hit in about 8% of the draws); **κ(Q) = 1.28e13**;
- the pinned dense inverse is not an inverse: **max|QA − I| = 943,157** (about 9.4e5);
- the symmetrised A has **three negative eigenvalues** (minimum −1.08e-12) although the target's smallest eigenvalue is positive (6.48e-14); `mvrnorm` clips them;
- the **energy** (θ − μ)′Q(θ − μ)/σ², which is χ² with n degrees of freedom for an exact draw (mean/n = 1, var/(2n) = 1), is **250.3 and 4,475** for the pinned draw and **1.001 and 1.043** for the banded draw (2,000 draws each);
- the scaled residual of Qμ = B is 1.4e-16 for the banded solve and 6.3e-6 for the pinned one.

A reference that does not draw from the conditional it claims to draw from cannot certify another sampler by agreement; the six failed HS cells (max|z| 9.7 to 35.6, pinned σ² inflated and noisier) are what that defect looks like in the chains. On the Laplace state (κ = 1.3e8) both draws are exact (energy 1.003 for banded, 1.001 for pinned), which is why Laplace nearly agrees. This is one saved state, not a measured frequency over the grid (the adviser's caveat).

## 4. The new basis

1. **Every non-θ block is identical to the pinned file, to 1e-13.** The fixed-θ check (job 3080615, Part 1): the same θ replaces the θ draw in the pristine pinned file, the in-memory-instrumented pinned file and the banded sampler; over 20 sweeps from the default start, in two configurations per prior, the σ² trace and the final v, w, ν, τ², ξ (HS) and γ, ν (Laplace) agree to a maximum relative difference of 1.2e-13, and the instrumented pinned run equals the pristine one exactly. A line-by-line text diff of the two samplers' non-θ blocks shows no difference other than the θ draw, η computed from the sparse D, the `aux_shape` argument (default 0.5, the pinned literal), recording lines that use no random numbers, and the return.
2. **The θ step is exact.** The factor and solve identities: Q = D′W⁻¹D + diag(c) is formed from the cross-product of W^(−1/2)D and factored as LL′ with natural ordering; μ solves Qμ = B with that factor; θ = μ + σL⁻ᵀz with z ~ N(0, I) has covariance σ²Q⁻¹; the first-sweep check verifies x′Qx = z′z for the `Lt` solve. The unit checks (job 3077650, layers (i) and (ii), which passed; its guard and smoke failures were fixed in commit 61c5f7c): the sparse D equals the pinned dense D entry for entry, the banded Q equals the dense Q and has half-bandwidth 3, the banded solve equals the dense solve at n = 50, 500, 2000, and the θ conditional-draw test passes on both states. The energy on the realistic HS state is 1.001 (variance ratio 1.043) and on the Laplace state 1.003 (0.990). The energy cross-check by sums, without the dense quadratic form, is part of the rerun job below.
3. **The HQ decision (P7b):** the banded engine is used for both priors, with the engine described exactly as above; the exactness claim is limited to the θ update, and the comparator implemented is the published sampler with its auxiliary updates (shape 1/2, decision (a) held) and its numerical clamps. The pinned sampler remains selectable with one config field (`onizuka_impl`) and the cycle's time limits are provided for both.
4. **Laplace, conditional adoption.** The left-boundary coordinate of the S / Normal / τ = 0.5 cell crossed the registered limit (pinned minus banded −0.00715 at j = 1, z = −4.903 against 4.5; the fixed-state Laplace energy checks came from VS / Normal). HQ's ruling: one targeted rerun of that cell at n = 500 with 8 new independent pinned chains and 8 new banded chains on the same data, compared with both the old pinned and the old banded sets, reporting the signed j = 1 difference with between-chain uncertainty alongside the original within-chain-ESS statistic; and, in the same job, the conditional check (κ, max|QA − I|, negative eigenvalues, energy by sums and by the quadratic form) on a Laplace S-cell state. If the discrepancy persists, the Laplace decision is reopened. Files: `banded_lapS_manifest.csv`, `lapS_rerun_batch.slurm` (18 tasks, about 1.6 core-hours), `banded_energy_check.R`, `lapS_rerun_read.R`.
5. **Not done, by decision:** no full A/A pinned-versus-pinned run (cancelled by HQ, P7b iii).

## 5. Laplace clearance (HQ ruling P7b, 2026-12-04)

**Evidence:** job 3082223 (18 tasks) and reader job 3082451. Summaries are in `results/lapS_rerun_3082223/` (commit 2dff880).

**The cell:** Laplace | S | τ = 0.5 | Normal, n = 500, data seed 1, at coordinate j = 1. Differences are first minus second. The SE is the between-chain (Welch) standard error. z_ESS is the original statistic, based on within-chain ESS.

| Comparison | Chains | Difference at j = 1 | Between-chain SE | t (p) | z_ESS |
|---|---|---|---|---|---|
| The original: old pinned − old banded | 4 v 4 | −0.00715 | 0.00127 | −5.63 (0.002) | −4.90 |
| **Fresh: new pinned − new banded** | 8 v 8 | **+0.00020** | 0.00099 | **+0.20 (0.84)** | +0.19 |
| A/A pinned: new − old | 8 v 4 | +0.00412 | 0.00127 | +3.25 (0.017) | +3.24 |
| A/A banded: new − old | 8 v 4 | −0.00323 | 0.00099 | −3.26 (0.012) | −2.57 |
| All pinned − all banded | 12 v 12 | −0.00225 | 0.00106 | −2.13 (0.045) | −2.67 |

### Findings

1. **The fresh 8 v 8 comparison shows no difference.**
   - At j = 1, t = 0.20.
   - Over all 41 coordinates, max |z_ESS| = 2.63, and 2.4% of the between-chain p-values are below 0.05.
2. **The original gap is matched by same-engine A/A controls.**
   - In each engine, the old 4-chain group lies about 3.25 between-chain SEs from the new 8-chain group of the same engine.
   - The two deviations point in opposite directions, so the original −5.6 is about their sum. It is not an engine effect.
   - The pooled 12 v 12 value, t = −2.13, is carried by those two old groups.
3. **The cell summaries of all four groups agree within 1%:** MSE 0.00376–0.00384, coverage 0.962–0.966, MCIW 0.270–0.272, σ² 0.1349–0.1350.
4. **The exactness check on a Laplace S-cell state passes** (task 18, `banded_energy_check.R`).
   - The state: κ(Q) = 1.25e8, max |QA − I| = 7.7e-5, no negative eigenvalues.
   - Energy by sums (mean/n, var/(2n)): banded 1.000 / 0.989, EXACT; pinned 0.9995 / 1.016, exact within error.
   - The banded energy by sums and by the quadratic form agree to 2.3e-11.
   - For comparison, on the HS state (task 17, κ(Q) = 1.28e13): banded 1.000 / 0.989, EXACT; pinned 250.2 / 4581, NOT EXACT. This is consistent with section 3.

### Caveat for every later comparison

**The between-chain SE is anti-conservative at boundary coordinates.** At j = 1, same-engine groups of chains differ by about 3 between-chain SEs (the A/A rows above), more than the chain-to-chain spread predicts.

At boundary coordinates, between-chain p-values of about 0.01–0.05, and within-chain-ESS z values of about 3, are therefore **not evidence of a sampler difference on their own**. Any such comparison should carry a same-engine A/A control, or use more chains per group.

### Ruling

**Banded Laplace is CLEARED (HQ P7b).** With section 3 and section 4, both banded engines (HS and Laplace) are the Onizuka cycle engines, described as follows:

"Onizuka et al.'s published sampler with an exact Cholesky θ update, retaining its auxiliary updates and numerical clamps."

The original pre-registered rule and its FAIL verdict (sections 1 and 2) stand as recorded.

## 6. Disclosed engine properties and decision (d) (HQ rulings on the E33 pilot, 2026-12-04)

**Evidence:** the E33 pilot, jobs 3086638 (X = 1..n) and 3086639 (X = i/n), read by job 3087081. The summaries are in `results/e33_pilot_3086636-39/`.

**The pilot design:** Laplace and HS × VS and S × n ∈ {500, 1000, 2000} × τ ∈ {0.05, 0.5, 0.95} × seeds 1–2, Normal noise, banded engine, 8,000 sweeps with 2,000 burn-in.

**Decision (d): X = 1..n (index mode), final (HQ).**
- The unit mode X = i/n failed in 70 of 72 tasks on the first sweep. 44 hit the first-sweep x′Qx = z′z guard, at relative gaps of 2.5e-6 to 2.9e-5. 26 had a Cholesky that was not positive definite, all at n = 2000, where κ(Q) ≥ 1/ε.
- Unit mode is index mode with the w clamp moved by n⁴, so it gives the same Q and the same posterior when no clamp binds.
- Making it run would need different starting values or clamps. That is an engine change, which the owner's rule forbids.
- The two unit fits that ran were no better than the same tasks in index mode:

| Task | Unit mode (MSE / coverage) | Index mode (MSE / coverage) |
|---|---|---|
| 9201 | 0.0059 / 0.90 | 0.0041 / 0.97 |
| 13701 | 0.0015 / 1.00 | 0.0038 / 0.96 |

**Disclosed properties of the authors' engine as published.** These are disclosed, not changed. The published samplers clamp the local scales to w ∈ [1e-6, 1e6] and, for HS, the global scale to τ² ∈ [1e-5, 1e5].

| Quantity (X = 1..n) | n = 500 | n = 1000 | n = 2000 |
|---|---|---|---|
| Laplace: share of w² draws at the 1e-6 floor, mean (max) | 0.024–0.054 (0.20) | 0.057 (0.19) | 0.068 (0.17) |
| HS: share of w² draws at the floor, mean | about 0.08 | about 0.08 | about 0.08 |
| HS: share of sweeps with τ² at the 1e-5 floor, mean (max) | 0.29–0.41 (0.51) | 0.51–0.53 (0.67) | 0.68–0.69 (0.79) |
| Coverage, both priors, mean by cell | 0.77–0.79 | 0.80–0.81 | 0.76 |

**The coverage gap is a tail-τ effect shared by both priors.** By τ, coverage is:
- about 0.70–0.73 at τ = 0.05 and 0.95;
- 0.92–0.93 at τ = 0.5.

HS (with its τ² clamp) and Laplace (with no τ² clamp) agree within 0.012 in every (baseline, n) cell. So the τ² floor does not explain it.

**Not tested:** whether the w² floor costs accuracy. That would need a clamp change, which is forbidden.

**Where this is disclosed:** the cycle tables carry a footnote with the production shares, and the cycle README repeats this section.

**Time limits (HQ):** 00:15, 00:20 and 00:30 at n = 500, 1000 and 2000, with 4G/4G/6G memory.
- These cover the pilot maxima of 0.97, 2.06 and 3.09 min per fit, and the peak memory of 602 MB.
