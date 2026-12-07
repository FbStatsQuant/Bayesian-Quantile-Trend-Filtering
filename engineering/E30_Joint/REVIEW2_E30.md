# E30 review 2: the floored joint sampler (independent code review, 12-07)

**Reviewer:** Fable 5.2, review sub-agent of the ED. **Status: FINAL.** Read-only review; no code was changed.

**Files read:**

| Tag | File |
|---|---|
| JF | `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R` |
| JK | `engineering/E30_Joint/sampler/prox_box_sqrt.cpp` |
| B | `method/joint/prox_box_metric.cpp` |
| K | `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` (the H01 kernel) |
| RUN | `engineering/E30_Joint/joint_run.R` |
| H | `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R` (the reused pieces only) |

Also read: `DESIGN_SPEC.md` v1.3, `JOINT_LAMBDA_SPEC.md`, `VALIDATION_PLAN.md`, `E30_LEAD_BRIEF.md` §0/§0b, the paper's joint section and appendix, `LOG.md`, the header of `tests/test_e30.R` and the gate files in `tests/results/`.

**Not read:** any `REVIEW_*` file. I read `probe/MIXING_PROBE.md` only after my findings were drafted; it has no results yet.

## 1. Verdict

**works-with-fixes.**

- **No CORRECTNESS finding.** Every retained-phase move I traced leaves the stated target invariant (§3).
- **Two ROBUSTNESS findings should be closed before a run at large λ or large n** (R1, R3), and **one before the convergence gate is trusted for the rough part of the trends** (R2).
- The other items are minor.

**What I ran:** two base-R checks, each under 20 s, single core (§5). **What I did not run:** the compiled kernels. My one compile attempt of a scratch copy took over 2 minutes on the loaded PC and failed at link, so I stopped there. R1 is therefore from the code, not measured.

## 2. HQ's question (answered to the ED on 12-07)

**Does the boxed P-MALA draw the noise and evaluate both Hastings norms with the same metric factor, including in σ spikes and on any Cholesky retry or ridge path? Yes, in production.**

- One factor `Mc = band_sqrt_factor(d, c)` is built once per move (JK:87). Here d = a = 1/(t₂σ_j z) and c = 3λ_j²/2 with no cap (JF:75–77).
- The same `Mc` gives the noise L⁻ᵀξ (JK:89) and both norms ‖Lᵀv‖² (JK:93–98; q_fwd at JK:101, q_rev at JK:107).
- The factor is the Givens square-root form (K:123–149). It has no Cholesky retry and no ridge. A σ spike or a huge weight only changes the entries of that one L. A non-finite weight stops the run (JK:65).
- The only ridge retry in the move (`band_chol_ridge`, K:83–92) is inside the interior-point Newton solves (B:194). That is the deterministic map T_B, never the metric.
- **Caveat:** the regression-only capped path (`metric_sqrt = FALSE`, JF:89–103) does not use one factor: the noise comes from `band_chol` (B:417) and the norms from the assembled Σd v² + c‖Dv‖² (B:421–425). No runner sets it.

## 3. What I checked and found correct

