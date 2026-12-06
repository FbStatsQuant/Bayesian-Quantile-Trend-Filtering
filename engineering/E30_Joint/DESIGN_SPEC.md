# E30: floored joint sampler, design and spec (v1.3, 12-06)

**Lead:** E30 lead (Opus 5.5, CP). **Scope:** `E30_LEAD_BRIEF.md` §0 (12-06 ruling) and the ED's E30 order of 12-06, with the ED's two binding notes of 12-06 folded in (§7: the Astra source review; the z-clamp ruling).
**Sources:** `H` = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R` (sha256 0f6cc26d…); `K` = the H01 kernel `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` (sha256 ce4cf22c…, identical to the NOTS run snapshot); `B` = `method/joint/prox_box_metric.cpp` (sha256 e42e541e…); `J` = `method/joint/Joint_Sampler_PMALA_Augmented.R`; `LS` = `engineering/LAMBDA_SPEC_FOR_PAPER.md`.

## 1. Target

Levels τ_1 < … < τ_J. Each level j has (θ_j, z_j, λ_j, σ_j) and the individual harness model at τ_j:

π_C(Θ, Z, λ, σ | y) ∝ 1{θ_1 ≤ … ≤ θ_J componentwise} ∏_j π_j(θ_j, z_j, λ_j, σ_j | y),

with raw λ (`prior_scale = "none"`): p(θ_j | λ_j) ∝ λ_j^m exp(−λ_j‖Dθ_j‖₁), k = 2, m = n − k − 1, σ_j ~ IG(0.1, 0.1) learned (or fixed per level when a manifest row says so), and **the same λ prior at every level, independently**, taken from one `harness_priors.R` entry. Under P2 (current choice): λ_j ~ Gamma(1, n⁻³) on [ℓ_n, ∞), ℓ_n = 10⁻⁴ n^{5/2}.

Given Θ the indicator is constant, so the z_j, λ_j (and b_j under P3) and σ_j conditionals are exactly the individual ones (LS §2). In particular λ_j | θ_j ~ Gamma(a₀ + m, b + ‖Dθ_j‖₁) on [ℓ_n, ∞): no box term, no σ_j factor (Astra item 1).

## 2. One sweep

Levels are visited j = 1, …, J. Level j's box is B_j = [L_j, U_j] with L_j = θ_{j−1} (this sweep), U_j = θ_{j+1} (previous sweep), ±∞ at the ends. **B_j is held fixed through all of level j's updates** (Astra item 2). Per level, in the harness order (H:744–825):

| # | Block | Box version | Reduces to (B_j = ℝⁿ) |
|---|---|---|---|
| 1 | θ_j: warm-up step (t ≤ H = 200), else one P-MALA move, **uncapped square-root metric** | new kernel `pmala_box_move_sqrt` (§3.1) | H `pmala_step(sqrtm = TRUE)` → K `pmala_move_sqrt` |
| 1d | M1 roughness move (P5, P6 only), t > H | `rough_box_step` (§3.4) | H `rough_step(mode = "m1")` |
| 1c′ | collapsed exact line draws, t > H, at (λ_j, σ_j), z_j integrated out | new kernel `line_sweep_box_c` (§3.2) | K `line_sweep_c` |
| 2 | z_j ~ its conditional, **immediately after the line draws** | — | H `draw_z` without the lower clamp (§3.6) |
| 3 | λ_j: held at λ_j⁽⁰⁾ for t ≤ hold = 200, then the arm's exact block | unchanged (no box) | H Block 3 per hyper |
| 3b | ASIS (spline cycle q ∈ {10, 20, 40}), t > 200 | `asis_box_step_f` (§3.3) | H `asis_step` |
| 3c | b_j | λ_j (P3 only) | unchanged | H `draw_b_hyper` |
| 4 | σ_j ~ IG (burn-in guard 10σ_j⁽⁰⁾) or fixed | unchanged | H `draw_sigma` |
| 5 | δ_j Robbins–Monro, warm < t ≤ burn only (frozen after burn-in) | a proposal outside B_j counts α = 0 | H |
| 6 | at t = burn: line count q_L,j = `line_q_rule(n, k, λ̃_j, 1.1)`, λ̃_j = median λ_j over sweeps w₀ + (burn − w₀)/2 + 1 … burn, w₀ = max(warm, hold); frozen | per level | H:817–822 |

**Hard checks (always on, not hooks):** after every trend submove (warm step, P-MALA, M1, each line sweep, ASIS) `L_j ≤ θ_j ≤ U_j` exactly, else stop; after both penalty moves (Block 3 and 3b) λ_j ≥ ℓ_n for floored arms, else stop. Test hooks may switch off only the specific constraint a WRONG control removes.

**Start (items 2, starts):** θ_j⁽⁰⁾ = the data pilot fit at τ_j (H `pilot_fit`, ordered in j by construction); σ_j⁽⁰⁾ its mean check loss; z_j⁽⁰⁾ ~ z_j | θ_j⁽⁰⁾, σ_j⁽⁰⁾ (drawn j = 1 … J); λ_j⁽⁰⁾ = μ_c ℓ_n for chain c, μ = (1.01, 10, 100, 1000), the same at every level, clamped to ≥ 1.01ℓ_n for floored arms (never binds at these μ); δ_j⁽⁰⁾ = 0.2. Warm-up: H `warm_prox` restricted to B_j (ADMM to 1e-6, else the IPM of B), γ_w = 10⁴, λ held.

## 3. The boxed moves

### 3.1 Box P-MALA with the uncapped square-root metric (new C++)
`pmala_box_move_sqrt(theta, a, r, λ, γ, d, c, k, ρ, iters, tol, ξ, δ, L, U, ipm_ctrl)` in a new `engineering/E30_Joint/sampler/prox_box_sqrt.cpp`, which `#include`s B (and through it K):
- **Map T_B(x):** the unbounded ADMM on the **square-root factored** system (exactly as K `pmala_move_sqrt`); if the result lies in [L, U] it is T_B(x) (convexity), bitwise the individual map; otherwise B's interior-point solver (warm-started from the clipped ADMM output), then clipped. A deterministic function of (x, state), so the MH ratio is exact whatever its accuracy.
- **Proposal and both norms:** one square-root factor P = LLᵀ of diag(d) + c DᵀD, c = κ_M λ²/2 uncapped; ξ ↦ L^{−T}ξ; q_fwd = ‖Lᵀ(θ* − T_B(θ))‖², q_rev = ‖Lᵀ(θ − T_B(θ*))‖² with the **same** L (Astra risk iv).
- θ* ∉ B_j → reject, α = 0, reverse map skipped (no truncation constant: the proposal is not truncated).
- With L = −∞, U = +∞ the function is bitwise `pmala_move_sqrt` (test).

