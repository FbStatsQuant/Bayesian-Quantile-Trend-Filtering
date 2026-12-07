# λ in the JOINT sampler: the authoritative description for the paper (E30, 12-06)

The joint counterpart of `engineering/LAMBDA_SPEC_FOR_PAPER.md` (LS). Writing checks the paper's joint text against it. Read-only for everyone but E30.

**Sources:**
- `JF` = `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R`, the floored joint sampler (E30).
- `JK` = `engineering/E30_Joint/sampler/prox_box_sqrt.cpp`, the new box kernel.
- `H` = the harness individual sampler `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R` (sha256 0f6cc26d…). JF evaluates H's own definitions (JF:30–33), so every individual piece cited as H runs unchanged.
- `K` = the H01 kernel `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` (ce4cf22c…).
- `B` = `method/joint/prox_box_metric.cpp` (e42e541e…), the box solver.
- `J` = `method/joint/Joint_Sampler_PMALA_Augmented.R`, the old joint sampler: the published joint results and the comparator.
- Spec: `engineering/E30_Joint/DESIGN_SPEC.md` (v1.2).

Notation: levels τ_1 < … < τ_J, k = 2, r = 3, m = n − k − 1, ℓ_n = κ n^{5/2}, κ = 10⁻⁴.

## 1. Prior and target

| Item | Value | Code |
|---|---|---|
| Target | 1{θ_1 ≤ … ≤ θ_J} ∏_j π_j(θ_j, z_j, λ_j, σ_j \| y); each π_j is the individual harness model at τ_j | JF header; spec §1 |
| λ_j prior | the same law at every level, independent across levels. Under P2: Gamma(1, n⁻³) on [ℓ_n, ∞), with the same ℓ_n at every level | JF:186 (rate b₀n⁻³), JF:182–185 (floor) |
| Arm selection | any `harness_priors.R` entry, through `pr$args(n, k)`, exactly as the harness passes it. a₀, b₀ and κ are frozen across designs (R3) | `engineering/E30_Joint/joint_run.R` |
| Arms run now | P2 and P1 (validated); G and G5 (no floor; the baseline) | spec §3.5 |
| Ported but not validated | P3 and P4 (type 1, R2) | JF:262–268 |
| Refused | In the sampler: rough ≠ "none" (M1/M2 in the box, deferred by R2), p4eff, gamma_rate, prior_scale "sigma" (JF:174–176). P5 and P6 are refused by the runner, because their harness entries set rough = "m1" (`joint_run.R`). A direct sampler call with hyper "fixed" or "rp" and rough "none" runs, unvalidated (E32 R5) | JF:174–176; `joint_run.R` |
| σ_j | IG(0.1, 0.1), learned, or fixed per level | JF:280–283 |

## 2. Posterior treatment

- **λ_j conditional.** Exactly the individual one, Gamma(a₀ + m, b₀n⁻³ + ‖Dθ_j‖₁) on [ℓ_n, ∞). The ordering indicator does not enter it, because the indicator involves Θ only. σ_j does not enter it either (raw scale). The draw is H `rtgamma_lower` (JF:264).
- **Not collapsed.** λ_j is sampled, then interweaved (ASIS) inside the box (JF:270–277). The line draws integrate out z_j, not λ_j.

## 3. One sweep (JF:229–303)

Levels are visited j = 1, …, J. The box is B_j = [θ_{j−1} (this sweep), θ_{j+1} (previous sweep)], with ±∞ at the ends (JF:231–232). It is **held fixed for the whole of level j's update**. Within level j the order is H's:

