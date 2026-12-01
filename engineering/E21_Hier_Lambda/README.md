# E-21 · Hierarchical prior on λ (pilot; branch `e21-hier-lambda`)

Requested by Felipe via HQ on 2026-12-01. Theory T-11 (`theory/T11_Random_Lambda/drafts/A2_astra.pdf`, Claims 6, 7, 7b): a fixed rate b0 caps λ near (n/b0)^{r/(r+1)}; a Gamma prior on the rate is claimed to adapt. Nothing here changes the paper's defaults or main code. The sampler change lives on this branch until Felipe decides.

## Step 1 · Sampler change (individual sampler)
`method/individual/Individual_Sampler_PMALA_Augmented.R`, new argument `hyper` (script global `hyper_lambda`):
- `"fixed"` (default): λ ~ Gamma(a0, b0), as before.
- `"gamma_rate"`: λ | b ~ Gamma(a0, b), b ~ Gamma(h_alpha, h_beta). The sweep is otherwise unchanged (θ P-MALA, z, σ, warm-up, hold). There are no new MH steps:
  - Block 3: λ | θ, b ~ Gamma(a0 + m, b + ‖Dθ‖₁), the existing draw with b0 replaced by the current b.
  - Block 3b (ASIS): the slice target is log f(η) = (a0 + q − k − 1) η − **b** e^η − ‖e^η Dp + λ Dv‖₁ − Σ a (θ(η) − r)²/2. The current b enters only through the λ-prior term −b e^η. The θ-rescaling, held subspace and Jacobian are untouched.
  - Block 3c (new conjugate draw): b | λ ~ Gamma(h_alpha + a0, h_beta + λ). It is held together with λ during the warm-start hold.
  - Trace `fit$b`; the start is `b_init` (default b0).
- Theory's arms: default (a0, α, β) = (1, 1, 1000), so E[b] = 1e-3 centred on the current Gamma(1, 1e-3); alternative (1, 1, 1). For the joint sampler later, β = 100.

Checks (Owls, R 4.6.0):
1. **Byte-identity:** with `hyper = "fixed"` the branch reproduces main's θ, λ and σ draws exactly. Setup: n = 300, VS/Normal, 1,500 sweeps, ASIS auto; [e21_identity_check.R](e21_identity_check.R). Fixed mode makes no extra RNG calls.
2. **Unit test 7** (added to `run_tests`):
   (a) Prior-only (λ, b) Gibbs: λ/(β + λ) ~ Beta(a, α), KS p = 0.48.
   (b) n = 3 (θ, λ, b) Gibbs with P-MALA + conjugate λ + ASIS at the current b + b draw, against exact grid integration (λ in closed form, b on a log grid). Every |z| < 2.4. The same chain with the ASIS prior at a fixed wrong rate fails decisively (|z| up to 1,326), so the ASIS step must use the current b.
   The full suite, 13 tests, passes.
3. Smoke test, n = 300 VS/Normal, 1,500 sweeps: the hierarchical arms run at the same cost as fixed (8.8 s against 8.7 s).

## Step 2 · Measured cost (one NOTS job, not an array)
- Runner [e21_run.R](e21_run.R): one fit per task. Grid `cost` = 3 truths × 3 arms × n ∈ {1000, 4000}, seed 1. Grid `tier1` = the Tier-1 design below.
- Job script [e21.slurm](e21.slurm): one job running all tasks of a grid in parallel, one core per fit, peak RSS per fit from /proc VmHWM. Snapshot via [e21_snapshot.sh](e21_snapshot.sh), using git archive of HEAD plus SHA256SUMS.
- Data: x_i = i/n, y_i = θ*(x_i) + u_i, where u = σ*(E1/τ − E2/(1−τ)) is ALD(0, σ*, τ), so θ* is the τ-quantile. σ* = 0.1 (HQ and Theory, 12-01; noise sd 0.28 at τ = 0.5). The data seed depends on (truth, n, seed) only, and the chain seed on (n, seed) only, so arms are paired.
- Fit settings as E-14 (`e14_fit`): k = 2, 30,000 sweeps / 10,000 burn, warm 200, ASIS on (q fixed), K = 1, σ ~ IG(0.1, 0.1) learned, init "data".
- Recorded per fit:
  - Δ²_n of the posterior mean; posterior mean of Δ²_n(θ − θ*) and its ESS; band coverage and width;
  - median and 95% interval of λ and of b;
  - median and 95% interval of σ against σ*;
  - ESS of λ, b and σ; θ ESS (min and median over 50 coordinates);
  - acceptance (post-burn and last 5k); σ-guard events (burn-in and post-burn separately); IPM fallbacks; runtime; peak memory.