### 3.2 Collapsed line draws in the box (new C++)
`line_sweep_box_c(theta, y, τ, σ, λ, k, Udir, W, L, U, hooks)`: a systematic scan over the fixed directions (H `line_basis`: null-space polynomials, then the smoothest eigenvectors of DᵀD). For direction u, **using the trend left by the preceding direction** (Astra item 2):
- t-interval [lo, hi] = ∩_i {t : L_i ≤ θ_i + t u_i ≤ U_i}: u_i > 0 gives [(L_i − θ_i)/u_i, (U_i − θ_i)/u_i], u_i < 0 the reverse, u_i = 0 no constraint; infinite bounds give one-sided or no constraints;
- a feasible trend gives lo ≤ 0 ≤ hi exactly, so **hi < lo is an error (stop)**; hi = lo (a singleton, e.g. θ on a bound in both directions along u): t = 0, the exact draw from the point mass (counted, `n_single`);
- otherwise t ~ K `line_core(e, u, d, w, τ, σ, λ, lo, hi)` exactly (piecewise exponential, H01-patched);
- **rounding guard:** if θ + t u violates a bound by rounding, t = 0 for that direction (reject, never clip) and the event is counted (`n_line_round`); no probability claim is made: the tests and the R5 gate require the count to be 0 or report it;
- with all bounds infinite the function is bitwise `line_sweep_c`.

