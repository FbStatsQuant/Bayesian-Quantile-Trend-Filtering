# Readiness audit: Onizuka (Laplace, HS) and ADMM engines for the 12-06/12-07 cycle (E31)

**Auditor:** Fable 5.2 on Claude Personal, a scoped one-answer audit commissioned by the ED head on 2026-12-04.

**Method:** static read only. Nothing was executed, so the runtimes and clamp effects below are arithmetic, not measurements. The ED head transcribed the report.

**Verdict.** Neither engine can run the cycle as it stands.
- **The main blockers are not the solvers.** They are pins in the harness and outputs the engines don't save.
- **The Onizuka sampler has one deviation in its formulas.**
- **Two hazards grow with n** and need a pilot before n = 1000 and 2000.

## Paths

| Short name | File |
|---|---|
| BQTF | `experiments/extreme_quantiles/packages/Extreme_Onizuka/source/BQTF-function.R` |
| WO | `experiments/extreme_quantiles/packages/Extreme_Onizuka/worker_onizuka.R` |
| LP | `experiments/extreme_quantiles/packages/Extreme_admm/qtf_lp_ebic.R` |
| CFG | `experiments/extreme_quantiles/packages/Extreme_Individual/config.R` |
| CE | `experiments/extreme_quantiles/packages/Extreme_Individual/common_extreme.R` |
| VC | `experiments/extreme_quantiles/packages/Extreme_Individual/validate_checks.R` |
| SIM | `experiments/interior_quantiles/individual_nots_20261003/source/Individual_Sampler_PMALA_Augmented.R` |
| AQI | `method/admm_qtf/ADMM_QTF_Individual.R` |
| AIR | `experiments/air_simulation/onizuka_laplace_20261023/` |

## Summary

| Engine | Model (Q1/Q2) | Fit for the cycle (Q3) | Hazards (Q4) |
|---|---|---|---|
| Onizuka Laplace | READY WITH CAVEAT. The conditionals are correct except one: the shape of the ν update is 1/2 where it should be 1. | NOT READY. The config pins n and τ, no intervals are saved, and the run time at n = 2000 is too long. | CAVEAT. The floor on the local scales may cap smoothing at large n. |
| Onizuka HS | READY WITH CAVEAT. The shapes of the ν_i and ξ updates are 1/2 where they should be 1, so this is not the standard horseshoe. | NOT READY, for the same reasons. | CAVEAT. Same clamps, less likely to bind. |
| ADMM (`Extreme_admm`) | READY WITH CAVEAT. It is an exact LP solved by an interior-point method, not ADMM. | NOT READY as it stands; it needs only config changes. | CAVEAT. An absolute `df_tol` and a fixed λ grid, both calibrated at n = 500. |
| Air-sim Onizuka package | n/a | NOT READY. Laplace only, the air generator, and incomplete in the repo. | n/a |
| `admm_air_sim.R`, AQI | n/a | NOT READY. Interactive single-dataset scripts with n = 500 hard-coded. | AQI's iterative solvers can select a fit that did not converge. |

## Q1. Onizuka Laplace and HS

**Correct at the level of the formulas:**
- The mixture constants ψ and t².
- The τ convention: it is not flipped (BQTF:41-42; WO:37).
- θ | ·, with precision D'W⁻¹D + diag(Σ1/(t²v)) (BQTF:105-109, 247-251).
- σ² is learned with an inverse-Gamma conditional (BQTF:119-120, 261-262).
- v follows a GIG (BQTF:124-126).
- For HS, w_i and τ² (BQTF:132-134, 142-143).
- For Laplace, w_i and γ (BQTF:273-275, 280).

