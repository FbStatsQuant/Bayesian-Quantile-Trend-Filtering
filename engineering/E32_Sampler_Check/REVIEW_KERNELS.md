# E32 review K: the C++ kernels

**Reviewer:** Fable 5.2 (independent, read-only). **Date:** 2026-12-07. **For:** the ED head.

**Files reviewed, line by line:**

| ID | File | sha256 |
|---|---|---|
| K | `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` (H01 kernel) | ce4cf22c… (checked) |
| B | `method/joint/prox_box_metric.cpp` | e42e541e… |
| E | `engineering/E30_Joint/sampler/prox_box_sqrt.cpp` | working copy at 6a9bbec |

Callers read: `Individual_Sampler_PMALA_Augmented_h.R` (`pmala_step`, the `line_sweep_c` call, `line_basis`, the loader) and `Joint_Sampler_Floored.R`. Documents read: `CAPFIX_DERIVATION.md`, `appendix_pmala.tex`, `H01/RESULT.md`, `DESIGN_SPEC.md`.

I compiled the three files on the PC with Rcpp and ran five small checks (each under 1 minute, one core). No file in the repository was changed except this report.

## 1. Verdicts

| File | Verdict | In one sentence |
|---|---|---|
| K, H01 kernel | **works** | The production path of the individual sampler (`pmala_move_sqrt`, `line_sweep_c`) is correct and passed every check I ran. |
| B, old box kernel | **works** (in the regime it is used in: metric coefficient capped at 1e8) | The Newton system, the stopping rule and the determinism are correct. |
| E, E30 box kernel | **works-with-fixes** | The law is correct, but stage 2 of the box map fails numerically at large penalties (finding R1), so those moves are rejected. |

**No CORRECTNESS finding.** Every routine computes the density, ratio or law its documentation states, and every map is a deterministic function of its input. I found one serious ROBUSTNESS problem (R1), two minor ones, and some nits.

## 2. Findings, ranked

| # | Severity | Where | Finding |
|---|---|---|---|
| R1 | **ROBUSTNESS, high** | E:51 → B:180–195 → K:83–88 | At λ ≳ 3e6 with the uncapped metric, the interior-point stage of `tb_sqrt` returns a point far from the true box map. The cause is the ridge that `band_chol_ridge` adds on every call. |
| R2 | ROBUSTNESS, low | K:275, 279–286 (same code E:92–98; K:242, 246–252) | The rounding error of the Hastings term grows with the offset of the data and with √c. It is 1e-6 for data of order 1 and 1e-2 for data of order 1e4 at λ = 2e7. |
| R3 | NIT (documentation) | K:81–92; `appendix_pmala.tex:130` | The ridge is not a retry. The code always adds 1e-12·max(diagonal), also when the plain factorisation would succeed. The paper and the code comment say otherwise. |
| N1 | NIT | K:226–233, 260–267, 324, 351, 458–466 | The frozen kernel's exports do not check the lengths of `a`, `r`, `d`, `xi`, `U`, `W`. A wrong length reads out of bounds. The samplers always pass correct lengths. |
| N2 | NIT | K:433, 442–443 | `line_core` with `lo == hi` returns `lo` through a NaN path (all masses are −Inf). Both callers that can produce this case guard it before the call (E:142, E:162). |
| N3 | NIT | E:145–146 | The rounding rejection in `line_sweep_box_c` is not an exact kernel in principle. Its probability is of the order of one unit in the last place; it never fired in 3,000 tight-box draws. The spec already says so. |
| N4 | NIT | K:214–220; E:46 | `build_rhs` allocates an unused vector and ignores three arguments. `tb_sqrt` leaves `diag$obj` as NA on the ADMM branch, unlike `box_method1`. |
| N5 | NIT | B:41; `Joint_Sampler_Floored.R:40` | `#include "prox_admm_metric.cpp"` is resolved by the include path, and the repository has two different kernels with that name (`method/individual/`, e5308028…, without the square-root and line code; and H01). `e30_setup` and `stage_code.sh` both check for the H01 marker, so the current builds are right. |

### R1. The interior-point stage breaks at large penalties (E30 only)