### 3.3 Floored ASIS in the box (R)
`asis_box_step_f(θ, λ, a, r, a₀, b, P, k, L, U, lprior, eta_floor)`: p = P_qθ (cubic B-spline span, q cycled 10, 20, 40, one per sweep, `asis_q = "fixed"`), v = θ − p, θ(η) = p + λe^{−η}v. Slice target on η (H:343–345, unchanged, **spline-rank Jacobian and the ‖e^ηDp + λDv‖₁ term kept**; the null-space simplification only when Dp = 0, i.e. q = k + 1, Astra risk iii):

log f(η) = [lprior(η) or a₀η − b e^η] + (q − k − 1)η − ‖e^η Dp + λ Dv‖₁ − ½Σ a_i(θ_i(η) − r_i)²,

on η ∈ [log λ − log φ₊, log λ − log φ₋] ∩ [η_floor, ∞), where [φ₋, φ₊] = ∩_i {φ > 0 : L_i ≤ p_i + φ v_i ≤ U_i} (J `asis_scale_domain`) and η_floor = log ℓ_n (floored arms P1–P4) or −∞ (G, P5, P6). The reconstructed θ(η) is re-checked against the box inside log f (−∞ if outside: rounding cannot cross), never clipped. Empty/degenerate interval or a non-finite current density: unchanged. Slice: H's stepping-out (width 1, 30 steps) and shrinkage (< 1e−10 → unchanged), same RNG call pattern. B_j = ℝⁿ: H `asis_step` itself (bitwise).
The (a, r) are those of the **new** z_j and the current σ_j.

### 3.4 M1 roughness move in the box (P5, P6)
θ(s) = p + e^s v, Jacobian (n − q)s, M1 target (H:357–391) restricted to the s-interval [log φ₋, log φ₊] (same domain function), box re-check in the density. M2 is refused in the joint sampler (no exactness test).

### 3.5 λ_j block per arm (no box; exactly H Block 3)
| Arm (harness_priors) | hyper | Block 3 | ASIS prior term, range | Status |
|---|---|---|---|---|
| P2 | p2 | `rtgamma_lower(a₀+m, b₀n⁻³+S, ℓ_n)` | a₀η − bη-rate, η ≥ log ℓ_n | **primary**, tested |
| P1 | p1 | same, rate b₀ | same | same code path as P2 (validated with it) |
| G, G5 | fixed | `rgamma(a₀+m, b₀+S)` | a₀η − b₀e^η, unrestricted | **baseline**, tested |
| P3 | p3 | truncated at the current b_j; then b_j \| λ_j | conditional on b_j, η ≥ log ℓ_n | ported (H code); **not validated** (R2), type-1 |
| P4 | p4 | independence MH (`p4_lambda_step`) | P4 log prior, η ≥ log ℓ_n | ported (H code); **not validated** (R2), type-1 |
| P5, P6 | fixed (growing shape) / rp, with M1 | — | — | **refused** while `rough = "m1"`: M1-in-box deferred (R2) until RESULT.md names P5 or P6 |
| p4eff, gamma_rate, rough ≠ "none", prior_scale = "sigma", null_gibbs, block moves | — | — | — | **refused with an explicit error** |
The prior is selected by the same argument list `harness_priors[[arm]]$args(n, k)` the harness passes; switching arms after E31 is a config change. a₀, b₀, κ come from that entry and are the same across designs (R3).

