# E32 review: sampler O, the banded Onizuka comparator

**Reviewer:** Fable 5.2 (independent, read-only). **Date:** 2026-12-07. **Repo state:** `e8aa00f`.

**Files reviewed**
- `engineering/E31_Engines/BQTF-function_banded.R` (sha256 `b645020d…`), every line.
- The dense original, `experiments/extreme_quantiles/packages/Extreme_Onizuka/source/BQTF-function.R` (sha256 `58e073e2…3553`, the pinned hash), lines 17–292.
- `worker_onizuka_cycle.R`, `config_cycle.R`, `common_cycle.R`, the batch template and the overlays.
- `banded_unit_checks.R`, `banded_energy_check.R`, `banded_validate_run.R`, `banded_validate_read.R`, `banded_diagnose.R`.
- The four notes (`README.md`, `BANDED_ONIZUKA_SCOPE.md`, `VALIDATION_BASIS.md`, `CYCLE_DRIVER.md`) and the stored results under `results/`.

## 1. Verdict

**WORKS.** I found no CORRECTNESS finding. The banded sampler runs the same sweep as the dense original, with every conditional, clamp, start and random draw unchanged, and it replaces only the θ draw by an exact draw from N(Q⁻¹B, σ²Q⁻¹). I request no change to the sampler file.

Three ROBUSTNESS items concern the cycle files and the test environment, not the sampler. None of them can produce a wrong number silently in the sampler itself.

One fact the ED should carry into `RESULT.md`: for the horseshoe, the existing dense-versus-banded chain comparison has no power as a correctness test, because the dense reference is numerically broken there. The horseshoe acceptance rests on the three other checks in section 5. I closed the one gap they left (the θ call site) with a same-seed identity check, described in section 4.

## 2. Findings, ranked

| # | Severity | Where | Finding |
|---|---|---|---|
| 1 | ROBUSTNESS (process) | `BQTF-function_banded.R:73-75`, `worker_onizuka_cycle.R:54`, `cycle_tables_read.R:125-127` | No rule exists for a fit that fails deterministically. |
| 2 | ROBUSTNESS (process) | `worker_onizuka_cycle.R:23`, `cycle_batch.slurm.tmpl:24`, `config_cycle.R:60`, `cycle_tables_read.R:7` | Neither the worker nor the tables reader enforces the production spec. |
| 3 | ROBUSTNESS (environment) | PC R libraries | The full sampler cannot run on the PC: GIGrvg, MCMCpack, invgamma and coda are not installed. |
| 4 | NIT | `BQTF-function_banded.R:159, 241, 98` | The x′Qx = z′z guard runs on sweep 1 only. |
| 5 | NIT | `worker_onizuka_cycle.R:54` | The same MCMC seed is used for every cell and both priors. |
| 6 | NIT | `worker_onizuka_cycle.R:4`, `README.md:33`, `BQTF-function_banded.R:83-86`, `README.md:95` | Four stale or overstated comments. |

### Finding 1: no rule for a deterministic failure

- **What happens.** The sampler stops if the Cholesky factorisation fails, and `rgig` can stop on its own. The MCMC seed is fixed at s + 1000, so a retry of the same task fails at the same sweep.
- **Failure scenario.** One horseshoe fit at n = 2000 reaches a state where Q is not numerically positive definite. The task fails on every retry. `cycle_tables_read.R` then averages that cell over 99 replications and marks the table only with a LaTeX comment (`% INCOMPLETE`).
- **Why it matters.** The paper says all methods are fitted to the same 100 replications. A cell with fewer replications for one method breaks that statement.
- **How likely.** Low. No failure occurred in the 72 pilot fits or the 48 validation chains. In my check A (section 4) the factorisation did not fail at any clamp-extreme state, up to κ(Q) = 2.2e14.
- **Suggested action.** The ED pre-registers the rule before the tables are read: for example, a failed fit is reported and the table is not produced until HQ rules.

### Finding 2: the production spec is not enforced at run or read time

- **What happens.** The worker calls `validate_config(cfg)` with `production = FALSE`. `sbatch` inherits the submitting shell's environment, and the batch file prints `E31_CFG_OVERLAY` but does not unset it. The tables reader accepts whatever config is exported when it runs. Only `cycle_batches_check.R` checks `production = TRUE`, before submission.
- **Failure scenario.** `E31_CFG_OVERLAY` is still exported from a pilot when a production batch is submitted and when the reader is run. The tasks and the reader then agree on a non-paper config.
- **Why it matters.** The tables could carry settings other than the paper's without any check failing.
- **How likely.** Low, and the shipped overlays limit the damage. `config_overlay_pinned.R` is blocked by `E31_EXPECT_IMPL`. `config_overlay_xunit.R` fails loudly on the first sweep (70 of 72 pilot fits). `config_overlay_nofreeze.R` regenerates identical data. No shipped overlay changes `aux_shape`, the sweep count or the prior.
- **Suggested action.** `cycle_tables_read.R` calls `validate_config(cfg, production = TRUE)`, or the batch template unsets the overlay. This is the E31 owner's decision.