| Scope item | Result | Where |
|---|---|---|
| Proposal density | N(T_B(θ), δP⁻¹), P = diag(a) + c DᵀD. P depends on (z_j, λ_j, σ_j) only, so the determinants cancel and log α = U(θ) − U(θ*) + (q_fwd − q_rev)/(2δ) is the right ratio. | JF:82; JK:87–107 |
| Reject outside the box | θ* ∉ B_j returns before the reverse map; no truncation constant is needed because the proposal is not truncated. No uniform is consumed. | JK:92, 103; JF:80 |
| Same rule forward and reverse | `tb_sqrt` is called twice with the same factor of the ADMM system, box, (a, r, d, c, γ, ρ, λ) and control. Each call allocates its own state; nothing of the forward solve reaches the reverse solve. ρ is a function of (a, c, γ) only. | JK:32–54, 85, 104; JF:78 |
| Clipping | The only clip is on the interior-point output, which is the proposal mean. The state is never clipped. | JK:53 |
| Line intervals | Signs, zeros and infinite bounds are right. A feasible trend gives lo ≤ 0 ≤ hi because subtraction and division round monotonically, so hi < lo cannot occur from a feasible trend. The interval uses the trend left by the preceding direction. | JK:116–122, 140–148 |
| Line edge cases | hi < lo stops. lo = hi gives t = 0 and is counted (signed zeros compare equal). A rounding violation rejects that direction and is counted. | JK:141, 142, 145–146 |
| Line target | Slopes and breakpoint drops in `line_core` match the z-marginal conditional at fixed (λ_j, σ_j). z_j is redrawn directly after the sweep and nothing between uses the stale z_j. | K:399–455; JF:254–260 |
| Boxed floored ASIS | The exponent a₀ + q − k − 1, the term ‖e^η Dp + λ Dv‖₁ and the data term are the paper's (eq. asis_density). The φ-interval is right for both signs of v_i, and it always contains φ = 1 at a feasible state. The range is the box interval intersected with η ≥ log ℓ_n; e^η and the rebuilt trend are re-checked. The returned trend is the same expression that was checked. | JF:108–113, 120–148 |
| λ_j draw | Gamma(a₀ + m, b₀n⁻³ + ‖Dθ_j‖₁) on [ℓ_n, ∞), with ‖Dθ_j‖₁ taken after the line draws. Both branches of `rtgamma_lower` are exact; the envelope's rate is positive whenever that branch is taken. | JF:186, 261–267; H:505–517 |
| z_j draw | 1/z ~ InvGauss(1/(τ(1−τ)\|e\|), 1/(2τ(1−τ)σ)) is the right conditional (I re-derived both parameters). No clamp. The guard stops on a non-finite or non-positive z or weight. | JF:56–67; H:239–245 |
| σ_j draw | IG(0.1 + 1.5n, 0.1 + Σ(y − θ − ψz)²/(2t₂z) + Σz), with the post-ASIS θ_j and the z_j drawn before ASIS. That is valid: ASIS preserves the conditional of (λ_j, θ_j) given (z_j, σ_j). | JF:280–283; H:283–287 |
| Sweep order | Levels j = 1 … J in a fixed order; the box is [θ_{j−1} new, θ_{j+1} old], which is simply the current state of the neighbours. Only level j changes during its update. The stored Θ is ordered. | JF:229–233, 298 |
| J = 1 | Dispatches to H's own `pmala_step`, `line_sweep_c` and `asis_step` with H's arguments and block order. It differs from H only by the unclamped z and the hard checks. | JF:233, 244, 255, 273 |
| Touching levels | With θ_j on a bound, P-MALA rejects, ASIS returns unchanged, and a line direction that is blocked both ways is a singleton. All three are valid. The constant direction is the first line direction, so one sweep (levels in order) separates levels that the warm-up left touching. With ℓ_i = u_i the level is frozen until a neighbour moves, which the same cascade does. | JK:142; JF:127; H:485–494 |
| Frozen tuning | δ_j and the line counts are frozen after the burn-in; the ASIS q cycle is fixed. | JF:284–287, 299–303 |
| Prior in the runner | P2 gives hyper "p2", a₀ = 1, b₀ = 1, κ = 10⁻⁴, raw λ, σ ~ IG(0.1, 0.1). | RUN:48–52; `harness_priors.R` |

## 4. Findings

### R1. ROBUSTNESS: the interior-point solver receives the uncapped metric coefficient

- **Where:** JK:51 passes the uncapped c to `box_ipm` (B:117–262).
- **What:** the unbounded ADMM was rebuilt for the uncapped metric (square-root factor, increment form). The interior-point solver was not. It still
  - assembles (c/γ)DᵀD and factors it by Cholesky with a relative ridge of 10⁻¹² × the largest diagonal (B:182–194; K:83–92);
  - forms its dual residual from Qθ + q in absolute form (B:148, 153), where the two terms are of order c/γ and cancel;
  - returns the iterate with the smallest residual ratio, with the starting point excluded (B:236), so it can return a point worse than its start.
- **Size of the effect (from the code):** the ridge is about 2·10⁻¹¹ c/γ and the diagonal it competes with is about a/γ, so the ridge reaches the diagonal when c/a ≈ 5·10¹⁰. With a ≈ 3–20 that is λ ≈ 3·10⁵ to 10⁶.
  - n = 500: chain 3 starts at λ = 1000 ℓ_n = 5.6·10⁵. The pilot's medians were 5·10³ to 1.3·10⁵ (VS Mixed).
  - n = 4000: ℓ_n = 1.0·10⁵, so every chain is at or above this range from the start.
