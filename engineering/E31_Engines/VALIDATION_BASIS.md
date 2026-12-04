# Validation basis of the banded Onizuka engine (written before any production run)

**Engine, in the words HQ approved:** "Onizuka et al.'s published sampler with an exact Cholesky θ update, retaining its auxiliary updates and numerical clamps."

**Status:** HQ ruling P7b, 2026-12-04, after the Astra verification (`hq/T21_menu/advisers/BANDED_HS_VERIFY_2026-12-04.md`). The banded engine is **adopted for the horseshoe**; for **Laplace** it is **conditionally adopted**, pending the targeted rerun described in section 4. This file records the original rule, its verdict, why that rule cannot be the acceptance criterion for HS, and the basis that replaces it. Nothing below changes the original rule or its verdict.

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