**What happens.** `tb_sqrt` (E:32–55) first runs the unbounded ADMM on the square-root factor. If the result leaves the box, it calls `box_ipm` of B (E:51). `box_ipm` assembles its Newton matrix and factorises it with `band_chol_ridge` (B:180–195). That function adds a ridge of 1e-12 times the largest diagonal entry on its first attempt, every time (K:84–88). With the uncapped metric the largest diagonal entry is about 20·c/γ plus the barrier weights, so the ridge reaches 1e3 to 1e6. The true curvature in the directions that D does not see (constant, linear, quadratic) is `a + d/γ`, about 1e2. The ridge swamps it, the Newton steps are wrong in those directions, and the iteration drifts. The dual residual stalls near 4e3 and then grows; the returned "best iterate" is far from the minimiser.

**Evidence.** Test set-up: k = 2, θ = sin(6t), weights from z ~ Exp, upper bound = (unbounded map) − 0.03 on the middle 40% of the points, no lower bound. For a stiff metric the exact map is x plus a polynomial of degree 2, up to O(λγ/c), so a feasible competitor comes from a 3-parameter quadratic program, which I solved in R with a log-barrier Newton method (no kernel code). The table gives G = f(kernel output) − f(competitor), where f is the box objective. The exact map has G ≤ 0.

| n | λ | δ | c/γ | G, current kernel | max \|output − competitor\| | G, ridge only on failure (scratch copy) |
|---|---|---|---|---|---|---|
| 200 | 1e4 | 0.1 | 3.0e9 | −22 | 0.03 | −22 |
| 200 | 1e6 | 0.1 | 3.0e13 | −3.0 | 0.004 | −3.0 |
| 200 | 1e6 | 0.01 | 3.0e14 | −2.0 | 0.0003 | −2.0 |
| 200 | 3e6 | 0.1 | 2.7e14 | **+3.2e5** | **2.3** | −3.1 |
| 200 | 3e6 | 0.01 | 2.7e15 | **+5.5e4** | 0.28 | −0.41 |
| 200 | 2e7 | 0.1 | 1.2e16 | **+1.2e6** | **4.5** | −3.3 |
| 200 | 2e7 | 0.01 | 1.2e17 | **+1.3e5** | 0.45 | −0.31 |
| 1000 | 1e6 | 0.1 | 3.0e13 | −182 | 0.04 | not run |
| 1000 | 3e6 | 0.1 | 2.7e14 | **+7.8e5** | **3.5** | not run |
| 1000 | 2e7 | 0.1 | 1.2e16 | **+2.4e7** | **7.8** | not run |

The data are of order 1, so an error of 2 to 8 in the proposal mean is hundreds of proposal standard deviations (813 at n = 200, λ = 2e7, δ = 0.1). In the same run the Hastings term was −3.0e5: the move is rejected with certainty. The last column is the same kernel with one change in a scratch copy: `band_chol_ridge` tries the plain factorisation first. That alone restores a correct output at every λ I tried, so the ridge is the cause.

**Why it matters.** Exactness is not affected: the map is still deterministic (I checked that the reverse map equals the forward map at the proposal, bit for bit, on both branches), so the Metropolis–Hastings ratio is exact for whatever the map returns. The cost is mixing. Whenever the unbounded map of a level leaves its box and λ_j ≳ 3e6, the P-MALA move of that level is rejected, and the trend moves only through the line draws and the interweaving step. Where this applies:

- cells whose posterior λ is that large: the S signal at n = 4000 had λ ≈ 2.4e7 in the individual runs (`H01/RESULT.md`);
- the start of the chain with multiple μ = 1000: λ⁽⁰⁾ = 1000·ℓ_n is 3.2e6 at n = 1000 and 1.0e8 at n = 4000, until λ comes down in the burn-in.

Below λ ≈ 1e6 I could not fault stage 2 (G < 0 in every cell). That is not a proof of accuracy there, because the competitor is only approximate when the metric is less stiff.

**How to see the impact in existing output.** E30 stores `ipm` and `acc` per sweep and level. Tabulating the acceptance of the sweeps where the IPM ran, by cell, shows at once whether production cells are affected.