### Finding 3: the PC cannot run the full sampler

- **What I found.** None of the three R libraries on the PC (4.4, 4.5, 4.6) has GIGrvg or MCMCpack. Helper T1 hit the same limit: parts (iii) and (iv) of `banded_unit_checks.R` were not run.
- **Why it matters.** E32 allows PC compute only. Any test of O that runs a full chain needs either stand-in draws (as in my check B) or an install into a private library, which needs approval.

### Findings 4 to 6 (logged only)

- **4.** Later sweeps reach κ(Q) of 1e13 and are not monitored. Check A shows the draw stays exact there, so no monitor is needed. The guard has a wide margin at the start state: the gap is at most 2.6e-14 against the 1e-6 limit, for n = 500, 1000, 2000 and τ = 0.05, 0.5.
- **5.** Common random numbers across cells give no bias. The Monte Carlo errors of the Laplace and horseshoe arms are correlated within a replication. Standard errors across replications stay valid.
- **6.** The stale comments:
  - The worker header and `README.md:33` still call `"pinned"` the default; the default is `"banded"`.
  - The comment at lines 83–86 says the single-z guard holds "iff" the solve is right. One z detects a wrong solve with probability 1, but it is not an equivalence.
  - `README.md:95` gives added roughness as the leading hypothesis for the pinned failure. The diagnose log shows E‖Dθ‖² equal in the two arms (ratio 1.00) and a relative mean error of 4e-5. The energy of 250 in `VALIDATION_BASIS.md` section 3 is taken about the banded mean, so it mixes mean and covariance error. The conclusion (the pinned draw is not exact) stands.

## 3. Known and inherited properties (not findings against O)

These belong to the published sampler. The banded copy reproduces them on purpose, and HQ has ruled on each.

- **Auxiliary shape 1/2 (decision (a)).** The updates of ν_i, ξ (horseshoe) and ν (Laplace) use shape 1/2, where the half-Cauchy hierarchy gives shape 1. I re-derived this and agree with the adviser memo (`hq/T21_menu/advisers/ONIZUKA_BRANTLEY_CHECK_2026-12-04.md`): the implied prior on a local scale is proportional to 1/(w√(1+w)), which is improper at 0, and the clamps are what bound it. Every other conditional (θ, σ², v, w, τ², γ) is the correct full conditional of the stated model. I checked each by hand.
- **Clamps.** The clamps on v, w and τ² are applied after the draw. This is the published behaviour, text-identical in both files.
- **Horseshoe results differ from the pinned code.** In the six validated horseshoe cells (n = 500, data seed 1, 4 chains per arm), the banded engine has lower MSE than the pinned one in every cell, by 6% to 18%. Its intervals are 9% to 20% narrower. So the change of engine does not favour Bayesian-PMALA in these cells. Source: `results/banded_validate_3078464/scalar_comparison.csv`.

## 4. What I verified, and how

### By reading, line by line

| Item | Result |
|---|---|
| Setup (sort, locations, `num`) | Same as pinned 19–37. `tabulate(match())` gives the same counts as the `subset` loop. |
| D (sparse) | I expanded the pinned products D1·diag·D1 by hand for TForder 1 and 2. The four coefficients per row match lines 54 and 59–62. For X = 1..n and k = 2 the row is (2, −6, 6, −2). |
| Q and its factor | Q = D′W⁻¹D + diag(c), with W = w·τ² (horseshoe, line 158) and W = w (Laplace, line 240). These match pinned 106 and 248. Natural ordering, LL′ form. |
| θ draw | μ = Q⁻¹B by the full solve. x = L⁻ᵀz, so Cov(x) = L⁻ᵀL⁻¹ = Q⁻¹. θ = μ + √σ²·x. This is N(Q⁻¹B, σ²Q⁻¹), the pinned target `mvrnorm(1, A B, σ²A)`. |
| `perturb` fallback (not used in production) | Dw′z₁ + √c·z₂ has covariance Q, so the draw is exact. |
| Non-θ blocks | A whitespace-normalised `diff` of pinned 111–148 against banded 163–200, and of pinned 253–283 against banded 245–276, shows three kinds of difference only: `eta` computed from the sparse D, `aux_shape` in place of the literal 1/2, and the recording lines. |
| Starts | Identical. The pinned `th <- y` is overwritten before use, so dropping it changes nothing. |
| RNG | One θ draw per sweep uses n normals, as `mvrnorm` does. The guard and the recording lines use none. `rgig` and `rinvgamma` resolve to the same packages in the same attach order. |
| Worker settings against `paper/sections/simulations.tex` | 8,000 sweeps and 2,000 burn-in; IG(1, 1) on σ²; k = 2; posterior mean; pointwise 2.5% and 97.5% quantiles; the five τ; 100 seeds on frozen data; `aux_shape = 0.5`; X = 1..n. All match. |