- **Failure scenario:** on the interior-point branch the proposal mean is inaccurate, so those moves are rejected. The chain stays exact, because the map is deterministic. The loss is bounded by the share of moves on that branch, which was 1.5–5% per level in the pilot (n = 500). It would matter if that share grows with n, J or λ.
- **Evidence gap:** test k3 at c = 10¹⁰ checks the norms and determinism, not the accuracy of T_B. No test measures the map's accuracy above the old cap of 10⁸.
- **Proposed test (kernel level, no chain):** n ∈ {500, 4000}, k = 2, c ∈ {10⁸, 10¹⁰, 10¹², 10¹⁴, 10¹⁶}, 50 states each with a binding box. With F the objective (`box_objective`):
  - **Gate 1 (exact inequality):** F(T̂_B(x)) ≤ F(clip(T(x))) in every instance, where T(x) is the unbounded map. The solver must never return a point worse than its own start.
  - **Gate 2:** F(T̂_B(x)) − F_best ≤ 10⁻², where F_best is the smallest objective over {T̂_B(x), the same solver with 1,000 iterations, clip(T(x))}. By strong convexity this bounds ‖error‖²_P/δ, the error relative to the proposal noise.
  - **Cost:** under 5 minutes, one core.
- **Proposed fix if a gate fails:** keep the starting point as the fallback when no later iterate has a lower objective. This is one deterministic rule, used forward and reverse, so exactness is unaffected. A square-root, increment-form Newton system is the larger fix.
- **Monitor in production:** record acceptance separately for moves on the interior-point branch (one counter at JF:247).

### R2. ROBUSTNESS: the P-MALA step size is set by the box, and the rough part of the trends has no convergence gate

- **Where:** JF:80 (a proposal outside the box counts as α = 0) with JF:284–287 (δ_j adapts toward total acceptance 0.5).
- **What:** δ_j shrinks until about half of the proposals stay inside the box. In the pilot (n = 500, J = 6, VS Mixed, 600 sweeps) the share outside was 0.18–0.49 and the acceptance was 0.43–0.65, so proposals inside the box were accepted about 80–85% of the time in chain 0 (50–70% in chain 3, whose λ was still far from its range). At τ = 0.99, chain 0, δ was 0.016 in the joint run against 0.029 in the J = 1 run.
- **Why it matters:** P-MALA is the only move for the directions outside the 10–67 line directions, apart from the one-dimensional ASIS rescaling. A throttled δ slows exactly those directions.
- **Failure scenario:** the shape of the rough part of θ_j mixes slowly. D1 can still pass:
  - λ_j and U_j = ‖Dθ_j‖₁ mix through ASIS, which rescales the rough part without changing its shape;
  - the 41 traced coordinates are dominated by the smooth directions, which the line draws mix.
  The bands would then be slightly wrong in a way no current gate sees.
- **I could not judge the size.** The pilot is 600 sweeps and still adapting. The factor of about 2 in δ may be harmless.
- **Proposed test:** store, per level and per sweep, 8 fixed projections ⟨u_r, θ_j⟩ outside the line span (eigenvectors of DᵀD ranked 100, n/8, n/4, n/2 by smoothness, and four third differences (Dθ_j)_i). For each, compare the chains started at 1.01 ℓ_n and 1000 ℓ_n.
  - **Gate:** max |z| < 4 for the difference of the two chain means, with ACF-adjusted standard errors; and bulk ESS ≥ 400.
  - **Cost:** no extra sampling. One runner change (RUN:66–83) and a rerun of one fit, about 4 core-hours.
- **Also report:** δ_j of the joint fit against δ of the J = 1 fit at the same τ_j.

### R3. ROBUSTNESS: memory at n ≥ 2000 (not a problem at n = 500)

- **Where:** JF:216 stores every retained draw; RUN:52 fixes `keep_every = 1`; RUN:67–70 apply `apply(th, c(2, 3), …)` three times and form whole-level differences.
- **What:** the array is 20,000 × n × J doubles: 0.48 GB at n = 500, 1.9 GB at n = 2000, 3.8 GB at n = 4000 (J = 6). Each `apply` over (2, 3) permutes the array, which copies it.
- **Failure scenario:** a six-level fit at n = 4000 needs roughly 10–15 GB and is killed by the scheduler under the plan's 4 GB request. The plan's request is adequate at n = 500.
- **Proposed fix:** compute the summaries level by level (one n-column slice at a time), or accumulate them in the sampler.
- **Proposed test:** **exact identity:** the level-by-level summaries are `identical()` to the current ones on a small fit; then read peak memory of one n = 4000, J = 6, 2,000-sweep run. **Cost:** about 30 minutes, one core.

### R4. ROBUSTNESS: the P4/RP start guard can stop the run falsely (unvalidated arms only)