## Step 3 · Tier 1 (pre-registration; runs only after HQ approval)
Design: truths (v) θ* ≡ 0, (ii) (x−½)₊², (i) sin(2πx) on [0,1]; ALD noise, σ* = 0.1, τ = 0.5; k = 2; n ∈ {500, 1000, 2000, 4000}; 20 paired replicates per cell; arms `fixed` Gamma(1, 1e-3), `hier_def` (1, 1, 1000), `hier_alt` (1, 1, 1). In total, 3 × 3 × 4 × 20 = 720 fits.

Reading guidance (Theory, 12-01):
- **Primary contrast 1:** on the zero truth, compare the hierarchy arms with Gamma(1, 1e-3). The fixed prior is predicted near Δ² ≍ n^{-1/4}; the hierarchy should be faster.
- **Primary contrast 2:** posterior median λ against n, per arm. Does the hierarchy escape the fixed-rate cap λ ≲ (n/b0)^{r/(r+1)}?
- **Secondary:** (x−½)₊² (predicted n^{-5/6}) and sin (n^{-6/7}). Report the log-log slopes, but do not treat the gap between them as a test, because they are too close to separate at n ≤ 4000.

Analysis: per arm × truth, OLS slope of log(mean over replicates of Δ²) against log n, with a replicate-bootstrap 95% CI, compared with the predicted exponent; the same for log median λ.

Health gates, reported for every cell, worst first:
- θ acceptance in [0.4, 0.6];
- failed fits ≤ 5% per cell;
- no post-burn σ-guard events.

Also reported: σ median and 95% interval against σ* (coverage per cell), and ESS of λ, σ and θ (min).

Convergence rule (HQ, 12-01): every fit saves the full Δ²_n(θ − θ*) trace. In cells run with 2 chains (option (a): `tier1_c2_sub` = n = 4000 and the zero truth, or `tier1_c2_all`), the split R-hat and ESS of this functional are reported as well as the worst-coordinate θ ESS. **A cell whose Δ² functional has R-hat > 1.1 is reported as unconverged, not as a rate point.**

Step-size diagnostic (HQ, 12-01, (b)), per fit (`dirdiag`): ESS and mean per-sweep move (in posterior-sd units) of the 3 null-space coordinates of D (quadratics, orthonormal basis), of the complement at 50 coordinates, and of ‖Dθ‖₁; also the worst θ coordinate over all n.

### Owls full-length check (12-01, before NOTS)
These are four full-length fits at n = 1000 (30k sweeps, seed 1). The θ step size adapts by about sweep 5,000, so the 0% acceptance seen in the 600-sweep smoke test was a step size still adapting, not a bug.

| fit | acc (post-burn) | Δ² of the posterior mean | median λ | median b | σ (95%) vs 0.1 | ESS λ / σ / θ min | Owls s |
|---|---|---|---|---|---|---|---|
| zero, fixed | 0.494 | 9.0e-4 | 1.76e4 | 1e-3 | 0.102 [0.096, 0.108] | 558 / 9693 / 11 | 617 |
| zero, hier_def | 0.499 | 5.1e-4 | 1.23e6 | 1.4e-6 | 0.102 [0.096, 0.109] | 431 / 10133 / 3 | 584 |
| kink2, fixed | 0.506 | 6.1e-4 | 1.89e4 | 1e-3 | 0.101 [0.095, 0.108] | 649 / 8065 / 6 | 511 |
| sine, fixed | 0.496 | 6.3e-4 | 1.88e4 | 1e-3 | 0.093 [0.087, 0.099] | 449 / 9536 / 8 | 643 |

There were no σ-guard events in either phase. All 200 warm-up sweeps in every fit used the IPM fallback (`n_ipm_fallback` = 200).

### Step-size direction diagnostic (12-01, Owls, zero truth, n = 1000, seed 1; grid `diag`)
| arm | λ med | δ final | null-space ESS (3 coords) | null move/sd | null post. sd | complement ESS med (min) | ‖Dθ‖₁ ESS | Δ² ESS |
|---|---|---|---|---|---|---|---|---|
| fixed | 1.76e4 | 1.2e-2 | 15 / 18 / 13 | 0.03 | 0.18–0.21 | 23 (11) | 575 | 101 |
| hier_def | 1.23e6 | 2.8e-6 | 1 / 2 / 2 | 0.007 | 0.011–0.015 | 30 (5) | 516 | 13 |
| hier_alt | 1.23e6 | 2.0e-6 | 2 / 13 / 3 | 0.007–0.023 | 0.004–0.014 | 38 (4) | 395 | 116 |

Reading: the single P-MALA step size is tuned to the directions that a large λ pins down tightly. The quadratic null space of D, which only the data constrain, then crawls. Under the hierarchy it is effectively frozen: its posterior sd comes out about 15× smaller than under fixed, although λ does not act on it. Candidate fix (pending HQ): an exact Gibbs draw of the null-space coefficients given the rest of θ. That conditional is Gaussian given (z, σ), since ‖Dθ‖₁ does not depend on them.
