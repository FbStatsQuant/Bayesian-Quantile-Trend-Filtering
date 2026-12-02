# E-21 adviser proposal (fable): θ mixing under large λ

Adviser: fable. Date: 2026-12-01. Brief: `../BRIEF.md`. Everything I ran is in this folder (list in section 6).
All fits: Owls, same data and chain seeds as `e21_run.R`, so my baseline rows reproduce the README rows digit for digit.

## 0. Summary

- **Cause.** The curvature metric is P = diag(a) + c DᵀD with c = min(κλ²/2, **1e8**). The cap binds whenever λ > 8165, which is every E-21 arm. Once it binds, the metric is too weak on the rough directions by the factor ρ* = κλ²/(2·1e8), the single step δ shrinks by that same factor to keep acceptance at 0.5, and every direction the prior does not control is slowed by ρ*: the null space **and** the first ~30 smooth modes (n = 1000). ρ* is 4.6 in the fixed arm and 2.3e4 in the hier arms.
- **Fix U (keeps P-MALA, root cause).** Remove the cap. The cap exists because the Cholesky of the assembled P breaks down; factorising in square-root form (Givens on the stacked matrix [√a; √c·D]) does not. δ goes back to ≈ 0.06 at any λ and acceptance is flat in λ.
- **Fix L (extra exact block, no MH, no tuning).** Collapsed line draws: along a fixed smooth direction u, with z integrated out, the log conditional of the step length is concave and piecewise linear, so it is sampled exactly. Run it in Block 1c along the q = 40 smoothest directions (the 3 null directions are the first three). It extends to the joint sampler as it is: the box only truncates the step to an interval.
- **Result with L + U** (n = 1000, zero truth, 20k kept): hier (1,1,1000): null-space ESS 1/2/2 → 17k–19k, rest-of-θ ESS median (min) 30 (5) → 696 (263); fixed: 15/18/13 → 13k–16k, 23 (11) → 1912 (1173), Δ² ESS 101 → 7063. E-10 case: see section 3.3.
- **Candidate 1 alone is not enough.** It repairs only 3 directions. Modes 4–10 stay frozen (ESS 1–5), and raw θ-coordinate ESS then looks healthy (2724 / 1573) while the chain is not converged.
- **Side finding that matters to the E-21 decision.** With θ mixing, the hier-arm λ posterior at zero truth has median ≈ 1.4e7, 95% interval ≈ [1.5e6, 1.9e8] (three independent exact configurations agree). The README value 1.23e6 [5.9e5, 2.0e6] comes from a chain that had not converged. Hier-arm results from the capped sampler should not be used for decisions.

## 1. Diagnosis

### 1.1 The mechanism

Block 1 proposes θ* = T(θ) + √δ P^{-1/2} ξ with P = diag(a) + c DᵀD (`metric_dc`, sampler line 202):

    curv = list(d = a, c = min(kappa * lambda^2 / 2, 1e8))   # "cap keeps cond(P) < ~1e14 ..."

Take the directions u_j that diagonalise both parts, DᵀD u_j = μ_j A u_j with A = diag(a), u_jᵀ A u_j = 1, μ_1 = μ_2 = μ_3 = 0 (the quadratics), μ_j increasing (roughness). Along u_j:

- proposal noise variance: δ / p_j, with p_j = 1 + c μ_j;
- conditional posterior variance (the Gaussian surrogate the metric itself is built on, a Laplace increment having precision λ²/2): 1 / h_j, with h_j = 1 + (λ²/2) μ_j;
- so one step moves direction j by **ρ_j = δ h_j / p_j** posterior variances.

Uncapped (c = κλ²/2): ρ_j lies in [δ/κ, δ] for every j. One δ serves all directions, which is the point of the metric.

Capped (c = 1e8 < κλ²/2): on rough directions (c μ_j ≫ 1) ρ_j → δ λ²/(2·1e8) = δ ρ*/κ, with **ρ* = κλ²/(2·1e8)**. The rough directions are almost all of the n directions, so they set the acceptance rate, and the adaptation settles at δ ρ* ≈ δ₀, where δ₀ ≈ 0.055–0.06 is the step of the uncapped sampler. The smooth directions (c μ_j ≪ 1) are left with ρ_j ≈ δ = δ₀/ρ*. They are starved by the factor ρ*.