**Proposed fix (in E only; K and B stay frozen).** Give `prox_box_sqrt.cpp` its own copy of the interior-point routine, and in its Newton solve do not add a ridge unless the plain banded Cholesky fails. This is the change I tested in the scratch copy. A stronger version factorises the Newton matrix in square-root form, as the R factor of [diag(√(a + d/γ + W₃ + W₄)); diag(√(c/γ + W_υ)) D], which needs a variant of `band_sqrt_factor` with one weight per row of D; and computes the gradient from the increment θ − x, as the ADMM does, instead of from `Q θ + q` (B:125, 148, 153), which cancels at the scale c/γ. Either change alters the E30 draws whenever stage 2 runs with J > 1, so the E30 exactness tests must be re-run. The J = 1 and infinite-box identities and the old-joint regression do not use this code path and should stay bit for bit.

### R2. Rounding floor of the Hastings term

`q_fwd` is computed from `prop − T(θ)` after the proposal has been rounded to a double. Its exact value is δ‖ξ‖², so the difference measures the rounding. In the stiffest directions the proposal's standard deviation is about √(δ/(64c)), which is 1.6e-9 at λ = 2e7, while the spacing of doubles near θ is 1e-16·|θ|.

| n | λ | offset of y and θ | error of the forward term in log α |
|---|---|---|---|
| 2000 | 1e4 | 0 | 2e-10 |
| 2000 | 1e4 | 1e4 | 5e-6 |
| 2000 | 2e7 | 0 | 8e-7 |
| 2000 | 2e7 | 100 | 9e-5 |
| 2000 | 2e7 | 1e4 | 1.3e-2 |

The reverse term has an error of the same size. This is negligible for the simulations (data of order 1). It would matter for an application whose data sit far from zero and whose penalty is very large. The model is invariant to adding a constant to y and θ (D annihilates constants), so the remedy needs no kernel change: centre y before sampling and add the constant back to the draws. Because H is frozen, this is a note for HQ, not a request.

### R3. The ridge is always on

`band_chol_ridge` (K:83–92) copies the matrix, adds `eps * dmax` with `eps = 1e-12`, and only then tries the factorisation. The comment at K:81 ("ridge retry") and safeguard (iii) of the paper ("If a banded Cholesky factorization fails because of rounding, a ridge … is added") describe a retry. Affected paths: `pmala_move` (old capped kernel), `prox_admm_metric` and `prox_admm_metric_conv` (warm-up), stage 1 of `box_method1`, and every Newton system of `box_ipm`. The square-root paths (`pmala_move_sqrt`, stage 1 of `tb_sqrt`) use no ridge.

Consequence for the old kernel: the ADMM computes the proximal map of a metric with 1e-12·dmax·γ added to its diagonal. That is still a deterministic map, so no law changes; only the wording is wrong. Suggested paper wording for Writing: "A ridge ε max_i A_ii with ε = 10⁻¹² is added to the diagonal before the factorization, and ε is multiplied by 100, up to five times, if the factorization fails."

## 3. What I verified as correct, and how

**By reading and deriving (R), by a compiled check (C), or both.**