- **Where:** JF:252–253 with JF:290.
- **What:** at the last warm-up sweep, if any level is a polynomial, `joint_poly_guard` moves **all** levels 10⁻³ of the way to y. This happens inside level J's update. The check at JF:290 then compares level J with `lower`, which is the copy of θ_{J−1} taken **before** the guard.
- **Failure scenario:** where level J touches level J−1 (usual after the warm-up) and y_i < θ_{J,i}, the moved θ_J is below the old bound and the run stops with "ordering violated after the level update", although the state is ordered. Levels below J also keep a z_j drawn for their old trend (burn-in only).
- **Reach:** the P4 arm (ported, not validated), and `hyper = "rp"` if it is called directly. P2 never enters this branch.
- **Proposed fix:** apply the guard after the level loop of sweep H, then redraw every z_j.
- **Proposed test:** a unit run with a level forced to a polynomial at sweep H. **Gate (exact identity):** the run completes and min gap ≥ 0. **Cost:** seconds.

### N1. NIT: ASIS no-moves are not counted by cause

- **Where:** JF:127 (empty or degenerate interval), JF:138 (non-finite current density), JF:145 (slice shrunk below 10⁻¹⁰). All three return `moved = FALSE`.
- **Why:** the spec lists the shrink case as a numerical qualification of exactness. The second case also occurs when exp(log λ) ≠ λ moves a trend that sits on a bound by one rounding unit. Both should be visible as counts.
- **Proposed test:** **exact identity:** the three counters sum to the number of `moved = FALSE`; report them in D0. **Cost:** none.

### N2. NIT: the line directions cost O(n³) and tilt into the null space for n ≥ 1000

- **Where:** H:485–494, used at JF:195 and JF:302. The eigendecomposition runs once per fit, not once per level (it is cached).
- **Measured (§5):** at n = 500 the three smallest eigenvectors match the null space to 1.1·10⁻³; at n = 1000 only to 0.083, because the smallest positive eigenvalue (6·10⁻¹⁴) is at the rounding level of DᵀD. The span of the basis H builds is unchanged (all principal cosines 1.000 against the null space plus the 37 smoothest directions). Time: 1.0 s at n = 500, 5.8 s at n = 1000; by n³ that is about 6 minutes at n = 4000.
- **Effect:** none on exactness, since any fixed directions are valid and W = DV is computed from the columns actually used. The directions differ slightly between LAPACK builds.
- **Optional fix:** take the directions from the singular vectors of D (it resolved the same modes to 10⁻⁹ in my check).

### N3. NIT: the chain tests are at k = 0 only

- **Where:** tests b2, b3, c, c2 use n = 8, k = 0. At k = 2 the evidence is by identities: bitwise equality with H's kernels for an infinite box (a3), the norms and determinism (k3, k3e), and the line law (k2).
- **Assessment:** that is sufficient in logic, because the box restriction does not depend on k. A band-indexing error that appears only at half-bandwidth 3 would have to pass a3 and k3.
- **Proposed test:** rerun the one-step invariance test (c) at k = 2, n = 8, for the boxed ASIS and the boxed P-MALA. **Gate:** correct max |z| < 4; the two ASIS WRONG controls > 8. **Cost:** about 30 minutes on the PC.

### N4. NIT: smaller items

- **JF:78:** ρ uses the mean weight, which one extreme weight can dominate now that z is unclamped. The pilot had no z outside [10⁻⁸, 10⁴] in 1.8·10⁶ draws, so this is negligible. Keep reporting `n_z_outside_harness_clamp`.
- **JF:50, 223:** a NaN trend makes `in_box` return NA and the stop message becomes "missing value where TRUE/FALSE needed". The run still stops.
- **RUN:41–42:** the chain seed repeats when data seeds differ by 100 and chains by 1 (data seed 101, chain 0 equals data seed 1, chain 1). Seeds 1–100 do not collide.
- **RUN:77:** the first sweep of `min_gap_sweeps` is hard-coded as 201; RUN:51 sets `warm = 200` separately.
- **JF:42–44:** the kernel must be built from its own folder. I reproduced the link failure ("multiple definition of C_pmala_box_move") when the three source files sit together. The compile took over 2 minutes on the loaded PC; every array task pays it.

## 5. Checks I ran

1. **Pilot outputs** (`probe/run/out_timing/*.rds`, read only): the δ, acceptance, outside share, interior-point share, λ medians and counters quoted in R1, R2 and N4.
2. **Eigenvectors of DᵀD** (base R, n = 500 and 1000, 20 s in total): the numbers in N2.

No kernel was compiled or run by me, and nothing ran on NOTS.