| run | λ (median) | ρ* | δ predicted = δ₀/ρ*, δ₀ ∈ [0.055, 0.064] | δ observed |
|---|---|---|---|---|
| fixed, capped (README row 1) | 1.76e4 | 4.65 | 1.2e-2 – 1.4e-2 | 1.19e-2 |
| hier (1,1,1000), capped (README row 2) | 1.23e6 | 2.27e4 | 2.4e-6 – 2.8e-6 | 2.75e-6 |
| hier, capped + line draws | 1.43e7 | 3.07e6 | 1.8e-8 – 2.1e-8 | 1.61e-8 |
| hier, uncapped | 1.38e7 | 1 | 0.055 – 0.064 | 5.98e-2 |
| hier, uncapped + line draws | 1.39e7 | 1 | same | 5.93e-2 |
| fixed, uncapped + line draws | 1.80e4 | 1 | same | 5.72e-2 |

README row 3, hier (1,1,1), I did not rerun: δ = 2.0e-6 at λ = 1.23e6 gives δ ρ* = 0.045, the same mechanism.

### 1.2 Which directions are starved

Evaluated at the final state of the hier baseline fit (λ = 1.28e6, σ = 0.1025, a_i median 18, mean 108, δ = 2.75e-6; `out/eigen2_base_hier.txt`; μ_j from the singular values of D A^{-1/2}):

| mode j | prior / data precision, (λ²/2) μ_j | ρ_j, capped | sweeps for the accepted steps to add up to one posterior variance (2/ρ_j) | h_j / p_j, uncapped |
|---|---|---|---|---|
| 1–3 (null) | 0 | 2.75e-6 | 727,000 | 1.00 |
| 5 | 0.007 | 2.77e-6 | 722,000 | 0.99 |
| 8 | 0.49 | 4.1e-6 | 489,000 | 0.60 |
| 10 | 2.5 | 9.7e-6 | 207,000 | 0.41 |
| 12 | 10 | 3.1e-5 | 65,400 | 0.36 |
| 15 | 54 | 1.5e-4 | 13,400 | 0.34 |
| 20 | 374 | 9.9e-4 | 2,030 | 0.33 |
| 25 | 1.6e3 | 3.6e-3 | 553 | 0.33 |
| 30 | 6.1e3 | 9.6e-3 | 209 | 0.33 |
| 40 | 3.9e4 | 1.85e-2 | 108 | 0.33 |
| ≥ 60 | ≥ 5.6e5 | 2.2e-2 | 90 | 0.33 |

- 8 directions are data-dominated (prior/data < 1, the null space included), 11 have prior/data < 10.
- ρ_j is below 1% / 10% / 50% of the rough-direction value for 15 / 22 / 31 directions.
- The capped metric is matched to the curvature only beyond mode **j_c = 32** (where 1e8·μ_j = 1). j_c does not depend on λ. It grows with n: 32 at n = 1000, 53 at n = 2000 (measured, `out/eigen2_e10_base_c1.txt`), about 105 at n = 4000 (extrapolated ∝ n).
- Those 31 directions carry 99.99% of the conditional posterior variance of θ under the surrogate (null space 28%, modes 4–8 56%, modes 9–31 16%). That is why "rest of θ" has ESS 5–30 although 97% of the directions move at the normal rate.

So the question "which directions does a single δ starve" has the answer: all directions smoother than j_c, by the factor ρ* for the data-dominated ones, tapering to 1 at j_c. The null space is only the first three of them.

Other states, same analysis: fixed arm (λ = 1.88e4, ρ* = 5.3): ρ_j from 1.19e-2 (smooth) to 2.11e-2 (rough), 28 data-dominated directions, a mild version of the same thing. E-10 baseline (n = 2000, λ = 5.35e4, ρ* = 43): ρ_j from 7.85e-4 to 1.12e-2, 34 data-dominated directions, 49 with prior/data < 10.

### 1.3 What the chains show, mode by mode

ESS per 20k kept draws of the mode coordinates u_jᵀθ (modes = smoothest directions of DᵀD, 1–3 = null space), n = 1000, zero truth:

| modes | fixed, baseline | hier, baseline | hier, Candidate 1 | hier, U (uncapped) | hier, L (cap kept) | hier, L + U | fixed, L + U |
|---|---|---|---|---|---|---|---|
| 1–3 (null) | 13–18 | 1–2 | 2853–3294 | 39–48 | 18.6k–19.3k | 17.0k–19.3k | 12.7k–16.1k |
| 4–10 | 9–25 | 2–52 | 1–69 | 34–69 | 308–1973 | 330–3264 | 10.9k–15.2k |
| 11–40 | 14–54 | 12–197 | 21–196 | 44–122 | 256–746 | 403–1044 | 371–12.6k |
| 41–80 | 34–65 | 40–75 | 42–74 | 37–102 | 86–197 | 104–271 | 42–92 |
| 200 / 400 / 800 | 41 / 71 / 63 | 47 / 82 / 50 | 52 / 63 / 63 | 87 / 77 / 53 | 114 / 129 / 140 | 131 / 181 / 142 | 54 / 62 / 52 |
| δ | 1.19e-2 | 2.75e-6 | 3.38e-6 | 5.98e-2 | 1.61e-8 | 5.93e-2 | 5.72e-2 |