| Item | Result | How |
|---|---|---|
| Difference stencil, `apply_D`, `apply_Dt`, `DtD_band`, band layout | correct; matches R `diff` | R |
| `band_chol_try`, `band_solve`, `band_solve_Lt` | correct indices for L(i+d, i) stored at `B[d][i]` | R |
| `band_sqrt_factor`: L Lᵀ = diag(dg) + coef·DᵀD | exact in exact arithmetic: each insertion is an orthogonal rotation, the fill stays in the band, the diagonal stays positive. Relative error ≤ 6e-16 for k = 0, 1, 2 and coef ∈ {0, 1, 1e8, 1e16}; the block on null(D) is right to 8e-15 at 1e16; nothing outside the band | R + C |
| ADMM (`admm_core`): cold start, increment form, ρ, dual update | A w = a(r − x) + ρDᵀ(v − u − Dx), θ = x + w is the textbook update with A x subtracted; matches the paper. Agrees with a textbook dense ADMM written in R to 1.6e-14. A long run satisfies the KKT conditions (residual 2.5e-10, subgradient ≤ 1) | R + C |
| ADMM determinism | no RNG, no static state, the exit rule depends on the iterates only | R |
| `pmala_move`, `pmala_move_sqrt`: one factor for both maps, noise L⁻ᵀξ, q = ‖·‖²_P | correct. The reverse map equals the forward map evaluated at the proposal, bit for bit. `q_fwd` and `q_rev` agree with a dense vᵀPv to 3e-13 (c = 6e8) and 6e-11 (c = 6e14) | R + C |
| R side of the move (`pmala_step`, `pmala_box_sqrt_step`) | log α = U(θ) − U(θ*) + (q_fwd − q_rev)/(2δ) is the exact ratio; argument order matches the C++ signatures | R |
| `line_core`: slopes, drops, start slope | data term: breakpoint e_i/u_i, drop \|u_i\|/σ, start slope τ\|u_i\|/σ for u_i > 0 and (1−τ)\|u_i\|/σ for u_i < 0; penalty: breakpoint −d_j/w_j, drop 2λ\|w_j\|, start slope λ\|w_j\| | R |
| `line_core`: masses in logs, mode anchoring, H01 formula, inversion, tails, truncation, ties, zeros, guard | correct. Slopes are monotone in floating point, so the mode index is well defined. The integrability stops fire only for a slope of the wrong sign. Breakpoints at ±Inf (denormal u_i) are handled correctly | R |
| `line_draw_c` against quadrature | 399 random configurations (95 unbounded, 116 two-sided, 94 + 94 one-sided; with zero components, tied breakpoints, null directions, a breakpoint at 0, ends on breakpoints). I replayed the two uniforms in R and checked that U1 falls in the selected segment's range of the cumulative masses and that the conditional distribution function at the draw equals U2 or 1 − U2. Segment masses by `integrate`. **0 failures; worst error 7e-15.** Control: hook `wrong = 1` breaks the identity in 100 of 100 draws | C |
| RNG | `unif_rand` is reached only through Rcpp-attribute exports, whose wrappers hold an `RNGScope`. `line_draw_c` advances R's stream by exactly 2 uniforms (399 of 399); `line_sweep_c` by exactly 2q; `line_sweep_box_c` by 2 per direction drawn, none for a singleton. Results reproduce under `set.seed`. The input vector is not modified | R + C |
| `box_ipm`: Newton system | I re-derived the reduction from the full KKT system: W_υ = 4W₁W₂/(W₁+W₂), the right-hand side `ct`, the recovery of dt, dy, ds, the fixed coordinates. All match the code and the paper | R |
| `box_ipm`: start, thresholds, stall rule, best iterate, centring, step lengths | match the paper's paragraph "Initialization and stopping" | R |
| Box maps: determinism, clipping | no carried state; the reverse map starts from its own unbounded output. The only clips are of the map's output (B:288, E:53) and of the interior-point start. The state is never clipped in C++ | R + C |
| `pmala_box_move_sqrt` and `line_sweep_box_c` with infinite bounds | bit for bit equal to `pmala_move_sqrt` and `line_sweep_c` | C |
| `line_interval` | matches t₋, t₊ of the paper; correct for infinite bounds, zero components and a trend on its bound. A trend on its lower bound everywhere gave 10 singletons of 10; an infeasible trend stops | R + C |
| Boxed sweep stays in the box | 300 sweeps × 10 directions in a box of half-width ≤ 0.05: always inside, `n_round` = 0 | C |
| Memory safety | no out-of-bounds access for correct lengths; all work vectors are initialised before use; E checks its lengths | R |
| NaN handling | a NaN proposal gives a non-finite log α, which R rejects; the interior-point loop breaks on a non-finite merit value and returns its best iterate | R |
| Which exports are bound | `Rcpp::sourceCpp` exports only the functions of the file it is given, not of the files that file includes. So `pmala_move_sqrt` and `line_sweep_c` always come from the H01 library, and E adds only its three functions | C |

**Not verified.** Method 0 of B (the two-block ADMM, "comparison only") was read and its update is algebraically right, but I did not run it. I ran nothing above n = 2000 and nothing on NOTS, so compiler differences there are untested. The accuracy of stage 2 between λ = 1e4 and 1e6 is "not faulted", not "proved" (see R1).