### 3.5b Old-joint regression mode (R4)
`metric_sqrt = FALSE` (B's `pmala_box_move`, metric capped at 1e8), `line_q = 0`, `z_mode = "harness"` (the clamp), `adapt_all = TRUE`, hyper `"fixed"` (floor 0), λ_j⁽⁰⁾ = m: the sweep and its RNG call sequence are then those of `J` `gibbs_joint_pmala`, and the test requires bit-for-bit equal draws. These switches exist for that regression only; the E30 defaults are the §2 settings.

### 3.5c Reject, never clip (R5)
No kernel ever clips the state. P-MALA: θ* ∉ B_j → reject. Line draws: t is drawn inside [lo, hi]; a rounding violation → t = 0 (counted). ASIS: −∞ outside the box/floor. The only clip is inside the deterministic map T_B (B clips the IPM output to [L, U] before it is used as the proposal mean); it changes neither the state nor exactness. The sweep-level stop stays.

### 3.6 z_j without the lower clamp (ED ruling 12-06)
z_j = 1/v, v ~ InvGauss(1/(τ(1−τ)|e|), 1/(2τ(1−τ)σ)) by H `rinvgauss` (the stable root), |e| floored at 1e−100 (the |e| → 0 limit, as H). No lower or upper clamp. **Overflow guard (v1.2, Astra condition 4):** if 1/v is not a finite positive number or a_i = 1/(t₂σz_i) is not finite, the run **stops** (`z_guard = "stop"`, the default and the only mode for any run that claims exactness); `z_guard = "log"` (substitute the smallest z with finite a_i and count) exists only for a production run HQ approves after seeing hit counts. Diagnostic only: the number of z draws the harness clamp [1e−8, 1e4] would have changed (`n_z_outside_harness_clamp`); J = 1 runs are bit-identical to the harness exactly when this is 0.

## 4. Files (all new; no in-place edit)
- `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R`: sources H's definitions (everything before `# ---- Main`, as `harness_run.R` does, so every ported piece is H's own code) and adds the box functions and `gibbs_joint_floored()`.
- `engineering/E30_Joint/sampler/prox_box_sqrt.cpp`: `pmala_box_move_sqrt`, `line_sweep_box_c`, `line_draw_box_c` (test wrapper). Compiled with `-I` on the folders of K and B.
- `engineering/E30_Joint/sampler/stage_code.sh`: builds a run snapshot `code/` with H, K (H01), B and the E30 files in the layout `harness_run.R` expects, and prints their sha256.
- `engineering/E30_Joint/tests/test_e30.R`: tests (a)–(f), gates pre-registered in its header.
- `engineering/E30_Joint/joint_run.R`: one joint chain per manifest row (harness style); `joint_read.R`: pooled diagnostics.
- `engineering/E30_Joint/VALIDATION_PLAN.md`.

## 5. Exactness argument (per level, given the other levels)
**Scope (v1.2, Sol 1):** the claim is for the retained phase only (t > burn). The warm-up proximal step, the λ hold, the σ reset, δ adaptation, the P4 start guard and the line-count setting are burn-in devices outside it. In the retained phase each step below preserves π_C given the other levels: (1) MH with a deterministic map T_B (forward and reverse by the same rule, box, conditioning variables, step and metric factor; the reverse map reuses no forward solver state, Astra condition 1) and a Gaussian proposal, support rejection outside B_j; (3b) the slice sampler on the ASIS group orbit with the spline-rank Liu–Sabatti Jacobian, restricted to the orbit's intersection with B_j and the prior support (λ′ = e^η is itself checked against ℓ_n inside the density, so η ≥ log ℓ_n cannot round below the floor); (1c′ + 2) **the line sweep followed by the z_j refresh** preserves the joint conditional of (θ_j, z_j) (Astra condition 2; the sweep alone preserves the z_j-marginal of θ_j); (2–4) exact conditionals, unchanged by the indicator. Fixed systematic scan over levels and blocks, fixed ASIS q cycle (each phase invariant), fixed line directions, δ_j and q_L,j frozen. **Numerical qualifications:** the line singleton (exact), the line rounding rejection (counted), the ASIS shrink-to-1e−10 no-move (as H), the z overflow stop, and H `rtgamma_lower`'s nudge of a rounding miss to ℓ_n(1 + 1e−12) (H:513–515), which is inherited unchanged.