**Deviation (upstream; the authors' file is unchanged).**
- **Where:** the auxiliary updates use shape 1/2. This applies to ν_i (BQTF:139), to ξ (BQTF:148) and to the Laplace ν (BQTF:283).
- **What it should be:** with w | ν ~ IG(1/2, 1/ν) and ν ~ IG(1/2, 1), the conditional of ν is IG(1, 1 + 1/w).
- **What shape 1/2 means:** it corresponds to an improper ν⁻¹ prior. That puts more mass near zero than a half-Cauchy.
- **Where it matters:** it matters most for the HS local scales. The VB code repeats it (BQTF:475, 486).
- **What could not be checked:** the Onizuka paper is not in `literature/`, so the report could not compare against the paper's text.
- **Whose decision:** the file is hash-pinned as "unchanged" (AIR/BUILD_REPORT.md:31-33). Whether to patch it is Felipe's decision.

**k = 2 works.** `TForder = 2` gives n − 3 third-difference rows plus 3 initial-value rows, with no off-by-one (BQTF:65-71). The operator is twice the standard one, which the learned global scale absorbs. Only k = 0, 1 and 2 exist.

**HS is present and runnable** (WO:34). The air package has Laplace only.

**Hard-coded or defaulted settings:**
- An IG(1,1) prior on the initial-value variances.
- Clamps: v ≥ 1e-6, w ∈ [1e-6, 1e6], τ² ∈ [1e-5, 1e5].
- A fixed start of 1 for every scale.
- No burn-in or thinning inside the sampler, and the σ² draws are not returned.
- 10,000 sweeps with 3,000 burn-in (CFG:14, 17, 37-38). The paper's interior text says 8,000 sweeps with 2,000 burn-in (simulations.tex:19).
- X = 1..n, the sampler seed is the data seed + 1000, and there is one chain.

## Q2. ADMM: what it computes

- **Estimator and solver:** min ρ_τ(y − θ) + λ‖D³θ‖₁, solved as an LP with PIQP (LP:20-31), with unscaled third differences and m = n − 3. No ADMM iterations run, although the paper calls it "the ADMM estimator".
- **τ convention:** correct (LP:22, 48).
- **The eBIC criterion:**
  - It is 2·loss/σ + df·log n + 2γ·log C(m, df).
  - σ is fixed at min(τ, 1 − τ), not estimated, so rescaling y changes the criterion.
  - df is the number of |D³θ| above 1e-6: a thresholded count on a non-vertex solution, with no +(k + 1).
  - γ = 1.
- **The λ grid:** 65 values from exp(−6) to exp(10). The grid does not scale with n.
- **Solver settings:** tolerances 1e-9 and 5,000 iterations, with one retry at 50,000.
- **Failures:** a λ that fails to solve is dropped and counted, all-failed stops the run, and a boundary pick is flagged. **A fit that did not converge is never returned silently.**
- **Departure from the paper's interior spec:** the paper describes a 25-point grid and discards the replication on failure (simulations.tex:19; AQI:81, 84, 294). The package instead uses 65 points and excludes the failed λ.

## Q3. Fit for the cycle

**Pins.** `validate_config` requires τ = 0.96 to 0.99, all three noises, all four methods, n = 500 and seeds 1:100 (CFG:27-38). n is a single scalar.

**Outputs.**
- Saved: est, truth, y, MSE and seconds (CE:89-91).
- ADMM also saves the eBIC path, λ, the boundary flag and failures.
- Onizuka saves only the posterior mean and one mid-point trace. There is no lo/hi, no coverage, no ESS and no σ² trace.

**Data.** Both engines regenerate y with `simulate_extreme`. It is the same code and the same RNG kind as `simulate_data` (CE:23-45 vs SIM:145-166), so the same seed gives the same y as the E-T21 harness. The identity is checked only at n = 500 and at the extreme τ values (VC:16-22).

**Run time, extrapolated.**
- Each sweep costs dense O(n³) work, on single-threaded BLAS.
- Measured: 7–9 minutes for 8,000 sweeps at n = 500.
- At n = 1000 that is about 1 hour per fit; at n = 2000, about 8–10 hours. The time limit is 8 hours (CFG:60).

**Other noise families.** Only `cfg$noises` changes. The scale dependence of eBIC, the absolute `df_tol` and the IG(1,1) prior on σ² matter more when the noise is on a small scale, as with Beta.

## Q4. Hazards

- **Onizuka's floor on w, with X = 1..n.** A smooth trend's third differences are of order n⁻³, so the floor w ≥ 1e-6 may cap the smoothing at large n. Laplace is the more exposed variant. **This is unconfirmed:** a pilot should record the share of w draws at the floor.
- **ADMM `df_tol = 1e-6` (absolute).** A knot's jump scales like 1/n², so it may go uncounted at n = 2000.
- **ADMM grid top.** exp(10) is about 22,000, below the authors' own n^1.4 ≈ 41,900 at n = 2000. Boundary picks are flagged.
- **AQI's iterative solvers** can select a fit that did not converge (AQI:715).
- **Hard-coded n:** CFG:35, AQI:69, admm_air_sim.R:41, AIR config:27.
- **No problem found** with the τ convention, the ALD scale or the difference order, in either engine.

## Minimal changes, by priority

1. **Unpin the harness.** In CFG `cfg` and `validate_config`, set the interior τ, `noises = "Normal"` and the day's methods. For n, either use one sealed run per n, or add n to `task_grid` and replace `cfg$n` with `row$n` (CE:79, 85, 144, 156; WO:37, 39, 43).
2. **Pilot first.** One fit per n per Onizuka variant, recording wall time and the share of w at the floor. Then set the time limits.
3. **Onizuka intervals.** Return the 2.5% and 97.5% quantiles in `fit_onizuka`. Store lo, hi, coverage and MCIW in `run_extreme_task`.
4. **Onizuka diagnostics.** ESS on a grid of coordinates. A σ² trace needs an edit to the pinned authors' file.
5. **ADMM at n = 1000 and 2000.** Scale `df_tol` by (500/n)², or re-validate it, and extend the λ grid to about exp(13).
6. **Generator check.** Extend VC to n ∈ {500, 1000, 2000} and the interior τ.
7. **Decisions for Felipe:**
   - Keep the authors' shape-1/2 updates and disclose them, or patch them to 1.
   - Sweeps: 8,000 with 2,000 burn-in, or 10,000 with 3,000.
   - ADMM: the paper's spec (a 25-point grid, discarding failed replications) or the 65-point package.
   - Use X = i/n instead of 1..n, if the pilot shows the floor binding.