## 4. Proposed tests for the ED's helpers

**T-K1. Box map against a feasible competitor (finding R1).** Cost: under 1 minute, one core (the n = 1000 scan took 21 s).
- Runs: n ∈ {200, 1000}, k = 2, λ ∈ {1e4, 1e5, 1e6, 3e6, 2e7, 1e8}, δ ∈ {0.1, 0.01}, κ = 3, ρ by the sampler's rule, 150 iterations. θ = sin(6t), r = θ + 0.2·noise, a = 1/(8·0.14·z) with z ~ Exp(rate 7). Upper bound = (the unbounded map, from the same function with infinite bounds) − 0.03 on indices 0.3n to 0.7n; no lower bound. Output: `pmala_box_move_sqrt(...)$p`, with `diag_fwd$outer == 1` asserted.
- Competitor: x + Nβ, N an orthonormal basis of the quadratics, β the minimiser of Σ a_i/2 (x + Nβ − r)² + Σ d_i/(2γ) (Nβ)² subject to x + Nβ ≤ upper, by a log-barrier Newton method in R (3 parameters). Feasibility of the competitor is asserted.
- Statistic: G = f(output) − f(competitor), f = Σ a/2 (b − r)² + Σ d/(2γ)(b − x)² + λ‖Db‖₁ + c/(2γ)‖D(b − x)‖².
- Pre-registered gate. Fixed kernel: G ≤ 0 in every cell, and max |output − competitor| ≤ 0.05. WRONG control, the current kernel: G > 1e4 in every cell with λ ≥ 3e6 (observed 5e4 to 2e7).
- After the fix: re-run the E30 suite. Identities (a1)–(a3) and the regression (r) must stay bit for bit; the exactness tests (b), (c) must pass again with their gates unchanged.

**T-K2. Line draws by replayed uniforms (permanent regression of `line_core`).** Cost: about 5 s.
- Runs: the 400 random configurations of section 3, fixed seed. For each, `set.seed(s)`, one `line_draw_c`, then `set.seed(s)` and `runif(3)`.
- Checks: U1 lies within 1e-7 of the selected segment's range of the normalised cumulative masses (computed by `integrate` on the piecewise-linear log density evaluated from its definition, not from breakpoint formulas); the mass to the left of the draw, divided by the segment's mass, equals U2 for a falling or flat bounded segment and for the left infinite tail, and 1 − U2 for a rising bounded segment and for the right infinite tail; the next `runif` equals the third replayed uniform.
- Pre-registered gate. Correct: 0 failures and worst error < 1e-6. WRONG control, hook `wrong = 1`: at least 90 of 100 draws fail. (Observed: 0 of 399, worst 7e-15; control 100 of 100.)

**T-K3. Impact of R1 on existing E30 output (no new sampling).** From stored chains: by cell and level, the acceptance rate of the sweeps with `ipm == 1` against those with `ipm == 0`, and the median λ_j. Expectation if R1 bites: acceptance near 0 on the first group where λ_j ≳ 3e6. This is a diagnostic, without a gate.

**T-K4. Rounding floor (finding R2, measurement only).** `(q_fwd − δ‖ξ‖²)/(2δ)` from `pmala_move_sqrt` at n ∈ {500, 2000}, λ ∈ {1e4, 2e7}, offsets {0, 100, 1e4}. No gate; it documents the table of R2 and would show the gain from centring y.

## 5. Scratch material

The check scripts are in the session scratchpad, which is not durable: `C:\Users\felip\AppData\Local\Temp\claude\a44cf644702ece85\3a059adc-19ab-4ae1-bd41-b81615c84b1f\scratchpad\` (`c1.R` square-root factor, ADMM, line draws, RNG; `c2.R` box identities and the rounding floor; `c3b.R` the certificate of R1; `c3c.R` the same with the ridge only on failure, built from the copy in `k2\`). The helpers should re-create T-K1 and T-K2 under `engineering/E32_Sampler_Check/tests/` from section 4. One build note: the three kernels must each be compiled from a folder of their own, with the other two on the include path; in one folder the linker reports duplicate symbols.