Full tables by mode (ESS, sd, move per sweep): `out/summary.txt`.

Reading it:

- **Baseline, hier.** Modes 1–8 have ESS 1–7. Each stays within a band of 0.005–0.015 around one value for the whole run, against a true posterior sd of 0.05–0.21: the chain is frozen there, as the table in 1.2 predicts.
- **Baseline, fixed.** Same mechanism with ρ* = 4.65: ESS 9–25 on modes 1–25, 30–70 beyond.
- **Candidate 1, hier.** Null space repaired (ESS ≈ 3000), modes 5–10 still frozen (ESS 1–10, spread 0.006–0.015 against 0.02–0.13).
- **Uncapped metric alone, hier.** ESS 34–104 on every mode from 1 to 800, and acceptance 0.48–0.52 in every λ decile: no direction is starved any more. P-MALA at δ ≈ 0.06 is uniformly slow rather than selectively frozen.
- **Line draws.** Modes 1–40 jump to 300–19,000.

### 1.4 Second effect: the coupling with z

For a direction the prior does not control, the conditional given z is narrower than the marginal (null-space coordinates: conditional sd 0.10 given z, posterior sd 0.21). Two consequences, both visible in the numbers:

- An exact draw **given z** (Candidate 1) is still autocorrelated through z: lag-one correlation ≈ 1 − (0.10/0.21)² ≈ 0.75, integrated autocorrelation time ≈ 7. Observed: ESS 2853–3294 of 20,000, i.e. 6.1–7.0.
- The same factor multiplies the P-MALA cost. Given z, a starved direction needs about 8/δ sweeps per independent draw at acceptance 0.5 (an AR(1) with coefficient 1 − δ/2, accepted half the time): 670 sweeps in the fixed arm, 2.9 million in the hier arm. Observed in the fixed arm: 1100–1500 sweeps (ESS 13–18).

Integrating z out in the extra block removes this factor: the collapsed line draws give null-space ESS 17k–19k of 20k.

### 1.5 Consequences beyond ESS

1. **The hier-arm λ posterior in the README is an artefact.** λ | θ depends on ‖Dθ‖₁, and with the smooth modes frozen at their warm-up values ‖Dθ‖₁ cannot shrink. Three exact configurations that do move θ agree with each other and disagree with the baseline:

   | run (hier (1,1,1000), n = 1000, zero truth) | λ median | λ 2.5% | λ 97.5% | log λ ESS |
   |---|---|---|---|---|
   | baseline, capped | 1.23e6 | 5.9e5 | 2.0e6 | 444 |
   | Candidate 1, capped | 1.31e6 | 5.5e5 | 2.2e6 | 246 |
   | uncapped | 1.38e7 | 3.5e6 | 8.9e7 | 18 |
   | capped + line draws (q = 40) | 1.43e7 | 1.8e6 | 3.3e8 | 128 |
   | uncapped + line draws (q = 40) | 1.39e7 | 1.5e6 | 1.9e8 | 138 |

   So does the posterior mean of the Δ² functional: 5.2e-4 (baseline) against 2.1e-4 – 2.4e-4.
   The brief's remark "under hier the null-space posterior sd is about 15× smaller than under fixed" is the same artefact: the true sd is 0.20–0.21 in both arms.
2. **Raw θ-coordinate ESS is not a safe health check.** With Candidate 1 on, θ-coordinate ESS is 2724 median / 1573 min while modes 5–8 have ESS 1–5: the well-mixed null space dominates each coordinate's variance and hides the frozen part. Use mode-wise ESS (first 40 modes) and the ESS of θ minus its null-space projection.
3. **With the cap, one δ cannot serve a wide λ posterior.** The right δ is ∝ 1/λ². In the capped + line-draw run acceptance by λ decile runs from 0.98 (λ ≈ 2e6) to 0.08, 0.01 and 0.00 in the top three deciles (λ ≥ 3e7): P-MALA is switched off for 30% of the sweeps while the average reads 0.49. Uncapped: 0.49–0.52 in every decile.

### 1.6 What I did not find

- ASIS is not a cause. It moves λ together with the scale of the rough part; with the cap removed all modes mix at one common rate and acceptance is flat in λ.
- No sign of a separate conditioning problem between the near-kink set of Dθ and the smooth complement: with the cap removed, ESS is flat across modes 1–800 (34–104). A position-dependent metric is not needed.