1. **θ_j.**
   - Warm-up (t ≤ 200): the box-restricted conditional MAP, H `warm_prox` with the box bounds (JF:235–240).
   - After that: one P-MALA move in B_j with the **uncapped** square-root metric P = diag(w) + 3(λ_j²/2)DᵀD. The code is `pmala_box_sqrt_step` (JF:72–89) calling JK `pmala_box_move_sqrt` (JK:72–112).
   - T_B(x) is computed by the unbounded ADMM on the square-root system. If that output is feasible it is the solution; otherwise B's interior-point solver runs and its output is clipped to B_j. That clip acts on the proposal mean, never on the state (JK:32–54).
   - A proposal outside B_j is rejected (α = 0, no uniform consumed).
   - Ridge behaviour (E32, 12-07): the square-root factors (the proposal metric and the unbounded ADMM system) use no ridge at all. In the interior-point stage of T_B, each Newton system is factorised plainly first; a ridge of 10⁻¹² max(diag), multiplied by 100 up to six times, is added only if that factorisation fails. T_B never returns a point with a larger box objective than clip(T(x)). (The old joint sampler and the warm-up proximal step still use the frozen H01/B kernels, whose Cholesky always adds the 10⁻¹² ridge before the first attempt.)
   - One factor L serves the noise and both Hastings norms (JK:87–100).
2. **Collapsed line draws** (t > 200), at (λ_j, σ_j) with z_j integrated out: JK `line_sweep_box_c` (JK:125–150), called at JF:254–258.
   - The directions are H `line_basis`: null-space polynomials, then the smoothest DᵀD eigenvectors.
   - For each direction u, the t-interval comes from the **current** trend (JK:116–123).
   - hi < lo stops the run. hi = lo gives t = 0. A rounding violation gives t = 0 and is counted.
   - The kernel is H01 `line_core` truncated to [lo, hi].
3. **z_j**, redrawn immediately after the line draws (JF:260). The pair (line sweep, z_j refresh) preserves the joint conditional of (θ_j, z_j).
   - z_j has **no clamp**.
   - The overflow guard stops the run (JF:56–67).
4. **λ_j**: held at λ_j⁽⁰⁾ while t ≤ 200; after that, the truncated draw (JF:262–269).
   - Floor check after the draw.
5. **ASIS** (t > 200), floored and in the box: `asis_box_step_f` (JF:120–145), called at JF:270–277. Here p = P_qθ_j with q cycling 10, 20, 40 (cubic B-splines), and v = θ_j − p.
   - Slice target on η = log λ′: (a₀ + q − k − 1)η − b e^η − ‖e^η Dp + λ_j Dv‖₁ − ½Σ w_i(θ_i(η) − r_i)².
   - Range: the box interval in η, intersected with η ≥ log ℓ_n (JF:128).
   - λ′ = e^η is itself checked against ℓ_n (JF:131).
   - The rebuilt trend is checked against the box; it is never clipped (JF:133).
6. **σ_j** ~ IG, with the burn-in guard (JF:280–283).
7. **δ_j**: Robbins–Monro during burn-in only, then frozen (JF:284–287). A box rejection counts as α = 0.
8. **Line count, at t = burn**, per level: q_j = min(n − 4, max(4, ⌈1.1 n λ̃_j^{−1/3}⌉)). Here λ̃_j is the median λ_j over sweeps 200 + (burn − 200)/2 + 1, …, burn. The count is frozen after that (JF:299–303).

**Hard checks.** Ordering is checked after every trend submove and at the end of the level (JF:221–227, 290). The floor is checked after both penalty moves. A violation stops the run.

## 4. Initialisation (JF:203–214)

| Quantity | Start |
|---|---|
| θ_j⁽⁰⁾ | H `pilot_fit` at τ_j: the running median of y, plus the τ_j-quantile of its residuals. This is ordered in j by construction and asserted. |
| σ_j⁽⁰⁾ | the mean check loss of θ_j⁽⁰⁾ |
| z_j⁽⁰⁾ | drawn from z_j \| θ_j⁽⁰⁾, σ_j⁽⁰⁾, for j = 1 … J |
| λ_j⁽⁰⁾ | μ_c ℓ_n for chain c, μ = (1.01, 10, 100, 1000), the same at every level; clamped to ≥ 1.01ℓ_n |
| δ_j⁽⁰⁾ | 0.2 |

## 5. Settings of a production fit (`joint_run.R`)