## 6. Paper-vs-code (for HQ/Writing; no paper edit by E30)
E30 closes LS §4 item 8 except: (a) the paper's joint start θ_j⁽⁰⁾ = y + s_y{Φ⁻¹(τ_j) − …} and A:73 "σ⁽⁰⁾ = 1" vs the pilot-fit start used here (LS §4 item 2, as in the individual harness); (b) M:263 describes the null-space ASIS, the code uses the spline cycle (LS §4 item 4); (c) A safeguard (i) still states the z clamp [1e−8, 1e4], which E30 drops (§3.6); (d) the line-count rule and δ freezing (LS §4 items 3, 5). These go to HQ/Writing; E30 makes no paper edits.

## 6b. Test plan (gates pre-registered in `tests/test_e30.R` before any run)
- **(a) J = 1 / infinite bounds.** (a1) `gibbs_joint_floored`, J = 1, P2, all moves on, `z_mode = "harness"`: seed-for-seed bit-identical to H `gibbs_pmala_aug` with the harness settings. (a2) the same J = 1 run **forced through the box kernels** with ±∞ bounds (R4): bit-identical too. (a3) kernel level: `pmala_box_move_sqrt` and `line_sweep_box_c` with ±∞ bounds = `pmala_move_sqrt` / `line_sweep_c` bitwise; `asis_box_step_f` = `asis_step` bitwise. (a4) `z_mode = "noclamp"`: identical iff no z left [1e−8, 1e4] (count reported).
- **(r) Old-joint regression (R4):** §3.5b mode vs `J` `gibbs_joint_pmala`, J = 2 and 3, bit-for-bit.
- **(k) Kernel laws vs independent 1-D quadrature:** `rtgamma_lower` both branches (CDF, KS and mean); `line_draw_box_c` for two-sided, one-sided, tight, zero-component and singleton intervals, plus the cpp:398 `wrong = 1` hook through the boxed wrapper (must fail).
- **(b) Chains vs exact references.** J = 2, n ≤ 10: accept–reject from exact single-level draws (θ = y − ALD noise with σ ~ IG prior, accepted with prob g(‖Dθ‖₁)/g(0), g the λ-integrated truncated-Gamma factor) kept only when ordered; fixed σ and learned σ; the floor at the untruncated posterior median and the box binding, both **asserted** (R4). J = 3: importance sampling with the ordering indicator. Statistics: θ means/sds, E λ_j, near-floor mass P(λ_j < 1.5ℓ), roughness E‖Dθ_j‖₁, neighbour-gap probability; ACF-adjusted MC errors. Gate max |z| < 4.
- **(c) WRONG controls by one-step invariance from exact states (R4):** N iid exact states of π_C → one application of the kernel → paired differences of the statistics; correct kernel max |z| < 4, each WRONG |z| > 8: floor omitted in the boxed ASIS; box omitted in the floored ASIS; untruncated λ block; line draws without the box truncation; line draws with the `wrong = 1` hook.
- **(d) Non-crossing over a full short chain** (n = 200, J = 6, every move on): zero stops, exact min gap ≥ 0 over all stored draws, counters (`n_line_round`, `n_z_guard`, box rejections) reported. The n = 500 six-level gate of R5 runs on NOTS (validation plan).