Both statements rest on the uncapped runs at n = 1000, zero truth, and on the E-10 case; I did not test them with strongly kinked truths.

## 2. Candidates

### 2.1 Fixes that keep P-MALA (ranked)

#### L. Collapsed exact line draws along smooth directions (rank 1: this is what delivers the gain)

*What.* Integrate z out. Given (λ, σ) the density of θ is

    π(θ) ∝ exp{ −(1/σ) Σ_i ρ_τ(y_i − θ_i) − λ ‖Dθ‖₁ }.

For a fixed direction u, write e = y − θ, d = Dθ, w = Du. Along θ + t u,

    log f(t) = −(1/σ) Σ_i ρ_τ(e_i − t u_i) − λ Σ_j |d_j + t w_j| + const

is concave and piecewise linear in t: breakpoints at e_i/u_i (slope drops by |u_i|/σ) and at −d_j/w_j (slope drops by 2λ|w_j|); slope at −∞ equal to Σ_i |u_i|(τ if u_i > 0, else 1 − τ)/σ + λ Σ_j |w_j| > 0, and negative at +∞. So f is piecewise exponential with at most n + m pieces. Draw: sort the breakpoints, accumulate the slopes, compute the mass of each piece in closed form, pick a piece, invert inside it. Two uniforms per draw.

Block 1c = one systematic scan over q fixed directions. I used the q = 40 smoothest directions of DᵀD, the first three being the orthonormal quadratics (w = 0 there, so only the n data breakpoints).

*Exactness.* Each draw is a Gibbs draw from the conditional of the z-marginalised posterior, so it leaves π(θ, λ, σ | y) invariant. After the scan the stored z no longer matches θ, and Block 2 redraws z | θ, σ from its full conditional, which restores the joint. The one requirement is the **order: Block 1 (uses z) → Block 1c (ignores z) → Block 2 (redraws z), with nothing that reads z in between.** That is where Block 1c already sits. The directions must be fixed in advance (they may depend on n and k, not on the state). No accept/reject step, no step size, no tuning constant; q and the direction family are structural choices like the ASIS q grid.

*Cost.* One sort of ≤ 2n numbers per direction: O(q n log n) per sweep. Measured in C++ (`line_fable.cpp`): 0.22 ms per draw at n = 1000, 0.47 ms at n = 2000, so q = 40 costs 8.3–9.0 ms and 18.8–19.0 ms per sweep, about 40% on top of the present sweep. The first prototype in R was ten times slower; it must be compiled.

*Effect.* Null space: ESS 17k–19k of 20k (independent draws, no z factor). Modes 4–40: 300–3300 (hier), 4500–15,000 (fixed). Rest-of-θ: 30 (5) → 696 (263) (hier), 23 (11) → 1912 (1173) (fixed).

*Joint sampler.* Extends without change of form. For level j with box [ℓ, u], θ_j + t·u stays in the box iff t lies in an interval [t_lo, t_hi] computed in O(n); the draw is the same piecewise exponential truncated to that interval (test L3). A second family is available there and has no truncation at all: shift **all levels together** along u. The ordering is preserved for every t, and the log density is a sum of J concave piecewise-linear functions, so it is the same draw with J(n + m) breakpoints. (Argued; not run on the joint sampler.)

*Verified numerically.* L0–L3 (section 3.1), each with a wrong variant that fails; the fits above.

#### U. Uncapped curvature metric, factorised in square-root form (rank 2: removes the root cause; free at run time)

*What.* c = κλ²/2 with no cap. The factor L of P = LLᵀ is computed as the triangular factor of the stacked matrix [diag(√a); √c·D] by Givens rotations, row by row, in band form (bandwidth k + 1, O(n(k+1)²)), never forming P. The same routine factorises the ADMM system. The Hastings quadratic forms are computed as ‖Lᵀv‖² with the L that produced the noise. No ridge.

*Why the cap was there, and why this removes the need.* Cholesky of the assembled P loses the small a_i under rounding of size ε·c·‖DᵀD‖ (ε·64c). At c ≳ 1e12 that exceeds a_i and the factorisation fails or returns a wrong metric on the smooth directions. The Givens form works on √a and √c·D, so its error is relative to √cond(P), not cond(P).

*Exactness.* P depends on (z, λ, σ) only, not on θ, so the proposal N(T(θ), δP⁻¹) and its reverse use the same metric and the usual P-MALA ratio applies unchanged (appendix_pmala.tex). T may be any deterministic map of θ, which covers the fixed ADMM budget. Computing the two quadratic forms with the computed factor makes the ratio exact for the proposal actually made, whatever the rounding in L. There is no new accept/reject step and no new constant: one constant (1e8) is removed.

