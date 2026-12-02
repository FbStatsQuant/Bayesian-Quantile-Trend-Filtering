# E-21: tuning-free `fit(X, y, tau, k)`: design, parameter inventory, validation grid

Draft by the Engineering head, 2026-12-01. It follows Felipe's T-11 DONE_CRITERIA (f11880e) and its two addenda (7a0b0e0, 781a3ae).
- The prior is Theory's Effective P4 (A2e, fbdd26f), which is provisional until Theory confirms it after review.
- Nothing here is in main or in the paper sampler.

## 1. The user's view

```r
out <- fit(X, y, tau)          # k optional, default 2
out$curve; out$lower; out$upper; out$draws; out$message
```

- **Inputs:**
  - `X`: numeric design points;
  - `y`: response;
  - `tau`: in (0, 1);
  - `k`: an integer 0–3, default 2.
- **No other arguments.** Everything else is fixed inside `fit()` (section 3).
- **Output, on the user's scale:**
  - `curve`: posterior mean of the τ-quantile curve at each X;
  - `lower`, `upper`: pointwise 95% credible band;
  - `draws`: 1000 posterior draws of the curve;
  - `message`: "" when every automatic check passed, otherwise one plain-English sentence.
  - The settings used are recorded in `out$settings`, for reproducibility only. The user never needs to read them.

## 2. What `fit()` does internally

1. **Input checks:** it sorts by X and drops non-finite pairs, with a message if it drops any; it requires n ≥ 4(k + 1).
   - **Ties in X:** the model needs distinct ordered design points, so ties are averaged into one point. This is an open item (section 6).
   - **Unequal spacing:** the current D matrix assumes equally spaced X. This is an open item (section 6).
2. **Scaling (Felipe 2e1066b), a fixed rule in code with no user knob:**
   - y ↦ (y − median(y)) / s, with s = MAD(diff(y)) / √2: a robust noise scale (first differences remove the trend to first order, and the MAD resists outliers). Fallbacks: MAD(y), then sd(y); a constant y is refused.
   - The standardised data are rounded to 10 significant digits, so y and c·y give identical internal data and the whole fit is exactly scale-equivariant.
   - All outputs are transformed back to the units of y.
   - **Centring is exact:** the prior is flat on polynomials of degree ≤ k.
   - **ψ = λσ is unit-free (A2e);** the scaling makes the IG(0.1, 0.1) σ prior unit-free too (A2e E6).
   - **X:** only its order enters, given equal spacing.
   - Implemented in `fit.R` (`fit_scale`).
3. **Sampler:** the branch sampler with the fixed settings in section 3: Effective P4, null-space draw on, ASIS on.
4. **Automatic convergence check:**
   - **Two chains**, from different seeds of the fixed init rule.
   - **Monitored functionals:**
     - log ψ, log σ, ‖Dθ‖₁;
     - the curve at 50 equally spaced X;
     - the mean squared deviation of the curve from the pooled posterior mean. This is the data-only stand-in for the Δ² functional, which needs the truth.
   - **Pass:** rank-normalised split R-hat < 1.05 for every functional, and bulk ESS ≥ 400 for the curve functionals.
   - **On failure:** double the post-burn-in length, keeping the chains, and recheck. Allow at most 2 doublings, i.e. 4× the base length.
   - **If it still fails:** return the result with the message "The sampler did not fully converge; the curve is usable but the bands may be too narrow or too wide. Rerunning will not help; please report this case."
5. **Return** the section 1 output, back on the original scale.

## 3. Parameter inventory: every knob in the current sampler and its proposed fixed value

Key to the "Basis" column:
- **T**: fixed by the theorem;
- **V**: fixed by the multi-run validation, recorded there;
- **A**: algorithmic; no effect on the target distribution, only on efficiency.