## 6c. v1.2 amendments (Sol review 1; Astra conditions 1-4 via ED)
- **Parity fixtures (Sol 4):** burn-in line count 40 and H's integer median window `w0 + (burn − w0) %/% 2 + 1`; fixed-σ start consumes the pilot-scale z draw, then redraws z at the fixed σ (H:711, 733); the unbounded MH consumes its uniform even for a non-finite ratio, the boxed MH skips it on support rejection (as J:356); regression tests compare full states (θ, z, λ, σ, δ) and `.Random.seed` at the end. Toy fixtures use 8 ≤ n ≤ 10, an explicit small line count, and H's clamped, deduplicated ASIS grid.
- **Finite-box P-MALA (Sol 3):** test (k2) checks q_fwd, q_rev of `pmala_box_move_sqrt` against an independent dense evaluation of vᵀPv, including moves where the forward map uses the ADMM branch and the reverse the IPM branch, at moderate and at uncapped curvature.
- **References (Sol 5):** g(S) = ∫_ℓ^∞ λ^{a₀+m−1}e^{−(b+S)λ}dλ in logs; λ | θ and z | θ, σ regenerated independently for augmented exact states; the acceptance rate of the reference generator is measured by a reference-only pilot before any sampler run (it does not look at sampler output), and each reference has ≥ 2·10⁵ accepted ordered draws (J = 3: weighted ESS ≥ 10⁵); gates include σ_j and z-based statistics where the chain samples them, and the reference MC error.
- **WRONG controls (Sol 6):** each altered block is applied ALONE in the one-step test; floor violations (λ′ < ℓ_n) and crossings (min gap < 0) are gated directly as paired indicators; the `wrong = 1` control uses non-null directions with penalty variation inside the box; sample sizes and statistics are preregistered in the test header.
- **Hyper interface (Sol 7):** the P5 (Gamma) and P6 (`rp_lambda_draw`) penalty blocks are ported; their arms are refused only because their harness entries specify M1 (R2 deferral). P3 keeps H's floor on the joint (b, λ) law. P4/RP polynomial-start guard: θ ← θ + 10⁻³(y − θ) applied to ALL levels at once (order preserving), at the start and at the end of sweep H.
- **Paper flags for Writing (Sol 7):** Algorithm 2 lacks the line draws, the λ hold in the warm-up and the δ cut-off; the joint init differs (§6); R6's stress cell is preregistered in the validation plan.

## 7. Binding inputs folded in (ED, 12-06)
HQ rulings R1–R6 (brief §0b, 550a2b8): R1 target = paper (§1), machinery at parity or dropped; R2 → §3.5; R3 → §3.5 note; R4 → §6b; R5 → §2 hard checks, §3.5c; R6 and the deliverables `JOINT_RESULT.md`, `JOINT_LAMBDA_SPEC.md` → validation plan and the end of E30.

Astra review items 1–4 → §1 (λ conditional), §2 (box held; z refreshed right after the line draws), §3.1 (one factor for noise and both norms), §3.2 (per-direction bounds from the current trend; sign, zero, one-sided, singleton cases; new wrapper), §3.3 (spline Jacobian kept), §3.6 (no clamp; overflow guard counted), and the test list in `tests/test_e30.R` (both rtgamma branches vs quadrature; boxed line probabilities vs quadrature; ordering and floor asserted after every move incl. tight and one-sided boxes; J = 2 vs exact single-level draws kept when ordered, fixed and learned σ; omitted-floor and omitted-box controls |z| > 8; J = 1 seed-for-seed vs the harness AND the boxed path with infinite bounds).

## 8. v1.3 notes (Sol review 3, 12-06)
- **Scope of the bit-identity claims (Sol #6):** they hold for the tested configurations: J = 1 dispatch vs H with `asis_q = "fixed"` (P2, G; test a1/a2), the ±∞ box kernels (a3), and the old-joint regression with the spline grid (r). Not claimed: `asis_q = "poly"` (H and J use different null-space bases), and the forced-box ASIS when the slice shrinks to < 1e−10 (the box version returns the input state, H returns the rebuilt one; equal up to rounding).
- **J = 1 production path:** IND fits dispatch to H `asis_step`, as the harness does, so they stay identical to the harness individual sampler. H checks η ≥ log ℓ_n but not e^η ≥ ℓ_n; a rounding of e^η below ℓ_n is caught by the joint's hard floor check (the run stops loudly, never a silent violation). Kept for parity; recorded as a type-1 item.
- **Validation reader:** manifest reconciliation, complete fits only, NA fails D1, frozen D0–D4 (VALIDATION_PLAN v1.1); runner stores the full 0.25% quantile grid and computes the draw gap pair by pair.