*Cost.* One banded Givens factorisation replaces one banded Cholesky, twice per sweep, next to 300 banded solves. Measured: 15.2–15.4 ms per move with the branch kernel, 14.8–15.5 ms with the square-root kernel (n = 1000); 31.0 against 30.5–31.0 ms at n = 2000. No measurable cost.

*Effect.* δ ≈ 0.06 at every λ; ρ_j within a factor κ for all j; acceptance flat across λ deciles. Alone it lifts the frozen modes to the common P-MALA rate (ESS 34–104 per 20k), which is correct but still slow, hence L.

*Joint sampler.* Extends: `prox_box_metric.cpp` includes the individual kernel, the metric is the same, and the box does not enter the factorisation of P. The interior-point branch factorises systems of the same type and needs the same square-root routine; I did not examine that code.

*Verified numerically.* K1–K5 (section 3.1); 30k-sweep runs at λ up to 1.9e8 without a failure; δ, acceptance and mode-wise ESS as above. The branch kernel with the cap simply removed crashed in a 30k run ("banded Cholesky (metric P): matrix not positive definite").

#### C. Candidate 1: Gaussian null-space draw given z (rank 3; superseded by L)

Exact (the branch's test 8 passes, also with my kernel). It repairs 3 directions out of about 30, is limited by the z coupling (ESS ≈ 3000 against ≈ 18,000 for the collapsed draw of the same 3 directions), and under the box it becomes a 3-d Gaussian truncated to a polytope, which is not directly samplable (it would have to be split into three 1-d truncated normal draws). L covers the same directions with a draw that stays one-dimensional and exact under the box. Keep the code and its test; do not switch it on together with L.

#### D. Considered and not recommended

| idea | why not |
|---|---|
| Rescale the metric by a scalar, or a "relative" cap | Same eigen-structure as the capped metric: one δ still cannot serve smooth and rough directions. |
| Keep the assembled Cholesky, add ridge retries | The breakdown is rounding in the assembled P; a ridge large enough to factorise changes the metric on exactly the smooth directions. |
| Keep the cap and rely on L alone | Works at n = 1000 with q = 40 (table 1.3). But the capped metric is matched only beyond mode j_c ≈ (n/π)(ā/1e8)^{1/6}, which grows with n (≈ 30 at 1000, 60 at 2000, 115 at 4000), so q must grow with n; and P-MALA stalls in the upper λ deciles (1.5, item 3). @@E10CAP@@ |
| Direction-dependent δ (two step sizes) | It is a second tuned constant, and the uncapped metric already gives the right relative scaling. |
| Position-dependent metric (using the current kink set) | Needs the log-determinant and a second factorisation in the ratio, breaks the shared-factor prox, and 1.6 shows no need. |
| Exact Gaussian block given the sign pattern of Dθ | A Gaussian truncated to a polyhedral cone: not directly samplable beyond one dimension. The one-dimensional version is L. |
| ASIS extended to the null space | The prior is flat there, so there is no λ-dependence to interweave. The missing interweaving is with z, and L does that by collapsing. |
| `block_step` (spline-subspace MALA) | It has its own step size: a new tuned MH step, ruled out by the brief. |
| Line draws along single B-spline coefficients | Cheaper (local support) but the coefficients are strongly coupled by the penalty, so the Gibbs scan mixes slowly. Not tested. |
| More P-MALA steps per sweep (K > 1) | Linear cost for linear gain; does nothing about ρ*. |

### 2.2 Last resort: replacing the θ sampler

Not recommended. L + U remove the problem inside P-MALA, so the evidence does not call for a replacement. For the record, the only replacement I would consider:

**R1. Scale-mixture Gibbs with a banded Gaussian draw of θ.** Write each Laplace increment as a normal scale mixture (ω_j), so θ | z, ω, σ ~ N with banded precision A + DᵀΩ⁻¹D, drawn by one banded factorisation and two solves; ω_j | θ is inverse Gaussian. All blocks conjugate, no MH. Cost per sweep below the current θ step (one factorisation against 300 ADMM solves). It needs the same square-root factorisation (Ω⁻¹ ~ λ² ~ 1e14).

- *Why it is a last resort.* (i) In the joint sampler θ_j | rest is a banded Gaussian truncated to a box, which is not directly samplable; it would need a coordinate or line scan (slow at large λ) or an exact-bounce HMC, which is more complex than the present step. (ii) θ is then coupled to two augmentations (z and ω); the ω coupling on the smooth directions at large λ is the well-known slow direction of Bayesian-lasso samplers. I have not tested it.
- *Evidence plan the owner asked for.* Head-to-head against L + U on: the three Owls diagnostic cells; the E-10 case (2 chains, split R-hat); one joint-sampler case (J = 3 levels, n = 1000). Report ESS per second for Δ², the null space, the worst θ coordinate and the worst of modes 1–40; wall time per sweep; exact-reference tests in the style of 4b/6/7 with a wrong variant each (wrong ω conditional; truncated draw ignoring the box). The bar to beat is the L + U column of section 3.2.
- *Cost.* About 2–3 Engineering days for the individual sampler and tests. The joint version has an open design problem (the truncated draw), so no estimate.

A pure line-draw sampler (no P-MALA, a full basis of n directions per sweep) costs O(n² log n) per sweep and is not a candidate.

## 3. Test plan

### 3.1 Exact-reference unit tests (all written and run; scripts in this folder)

Pass rule as in `run_tests`: correct variant within 4 Monte-Carlo standard errors of the exact reference on every mean and sd; wrong variant beyond 8 on at least one. The two numbers per cell are max |mean z| / max |sd z|. Line-draw tests were run twice, with the R reference implementation (`line_draw`, `out/unit_tests.log`) and with the C++ one used in the fits (`line_draw_c`, `out/unit_tests_cpp.log`).

| test | what is checked | exact reference | correct variant | wrong variant (must fail) |
|---|---|---|---|---|
| L0 | one C++ scan = the R loop over single C++ draws, draw for draw | identity | max difference 1.6e-13 | – |
| L1 | line draws alone on the collapsed target, n = 3, k = 0, τ = 0.3 | lattice integration, h = 0.04 | R 0.81 / 0.94; C++ 0.77 / 0.31 | prior slope drop λ\|w\| instead of 2λ\|w\|: R 42.8 / 43.8; C++ 43.2 / 41.4 |
| L1b | same with a null space: n = 4, k = 1 | importance sampling (ESS 352k) | R 2.80 / 1.15; C++ 1.14 / 1.00 | same wrong slope: R 26.9 / 28.9; C++ 23.9 / 26.4 |
| L2 | the whole sweep: P-MALA → line draws → z → λ → ASIS, n = 4 | importance sampling of the (z, λ)-marginalised target (ESS 72.5k) | R 1.25 / 1.03, E λ z 0.49; C++ 1.86 / 2.20, E λ z 0.19 | wrong order (line draws before P-MALA, which then reads a stale z): E λ z 10.2 (R), 12.1 (C++) |
| L3 | truncated line draws (box on θ), n = 3 | midpoint grid on the box | R 1.80 / 1.72; C++ 1.48 / 1.08 | truncation interval too wide: R 131 / 89; C++ 126 / 114 |
| K1 | square-root factor = Cholesky factor, n = 200, c = 50 | LLᵀ = P | 6e-16 relative | – |
| K2 | square-root kernel = branch `pmala_move` on the test-5 problem | branch kernel | T, proposal, T*: 1.2e-8 (the branch ridge); noise norm: 1e-14 | – |
| K3 | conditioning: n = 1000, c = 1.5e8 … 1.5e16; QᵀPQ on the null space recovered from the factor | QᵀAQ | 1.7e-13 … 5.7e-9 relative | Cholesky of the assembled P: 5.9e-9, 3.0e-5, 5.6e-4, 2.5e-3, 1.1 at λ = 1e4, 1e6, 3e6, 1e7, 1e8 |
| K4 | the branch's `run_tests()` with the kernel swapped | grid / importance-sampling references of tests 4a, 4b, 4c, 6, 6b, 6d, 7, 8 | all pass | (only test 5's 1e-10 bit-identity bound trips: 1.2e-8, the ridge) |
| K5 | uncapped metric where the cap binds: n = 5, k = 2, λ = 2e4, c = 6e8 | null-space part integrated in closed form, Dθ on a 2-d grid | θ 1.59 / 2.56; λDθ 0.24 / 0.76 | Hastings norms taken from the capped metric while the proposal uses the uncapped one: λDθ sd z 94.7 (sd ratio 0.61) |