### By running (PC, single core, R 4.6.1, Matrix 1.7.5; scripts in the appendix)

**Check A: the θ building blocks at clamp-extreme states (18 s).** I loaded the unchanged banded file and tested `bqtf_banded_factor` and `bqtf_banded_draw` at six synthetic states, at n = 500 and n = 2000.

| Quantity | Result |
|---|---|
| Lᵗ solve, full-matrix identity at n = 50: M = L⁻ᵀ, M M′ against Q⁻¹ | relative error 8.8e-13 |
| Cholesky stops | none in 12 states |
| Residual of Qμ = B, computed by sums | at most 5.4e-16 |
| x′Qx against z′z for x = L⁻ᵀz, 200 vectors per state, energy computed by positive sums | at most 2.7e-6 with all difference rows at both floors (κ = 5.6e12 at n = 500); at most 1.5e-4 at the most extreme state (κ = 2.2e14 at n = 500) |
| Energy mean/n over 300 full draws | within 4 standard errors of 1 in all 12 states |

The most extreme state has w half at 1e-6 and half at 1e6 with τ² at its floor. So the covariance error from rounding is at most about 1e-4 in relative terms, far below Monte Carlo error.

**Check B: same-seed identity at the call sites (under 55 s).** The reference is the pinned text with only its θ lines replaced in memory by a dense Cholesky draw that maps the same n normals the same way. With the same seed, the banded chain must then reproduce the reference sweep by sweep.

| Arm | Result |
|---|---|
| Laplace, n = 60 and n = 120 | θ and σ² identical for 150 of 150 sweeps, relative difference at most 1.4e-9 |
| Horseshoe, n = 60 and n = 120 | identical to 1e-6 for the first 73 and 71 sweeps (at most 1.6e-13 at sweep 1); after that, roundoff at the horseshoe's conditioning separates the two chains |
| WRONG: precision built from `ww` without τ² | differs by 0.36 at sweep 2 |
| WRONG: noise scaled by σ² in place of √σ² | differs by 0.10 at sweep 2 |
| WRONG: B without the 1/t² factor | differs by 3.1 at sweep 1 |
| WRONG: `L` solve in place of `Lt` | the sweep-1 guard stops the sampler; with the guard off, differs by 1.4 at sweep 1 |

Limits of check B:
- GIGrvg and MCMCpack are not on the PC, so both arms used the same stand-in draws. `rinvgamma` is MCMCpack's definition. `rgig` with λ = 1/2 is an exact inverse-Gaussian reciprocal. The single large-λ draw of the Laplace γ is a gamma stand-in. The identity tests the code paths, not the stand-ins.
- The short horseshoe chains reached the w floor (share 0.07) but not the τ² floor. Check A covers the τ² floor for the building blocks.

### Not verified by me

- The real `GIGrvg::rgig` draws (the NOTS smoke, pilot and validation jobs used them).
- The Matrix version on NOTS. The sweep-1 guard checks the `Lt` solve in every production fit, so this is covered at run time.
- Mixing of the horseshoe at n = 2000. The pilot gives a median minimum ESS of 176 to 219 over 6,000 retained sweeps, from a single chain per fit.
- Any production output: none is in the repo.

## 5. Power of the existing validation

| Layer | What it can detect | What it cannot |
|---|---|---|
| Fixed-θ block check (`banded_diagnose.R` Part 1, job 3080615) | Any change in a non-θ conditional: common random numbers, agreement to 1.2e-13 over 20 sweeps. Very high power. | Anything in the θ call site: `theta_hook` bypasses the lines that build `cc`, `B` and the weights. |
| θ conditional test and energy checks (`banded_unit_checks.R` (ii), `banded_energy_check.R`) | A wrong mean, scale or covariance of the draw. The mean and the variance of the energy together pin the covariance. | The arguments the samplers pass: these scripts rebuild `cc`, `B` and W outside the sampler. |
| Full chains, Laplace (layer 2 and the 8 v 8 rerun) | An end-to-end difference of a few percent in MSE or MCIW, or 0.5% in σ². | Smaller effects. Boundary coordinates need an A/A control, as `VALIDATION_BASIS.md` already notes. |
| Full chains, horseshoe (layer 2) | Nothing about correctness. The pinned reference fails its own conditional, so the FAIL verdict says the engines differ, not which is right. | A wrong horseshoe call site would have looked like the same FAIL. |