| Knob | Current branch value | Proposed fixed value | Basis |
|---|---|---|---|
| k (order) | 2 | default 2; user may pass 0–3 | T: any fixed k; the paper uses 2 |
| λ prior | Gamma(1, 1e-3) on raw λ | **Effective P4** on ψ = λσ: K = nψ^{−1/r} ~ Exp(β_n) truncated to ψ ≥ ℓ_n | T (A2e) |
| v | – | 1 | T (A2e) |
| β_n | – | max{1, log log max(3, n)} | T (A2e) |
| κ (floor) | – | 1e-6, so ℓ_n = 1e-6 · n^{k+1/2} | T (A2e) |
| prior_scale | "none" | "sigma" (forced: the sampler's λ is ψ, penalty ψ/σ) | T |
| σ prior | IG(0.1, 0.1) | IG(0.1, 0.1), on the standardised scale | T (A2e) |
| response scaling | none | centre median(y), scale MAD(diff(y))/√2 (fallbacks MAD(y), sd(y)); standardised data rounded to 10 significant digits | Felipe 2e1066b; A (fixed rule) |
| sweeps / burn-in | 30,000 / 10,000 | 30,000 / 10,000 base, auto-extended ×2 up to twice (section 2.4) | V |
| thinning | none | none for the estimates; 1000 evenly spaced draws returned | A |
| chains | 1 | 2 (for the R-hat check) | V |
| θ init | "data": running-median pilot fit + residual τ-quantile | same | A (data-only, no constants beyond the window rule below) |
| pilot window | max(5, 2⌊n/40⌋ + 1) | same | A |
| σ init | mean check loss of the pilot fit | same | A |
| ψ init | m = n − k − 1, then max(·, ℓ_n) | same (unit-free) | A |
| z init | draw from z given the init | same | A |
| warm-up sweeps | 200 (conditional-MAP steps, ψ held) | same | A (burn-in only) |
| warm-up prox γ | 1e4 | same | A (burn-in only) |
| λ hold after warm-up | 0 extra sweeps | same | A |
| σ runaway guard | burn-in reset if σ > 10 σ₀ | same, burn-in only; also log it (see risk 1) | A |
| θ step | P-MALA, metric "curv", P = diag(a) + κ_m (ψ/σ)² DᵀD / 2 | same | A |
| κ_m (metric scale) | 3 | same | A |
| metric cap | c ≤ 1e8, which binds at ψ/σ > 8,165 | **must change**: rank-3 fix (QR square root, no cap), or a proven-safe cap | A (risk 2) |
| δ init | 0.2 | same | A |
| δ adaptation | Robbins–Monro on log δ, target acceptance 0.5, gain it^{−0.6}, whole run (diminishing) | same | A (diminishing adaptation keeps ergodicity) |
| δ bounds | [1e-8, 100] | same, plus a warning when δ sits at 1e-8 | A |
| P-MALA moves per sweep | 1 | 1 | A |
| ADMM inside the prox | 150 iterations, tol 0, ρ = 0.1 (mean(d) + c)/γ | same | A |
| MH correction | on | on (exactness) | T |
| null-space draw (Block 1c) | on (E-21 arms) | **on** | A (exact; fixes the frozen null space) |
| ASIS | on, q cycled over {10, 20, 40} | **on**, q {10, 20, 40} | A (exact) |
| spline block move | off | off | A |
| ψ update | independence MH from the truncated Gamma(m − 1/r, U/σ), weight exp(−β_n n ψ^{−1/r}) | same, or ARS on log ψ (A2e: log-concave). Both are exact and untuned | T/A |

Every T-row value is copied from A2e and changes only if Theory changes the default. Every A-row value is a property of the algorithm: it does not change the posterior, only how fast the sampler reaches it. The validation records whether one fixed value works on all designs.

## 4. Validation grid (planned; not run until Theory confirms the default and HQ approves)

All cells use one fixed setting: section 3, with no per-design choices.

| Factor | Levels |
|---|---|
| signal | sine (paper S), VS, PC (paper piecewise constant: rough, misspecified for k = 2), zero (largest-penalty regime) |
| noise | Normal (paper, sd (1 + x²)/4), Student t₃ (heavy tails, same scale), Beta (paper, skewed) |
| n | 500, 1000, 2000 |
| τ | 0.1, 0.5, 0.9 |
| seeds | 10 |

- **Size:** 4 × 3 × 3 × 3 × 10 = 1080 cells. Each cell is 2 chains, matching `fit()`, so 2160 chains.
- **Per cell we report:**
  - Δ² of the posterior mean against the true τ-quantile, coverage, and band width;
  - ψ median against ℓ_n;
  - acceptance of the θ and ψ steps, and the final δ;
  - R-hat and ESS of the monitored functionals, whether the auto-extension triggered, and the final message;
  - runtime.
- **Reporting rule:** every cell is reported, worst first. A cell with R-hat > 1.1 is reported as unconverged, not as a rate point.
- **Plots:** one seed per (signal, noise, n, τ), overlaid on the truth.
- **Pass rule (for HQ and Felipe to confirm):** across all cells, Δ² not worse than Gamma(1, 1e-3) beyond seed noise; coverage within [0.85, 0.99]; and no cell with a warning that is not explained.
  - Gamma(1, 1e-3) runs as a comparison arm on one seed per cell, about 108 single-chain fits.

Cost is in section 5.

## 5. Cost

Measured so far:

| Where | Setting | Time per fit (30k sweeps) | Peak memory |
|---|---|---|---|
| NOTS (job 3027917) | n = 1000, Gamma and hierarchical arms | 340–390 s | 0.95 GB |
| NOTS (job 3027917) | n = 4000, Gamma and hierarchical arms | 1265–1305 s | 3 GB |
| Owls | n = 1000, null-space draw on, any arm | 570–640 s | 0.93 GB |
| Owls | n = 1000, Effective P4, null-space draw on | 530 s | 0.94 GB |

Estimate from these: cost grows roughly linearly in n, so n = 500 ≈ 180 s and n = 2000 ≈ 700 s per chain on NOTS.
- Per cell, averaged over the three n: about 420 s per chain.
- Total: 2160 chains × 420 s ≈ **250 core-hours**, plus about 12 core-hours for the comparison arm.
- On NOTS commons that is a few hours of wall time.

A measured NOTS pilot of Effective P4 (n = 500, 1000, 2000, one fit each, plus a compute-node library check) runs before any array.

## 6. Open items and risks

1. **σ runaway under prior_scale = "sigma".** The sampler header records a runaway mode: σ → 1e5 with θ detaching from the data, seen in 1 of 60 cell-runs under the old Gamma prior on ψ. The burn-in guard only covers burn-in. Effective P4 changes the ψ prior, so this must be measured on the grid.
2. **Metric cap.** At ψ/σ > 8,165 the P-MALA metric is too flat, δ collapses and θ freezes.
   - **Raw-P4 quick look:** δ = 1e-8, acceptance 0.
   - **Effective P4 quick look:** the effective penalty ψ/σ is 6.3e5 on S (δ 7.9e-6, worst non-polynomial θ ESS 2) and 3.8e4 on VS (worst θ ESS 10). So the cap binds under the shipped default on ordinary data.
   - It is a sampler defect, not a prior defect. A tuning-free release needs the rank-3 fix (banded QR square root, no cap) before the validation grid is run.
3. **Unequally spaced X.** The current D assumes equal spacing. Uneven X needs the falling-factorial / divided-difference D, which changes the theory object too. The decision belongs to Theory and HQ. v1 can require equally spaced X (or use ranks) with a message.
4. **Ties in X:** averaging changes n. The decision belongs to Theory.
5. **The theorem's conditions:** A2e E4 rules out the uninflated A1L rate for Effective P4. The validation shows behaviour; it cannot certify a rate.

## 7. Resume point (work stopped 2026-12-02, about 10:30 CT, on Felipe's order)

Nothing is running. The Owls jobs (units run, Fable's last fits) were killed by PID, the Fable adviser task was cancelled, and NOTS had no jobs of ours.

1. **Cap fix: HQ gave the GO, top priority. Work in progress, untested.**
   - **Kernel** (`method/individual/prox_admm_metric.cpp`):
     - `band_sqrt_factor`: Givens square-root factor, no cap and no ridge;
     - `build_system(..., sqrt_form)`;
     - `pmala_move_sqrt`;
     - `sqrt_factor_dense` (test hook);
     - collapsed line draws `line_draw_c` / `line_sweep_c`, ported from the Fable adviser.
   - **Sampler** (`Individual_Sampler_PMALA_Augmented.R`): switches `metric_sqrt = FALSE` and `line_q = 0L`.
     - `metric_dc(..., cap)` and `pmala_step(..., sqrtm)`;
     - `line_basis(n, k, q)`: polynomial null basis plus the next eigenvectors of DᵀD, dense eigen, cached;
     - Block 1c′ = `line_sweep_c` between Block 1 and the z draw;
     - it cannot be combined with `null_gibbs`.
   - **Still to do:**
     - compile;
     - run `test10_capfix_WIP.R` (draft; parts (a)–(g), with wrong controls) and fold it into `run_tests`;
     - check that switch-off is byte-identical to the last commit;
     - loosen test 5's bound to 1e-6 for the square-root kernel only (adviser note 3.4 item 2).
   - **Basis cost:** dense eigen is O(n³). It runs once per n, but is slow at n = 4000. Fable's `linecos` basis (O(nq), quadratics plus cosines) is the candidate replacement; its run was killed by the stop.
2. **Astra cross-check of Fable's derivation:** not started. Brief: `advisers/fable/PROPOSAL.md`, which is unfinished. Sections 4–6 still hold placeholders (@@REC@@, @@VERIFIED@@, @@FILES@@, @@Q80@@, @@FIXEDB@@, @@E10CAP@@). Fable's last runs (q = 80 on E-10, the fixed-arm ablation, `linecos`) were killed.
3. **After the cap fix, on NOTS (cleared, no cap):**
   - Effective P4 quick look on S and VS;
   - the hier-arm zero-truth check.
   - Every capped-chain number is provisional, including the README λ values.
4. **Units check of the full fit():** redo it (rescaling on/off × y vs 1000·y; VS, n = 1000). Scripts are in the session scratchpad (`fit_units_one.R`, `fit_units_report.R`); recreate them if the scratchpad is gone. It needs the cap fix first, or its numbers are capped-chain numbers too.
5. **NOTS pilot** of Effective P4: n = 500/1000/2000, plus a library check on a compute node, before any array.
6. **Validation grid (section 4) plus HQ's amendments, not yet folded in:**
   - Gamma comparison on all seeds;
   - τ 0.05 and 0.95;
   - a Cauchy stress block;
   - n = 4000;
   - a σ-runaway counter;
   - **even spacing only** (Felipe decided; drop the "uses order only" path in fit()).
7. **Pass rule:** still to come from HQ.