Logs: `out/unit_tests.log`, `out/unit_tests_cpp.log`, `out/kernel_tests.log`, `out/kernel_tests2.log`.

Missing, for Engineering to add: an exact-reference test of the common-shift draw in the joint sampler (section 3.4, item 5).

### 3.2 Before / after on the Owls diagnostic cells

n = 1000, zero truth, τ = 0.5, seed 1, 30k sweeps / 10k burn, ESS per 20k kept (coda). "Rest of θ" = θ minus its null-space projection at 50 coordinates, median (min). Baseline rows reproduce the README.

| arm | sampler | λ median | δ | null-space ESS | modes 4–10 ESS | rest-of-θ ESS | θ-coordinate ESS | ‖Dθ‖₁ ESS | Δ² ESS | log λ ESS |
|---|---|---|---|---|---|---|---|---|---|---|
| fixed | baseline | 1.76e4 | 1.19e-2 | 15 / 18 / 13 | 9–25 | 23 (11) | 22 (11) | 575 | 101 | 570 |
| fixed | **L + U** | 1.80e4 | 5.72e-2 | 13373 / 16130 / 12671 | 10.9k–15.2k | 1912 (1173) | 2207 (1239) | 1547 | 7063 | 1584 |
| hier (1,1,1000) | baseline | 1.23e6 | 2.75e-6 | 1 / 2 / 2 | 2–52 | 30 (5) | 29 (3) | 516 | 13 | 444 |
| hier (1,1,1000) | Candidate 1 | 1.31e6 | 3.38e-6 | 2853 / 3294 / 3107 | 1–69 | 62 (7) | 2724 (1573) | 419 | 4495 | 246 |
| hier (1,1,1000) | U only | 1.38e7 | 5.98e-2 | 44 / 39 / 48 | 34–69 | 50 (39) | 44 (39) | 40 | 65 | 18 |
| hier (1,1,1000) | L only (cap kept) | 1.43e7 | 1.61e-8 | 18633 / 19270 / 18930 | 308–1973 | 805 (391) | 2605 (1143) | 234 | 1442 | 128 |
| hier (1,1,1000) | **L + U** | 1.39e7 | 5.93e-2 | 16961 / 19271 / 18521 | 330–3264 | 696 (263) | 2733 (749) | 216 | 807 | 138 |