So before this review, the horseshoe θ call site (lines 155–159) was verified by reading only. Check B closes that gap: an error there breaks the identity at sweep 1 or 2.

## 6. Proposed tests for the ED's helpers

| Test | What it runs | Pre-registered gate | Cost |
|---|---|---|---|
| T-O1 | Check B, repeated by a helper, with the real GIGrvg and MCMCpack if a private-library install is approved, else with the stand-ins | Exact identity: θ and σ² equal to 1e-6 for the first 50 sweeps, both priors, two configurations. Each of the four WRONG edits must differ by more than 1e-2 by sweep 2, or stop at the guard. | under 1 min, 1 core |
| T-O2 | Check A, repeated by a helper | No Cholesky stop; mean residual ≤ 1e-12; x′Qx against z′z ≤ 1e-3; energy mean/n within 4 standard errors of 1. WRONG control: the pinned dense recipe on the harvested horseshoe state (250 in job 3080615). | 20 s, 1 core |
| T-O3 (optional) | Horseshoe, n = 120: 8 banded chains against 8 chains of the dense-Cholesky reference, independent seeds, 8,000 sweeps. Needs the real packages. | Correct: max \|z\| < 4 on the posterior means at 41 coordinates and on the mean of σ². WRONG control: the unmodified pinned sampler against the same reference gives max \|z\| > 8. | about 10 min, 1 core |

T-O3 is redundant if T-O1 passes, because same-seed identity implies the same law. I list it because it has the z-gate form the ED asked for.

## Appendix: the two scripts

The scripts sit in the reviewer's scratchpad, which is temporary:
- `C:\Users\felip\AppData\Local\Temp\claude\a44cf644702ece85\4bba3b0e-c7b3-4922-9242-5584684bdf81\scratchpad\chkA_theta_extreme.R`
- `C:\Users\felip\AppData\Local\Temp\claude\a44cf644702ece85\4bba3b0e-c7b3-4922-9242-5584684bdf81\scratchpad\chkB_callsite_identity.R`

Both take the repo root as their one argument and write nothing to the repo. A helper who wants to keep them should copy them into `tests/`. The essential parts of check B, enough to rebuild it, are below.

```r
# Stand-in draws, the same in both arms
rgig <- function(n = 1, lambda, chi, psi) {
  if (lambda == 0.5 && chi > 0) {                 # 1/X ~ inverse Gaussian(mean sqrt(psi/chi), shape psi)
    mu <- sqrt(psi / chi); t <- mu * rnorm(1)^2 / (2 * psi); x <- mu / (1 + t + sqrt(t * (2 + t)))
    return(1 / (if (runif(1) <= mu / (mu + x)) x else mu^2 / x))
  }
  rgamma(1, lambda, rate = psi / 2)               # stand-in for the single large-lambda draw (Laplace gamma)
}
rinvgamma <- function(n, shape, scale = 1) 1 / rgamma(n = n, shape = shape, rate = scale)   # MCMCpack's definition

# Reference: the pinned text, edited in memory only (after checking the six lines are the expected text)
pl[106] <- "Rc <- chol(TD%*%diag(1/(ww*tau2vec))%*%D + diag(cc))"      # horseshoe
pl[248] <- "Rc <- chol(TD%*%diag(1/(ww))%*%D + diag(cc))"              # Laplace
pl[c(107, 249)] <- ""
pl[c(109, 251)] <- "th <- as.vector(backsolve(Rc, forwardsolve(t(Rc), B)) + sqrt(sig2)*backsolve(Rc, rnorm(n)))"
pl[c(155, 291)] <- "return(structure(th.pos, sigma2 = sig.pos))"

# Compare, with set.seed(7) before each arm: X = 1..n, TForder = 2, sig.init = c(1, 1), aux_shape = 0.5, draw = "chol"
# d_k = max( max|theta_b[k,] - theta_r[k,]| / max|theta_r[k,]| , |sig2_b[k] - sig2_r[k]| / sig2_r[k] )
# WRONG controls: text substitutions in an in-memory copy of the banded file
#   "bqtf_banded_factor(D, ww*tau2vec, cc)" -> "bqtf_banded_factor(D, ww, cc)"
#   "mu + sqrt(sig2) * x"                   -> "mu + sig2 * x"
#   "... sum))/t2" in the B line            -> without "/t2"
#   system = "Lt"                           -> system = "L"   (with and without check = (k == 1L))
```