- 30,000 sweeps, 10,000 burn-in, 4 chains.
- Warm-up: 200 sweeps, γ_w = 10⁴, λ held.
- ADMM: 150 iterations. κ_M = 3.
- Line count: 40 in burn-in, then the rule (c = 1.1), frozen.
- ASIS: on, q ∈ {10, 20, 40}.
- δ frozen after burn-in. z without the clamp.
- **z overflow guard: `z_guard = "stop"` in production as in validation** (HQ ruling, 12-06; `joint_run.R:52` hard-codes it). A guard hit (a non-finite or non-positive z, or a non-finite a_i) stops the fit. The `"log"` option (substitute a value and count it) changes the law when it fires, so it is **not approved**. It stays in `Joint_Sampler_Floored.R` as a disabled option that no runner sets.

## 6. Where the paper's joint text and the code differ (for Writing; E30 makes no paper edit)

Paper references are to `paper/sections/methodology.tex` (M) and `paper/sections/appendix_pmala.tex` (A), working tree of 12-06.

1. **Start.**
   - A:73 has θ_j⁽⁰⁾ = y + s_y{Φ⁻¹(τ_j) − median_h Φ⁻¹(τ_h)}1, with σ⁽⁰⁾ = 1 and z = σ.
   - The code uses the pilot-fit start (§4). This is LS §4 item 2 carried over.
2. **Interweaving subspace.**
   - M:263 has p_j = QQᵀθ_j, the null space of D.
   - The code uses the cubic-spline q-cycle with the spline-rank Jacobian (LS §4 item 4).
3. **Algorithm 2** (M:217–238) omits three things the code does:
   - the collapsed line draws;
   - the λ hold during the warm-up (the algorithm draws λ_j from sweep 1);
   - the end of δ adaptation at burn-in.
4. **Safeguard (i)** (A:79) states the z clamp [10⁻⁸, 10⁴]. The joint code has no clamp; its overflow guard stops the run instead.
5. **Step size** (A:77). The paper says δ adapts after burn-in; the code freezes it at burn-in.
6. **What already matches the paper:**
   - the target and the box (M:180–205);
   - the box P-MALA with no truncation constant (M:244–258);
   - rejection outside B_j;
   - the interweaving range ∩ floor (M:268; A:60–66), including "never clipped";
   - the truncated conditional;
   - per-level δ_j;
   - the IPM output clipped to B ("clipped to B and returned", A boxsolver).

## 7. Verification

The tests are `engineering/E30_Joint/tests/test_e30.R`; their results are in `engineering/E30_Joint/LOG.md`.
- J = 1 is bit-identical to H, and so is the box path with infinite bounds.
- The old-joint regression is bit-for-bit.
- The kernel laws were checked against quadrature.
- The chains were checked against exact references at J = 2 and J = 3.
- WRONG controls were run by one-step invariance.
- Non-crossing was checked at n = 200, J = 6.

## 8. Rerun rule for production fits (DRAFT, ED 12-06; finalised together with `JOINT_RESULT.md`, for paper §C.6)

Draft for HQ. It mirrors E31 SELECTION_SPEC §6.1 and VALIDATION_PLAN D1.

- **Unit:** one fit, meaning one (design, data seed). That covers all its chains and all six levels.
- **What counts as a failure:**
  - a validity stop: an order or floor violation, a z-guard hit, a line hi < lo, or a non-finite state;
  - or a convergence failure. Convergence uses the D1 statistics: split-R̂ ≤ 1.05 and bulk/tail ESS ≥ 400 for log λ, U, the log-likelihood, σ and the 41 traced θ coordinates, at every level.
  - The decision uses these diagnostics only, before any accuracy metric is read.
- **Response:** one rerun of the failing fit at twice the sweeps (60,000 with 20,000 burn-in), with the **same data seed and the same chain seeds**. It is never replaced by a new data seed, because swapping in fresh data selects the easy datasets and biases MSE.
  - A validity stop is a bug, not a mixing failure. It goes to the ED and HQ as type 2 before any rerun.
- **If it still fails:**
  - The fit is reported as "not converged" and kept, flagged, in the tables.
  - The table notes give, per cell, the number of extended fits and the number not converged.
  - Nothing is tuned and no fit is dropped silently.
  - HQ decides whether a cell with non-converged fits is reported.
- **What is reported:**
  - for each cell, the number of fits, extensions, non-converged fits and stops;
  - the rule itself, as one sentence in C.6.