Not run by me: hier (1,1,1) and the fixed-arm ablations (U only, L only, Candidate 1). @@FIXEDB@@

Three cautions on reading the hier rows:

- The baseline and Candidate 1 rows describe a chain stuck near λ ≈ 1.2e6. Their ‖Dθ‖₁, Δ² and log λ ESS are not comparable with the rows below them, which sample a different (the correct, much wider) λ distribution.
- After the fix the slowest quantity in the hier arm is **log λ (ESS 138 per 20k)**. The λ posterior now spans two orders of magnitude and its moves are the ASIS step's. This is not a θ problem, but it should be watched with two chains before hier results are used.
- "U only" has log λ ESS 18. Its mode variances for modes 6–12 are below those of L + U (z = −2.9 to −5.6, `out/compare.txt`), which I read as that chain not yet having visited the low-λ part of the posterior (its 2.5% λ quantile is 3.5e6 against 1.5e6–1.8e6). I cannot exclude from this run alone that something else contributes; K5 and the fixed-arm agreement below are the exactness evidence for U.

**Agreement between samplers** (`out/compare.txt`; z-scores on E log λ, the means of modes 1–12 and six second moments, 19 quantities): L-only against L + U in the hier arm, max |z| 2.9; baseline against L + U in the fixed arm, max |z| 2.7 (the baseline's own standard errors rest on ESS 10–25, so this is a weak check); hier baseline against L + U, max |z| 81, i.e. the baseline is not sampling the posterior.

**Cost** (one process, `out/timing.txt`; the fits themselves ran while the machine load varied between 45 and 80, so their wall times are noisy):

| piece | n = 1000 | n = 2000 |
|---|---|---|
| P-MALA move, branch kernel | 15.2–15.4 ms | 31.0 ms |
| P-MALA move, square-root kernel (U) | 14.8–15.5 ms | 30.5–31.0 ms |
| line scan, q = 40 (L) | 8.3–9.0 ms (0.22 ms per draw) | 18.8–19.0 ms (0.47 ms per draw) |
| line scan, the 3 null directions only | 0.40 ms | 0.85 ms |
| Candidate 1 | 0.09 ms | 0.15 ms |
| whole baseline sweep in the fits | 20.2–21.6 ms | 41–53 ms |

So U is free, and L with q = 40 adds about 40% to the sweep.

**ESS per second**, with each fit's own wall time (conservative for L + U, which ran under the heavier load; 606 / 1384 s fixed, 648 / 1317 s hier):

| arm | sampler | Δ² | null space (worst of 3) | worst θ coordinate | worst rest-of-θ coordinate |
|---|---|---|---|---|---|
| fixed | baseline | 0.17 | 0.021 | 0.018 | 0.018 |
| fixed | L + U | 5.1 | 9.2 | 0.90 | 0.85 |
| hier | baseline (not converged) | 0.020 | 0.002 | 0.005 | 0.008 |
| hier | L + U | 0.61 | 12.9 | 0.57 | 0.20 |

### 3.3 The E-10 case

My reconstruction of the case from the brief: `simulate_data(1, 2000, 0.5, "VS", "Normal")`, λ ~ Gamma(1, 1e-5), the E-21 runner's sampler settings, 2 chains (chain seeds as in `e21_run.R`), 20k sweeps / 8k burn, so 12k kept per chain. Engineering should repeat it with the E-10 runner's exact settings. Split R-hat uses 2 chains × 2 halves. `out/e10_summary.txt`.

| | baseline | L + U, q = 40 |
|---|---|---|
| λ median, chain 1 / 2 | 5.82e4 / 5.95e4 | 6.78e4 / 6.91e4 |
| δ | 7.85e-4 / 6.16e-4 | 3.73e-2 / 3.72e-2 |
| θ split R-hat over all 2000 coordinates: median / 90% / max | 1.71 / 3.25 / **4.98** | 1.002 / 1.006 / **1.015** |
| share of coordinates with R-hat > 1.1 | 98.3% | 0% |
| split R-hat of mode coordinates: null space | 3.15 / 1.57 / 4.08 | 1.00 / 1.00 / 1.00 |
| … modes 4–10 (max), modes 11–40 (max) | 3.07, 5.06 | 1.00, 1.04 |
| split R-hat: log λ / ‖Dθ‖₁ / Δ² / σ | 1.085 / 1.084 / 1.164 / 1.001 | 1.002 / 1.002 / 1.000 / 1.000 |
| gap between the two chains' estimates, in band half-widths: median / max | 0.91 / 3.85 | 0.03 / 0.15 |
| ESS, two chains summed: null space | 12 / 8 / 10 | 18060 / 14386 / 15376 |
| … modes 4–10 | 4–207 | 13.5k–16.6k |
| … θ coordinates, median (min), per chain | 11 (2), 13 (2) | 1026 (444), 1085 (435) |
| … rest of θ, median (min), per chain | 12 (3), 14 (2) | 925 (418), 960 (372) |
| … Δ² / ‖Dθ‖₁ / log λ | 122 / 215 / 243 | 2856 / 434 / 444 |
| MSE of the posterior mean against the truth, chain 1 / 2 | 2.69e-3 / 2.96e-3 | 1.656e-3 / 1.646e-3 |
| wall time per chain (s) | 1058 / 815 | 1674 / 1084 |
| ESS per second, chain 2: Δ² / worst null / worst θ | 0.11 / 0.005 / 0.002 | 1.33 / 6.0 / 0.40 |

- The baseline reproduces the E-10 symptom: R-hat far above 1.1 and chains that differ by smooth, low-frequency gaps of up to 3.9 band half-widths. Its δ is again the predicted one: ρ* = 51 at λ = 5.8e4, δ₀/ρ* = 3.7e-2/51 = 7.3e-4, observed 7.9e-4 and 6.2e-4.
- L + U meets the E-10 success rule (STATUS.md: θ R-hat max ≤ 1.1, chain gap max ≤ 1, MSE no worse): 1.015, 0.15, and the MSE drops by 40%.
- **What is left.** Modes beyond q = 40 are sampled by P-MALA only, at its own rate: ESS 15–50 per 12k kept for modes 41–80 (baseline: 4–32). At n = 2000 and λ ≈ 7e4 these modes are not negligible (49 directions have prior/data < 10; mode 50 has posterior sd 0.047 against 0.34 for the null space). @@Q80@@

### 3.4 What Engineering should run after implementing

1. `run_tests` with the switches off: bit-identical to today (the new code must not be reached).
2. `run_tests` with the square-root kernel on: all exact-reference tests; test 5's bit-identity bound (1e-10) must be loosened to 1e-6 for that kernel, because the branch `band_chol_ridge` always adds a 1e-12·max-diagonal ridge on its first attempt and the square-root kernel does not (the two proximal maps differ by 1.2e-8 on the test-5 problem).
3. L0–L3 and K1–K5 ported into `run_tests` (as tests 10–12, say), wrong variants included.
4. Grid `diag` (three arms) and the E-10 case, before/after, with these health metrics: mode-wise ESS for modes 1–40, ESS of θ minus its null-space projection (median and min over 50 coordinates), Δ², ‖Dθ‖₁, log λ, acceptance by λ decile, wall time. Two chains and split R-hat for every cell, not only E-10: in the hier arms log λ is now the slowest quantity.
5. One joint-sampler cell (J = 3, n = 1000) with the truncated line draw and the common-shift draw, plus an exact-reference test of the common-shift draw (n = 3, J = 2, grid).

## 4. Recommendation

@@REC@@

## 5. Verified numerically / argued only

@@VERIFIED@@

## 6. Files in this folder

@@FILES@@
