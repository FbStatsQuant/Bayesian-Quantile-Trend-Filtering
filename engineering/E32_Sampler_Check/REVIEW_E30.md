# E32 review: E30, the floored joint sampler

**Reviewer:** Fable 5.2 (independent, read-only). **Date:** 2026-12-07.

**Files reviewed** (line by line unless noted):
- `JF` = `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R` (sha256 78e7300d…);
- `JK` = `engineering/E30_Joint/sampler/prox_box_sqrt.cpp` (sha256 5fa071fa…);
- `engineering/E30_Joint/joint_run.R`; `joint_read.R` at lower depth;
- the pieces of H (`Individual_Sampler_PMALA_Augmented_h.R`, sha256 0f6cc26d…) that JF calls;
- the two kernels JK includes (H01 `prox_admm_metric.cpp`, ce4cf22c…; `method/joint/prox_box_metric.cpp`, e42e541e…), read for how JF and JK use them;
- `tests/test_e30.R`, `tests/results/`, `LOG.md`, the three spec files, and the paper's joint text (`methodology.tex` §2.6–2.7 and Algorithm 2; `appendix_pmala.tex` box solver, constrained interweaving, line draws, start, safeguards).

## 1. Verdict

**Works-with-fixes.**

- I found **no correctness defect**: every retained-phase move I traced targets the stated joint posterior, and the code agrees with the specs and with the paper's current joint text.
- There is **one robustness bug**, in an arm that is ported but not run (P4, and the ramp-Pareto prior): a false "ordering violated" stop at the end of the warm-up (finding R1).
- The **test evidence has gaps** (findings T1–T4). The law-level tests cover two levels, one-sided boxes, k = 0 and the P2 prior only. The three-level test b3 has not passed yet. The box P-MALA has no WRONG control.

No message was sent to the ED during the review, because nothing reached the CORRECTNESS level.

## 2. Findings, ranked

| # | Severity | Where | Finding | Why it matters |
|---|---|---|---|---|
| R1 | ROBUSTNESS | JF:252–253, 290 | The P4 / ramp-Pareto polynomial guard moves all levels at sweep `warm`, but level J's `lower` is not refreshed. The end-of-level check at JF:290 then compares the moved θ_J with the old θ_{J−1}. | A false stop of a valid run. See §2.1. P4 and the ramp-Pareto prior are not validated and not in any manifest, so no current run is affected. |
| T1 | ROBUSTNESS (coverage) | `tests/test_e30.R` b3; LOG "Open" | No test has checked the law of a chain with an interior level (a two-sided box). b2, c and c2 use J = 2, where each level's box is one-sided. b3 (J = 3) was stopped at the PC limit and is still open. | The two-sided box is the production case for levels 2–5. The evidence for it is at kernel level only (k2 line draws, k3 norms) plus the bit-for-bit regression against the old joint sampler. |
| T2 | ROBUSTNESS (coverage) | `tests/test_e30.R:264` | Every law-level test of a boxed move (b2, c, c2) uses k = 0 and n = 8. Production uses k = 2. | At k = 2 the boxed moves are covered by bit parity with infinite bounds (a2, a3), by kernel checks (k2, k3) and by the non-crossing run (d), not by a comparison with an exact reference. |
| T3 | ROBUSTNESS (coverage) | `tests/test_e30.R:376–377` | The box P-MALA has a "correct" one-step gate (max z 2.31) but no WRONG control, so the power of that gate is unknown. The share of moves that took the interior-point branch is neither gated nor reported in b2 and c. | Brief §4 (c) asks for a failing control for each exactness claim. "Reject, never clip" (R5) and the Hastings term have none. |
| T4 | NIT (coverage) | JF:56–67; JK:141, 146 | Three stop or reject paths were never executed by a test: the z overflow guard, the line-draw `hi < lo` stop, and the line-draw rounding rejection (its counter was 0 in every run). | They are safety paths. A unit test of the first two costs seconds. I ran the z guard once by hand (§3): it stops as designed. |
| R2 | NIT | JK:141–142, 161–162 | The line kernels stop only when the interval is empty (`hi < lo`). A trend outside its box can give a non-empty interval that excludes 0 (for example `lo > 0`), and the kernel would then draw from it without an error. `lo == hi` is treated as t = 0 even if the common value is not 0. | Unreachable inside the sampler, because JF:250 checks the box before the line draws. The kernel is not self-checking when called alone. |
| R3 | NIT | JF:60; JF:75, 236, 271 | The z guard tests that the weight 1/(ω²σz) is finite at the σ of the draw. The weight is formed again after σ_j is redrawn (JF:281). | Only a z near 1e-308 could pass the guard and overflow later, and JK:65 would then stop the run. Not a practical risk. |
| R4 | NIT | `joint_run.R:27, 51` | A manifest row with `chain` > 3 gives `lambda_init = NA`. | The run fails later with an unclear message. The manifests use chains 0–3. |
| R5 | NIT | `JOINT_LAMBDA_SPEC.md:25`; JF:174; `joint_run.R:49` | The spec says the sampler refuses P5 and P6 at JF:174–176. JF accepts `hyper = "fixed"` and `"rp"`; the refusal of P5 and P6 is in the runner (their `rough = "m1"`). | A direct call with P6's arguments runs it without M1. That is still an exact sampler for P6, but it is unvalidated. Documentation only. |
| R6 | NIT | JF:2 | The header cites spec v1.2; the spec is v1.3. | Documentation only. |

### 2.1 R1 in detail

At sweep `warm`, for the last level only, JF:252–253 does this:

```r
theta[, j] <- th; theta <- joint_poly_guard(theta, y, order); th <- theta[, j]
```

`joint_poly_guard` replaces every level θ_h by θ_h + 10⁻³(y − θ_h) when any level is a polynomial to rounding. `lower` still holds the old θ_{J−1}. The check at JF:290 then fails wherever

θ_{J,i} − θ_{J−1,i} < 10⁻³ (θ_{J,i} − y_i).

After the warm-up this is common: the constrained optimisation step puts levels in contact (gap 0), and at a high level most y_i lie below θ_J. A one-line check confirms the arithmetic: with θ_J = θ_{J−1} = 1 and y = 0, the moved θ_J is 0.999 < 1.

The ordering itself is not broken: the map is increasing in θ, so the moved levels stay ordered. The stop is false. Two smaller points on the same lines:
- the map θ ↦ θ + 10⁻³(y − θ) is not guaranteed monotone in floating point, so the order after the guard should be asserted;
- the z_h of levels h < J were drawn from the trends before the guard. This is burn-in only and needs no change.

## 3. What I verified as correct, and how

Each item was checked by reading the code against the spec and deriving the claim by hand. Where a test also covers the item, the test is named.

**Box P-MALA (JF:72–87, JK:32–113).**
- Proposal: N(T_B(θ), δM⁻¹). The noise is L⁻ᵀξ with M = LLᵀ (JK:87–89), and both Hastings norms are ‖Lᵀv‖² with the same factor (JK:93–107). The log ratio at JF:82 is U(θ) − U(θ*) + (q_fwd − q_rev)/(2δ), which is the paper's (joint_accept).
- Metric: `cap = Inf` at JF:77, so c = κ_M λ²/2 is uncapped.
- A proposal outside the box is rejected (JK:92, JF:80). The reverse map is skipped, and no uniform is drawn. The proposal is not truncated, so no truncation constant is needed.
- T_B is a deterministic function of its input. `tb_sqrt` holds only local state. The forward and reverse calls (JK:85, 104) share the same factor, box, weights, γ, ρ, iteration budget and control vector. The interior-point solver's only warm start is the unbounded output for the same input (JK:39, 51). I found no static or reused solver state in JK or in `box_ipm`. Test k3e confirms the reverse map equals a fresh call.
- The interior-point output is clipped only as the proposal mean (JK:53). The state is either the old trend or the unclipped proposal (JF:85).
- A NaN proposal is not classed as outside, then gives a non-finite log ratio and is rejected (JF:83).

**Boxed line draws (JK:116–150).**
- The interval for each direction is computed from the trend left by the preceding direction (JK:140 uses the updated `th`).
- Signs: for u_i > 0 the bounds are (L_i − θ_i)/u_i and (U_i − θ_i)/u_i; for u_i < 0 they swap; u_i = 0 gives no constraint (JK:119–120). Infinite bounds give ±∞ with the right sign. A coordinate on its bound gives ±0, and −0 == +0 is treated as a singleton.
- `hi < lo` stops (JK:141). A singleton gives t = 0 and is counted (JK:142). A rounding violation leaves the trend unchanged and is counted (JK:145–146).
- t is drawn at fixed (λ_j, σ_j) (JF:256). z_j is redrawn at JF:260, with nothing between that uses z_j, and before ASIS (JF:270).
- Tests k2, c and c2 cover the laws, the stale-z control and the omitted-box control.

**λ_j (JF:262–268).** The draw is `rtgamma_lower(a0 + m, b_j + ‖Dθ_j‖₁, ℓ_n)`, with b_j = b0·n⁻³ under P2 (JF:186) and no σ or box term. The floor is checked after it.

**Floored boxed ASIS (JF:108–148).**
- I re-derived the density on η = log λ′. The coefficient of η is (a0 − 1 + m) + 1 − (n − q) = a0 + q − k − 1, which is JF:134. The penalty term is ‖e^η Dp + λ Dv‖₁ (JF:135).
- The η range is [max(log λ − log φ₊, log ℓ_n), log λ − log φ₋] (JF:128). I checked `asis_phi_domain` on five edge cases in R (free box, two-sided, v = 0, v_i = 0 with p_i outside, contact with a bound).
- Inside the density, λ′ = e^η is compared with ℓ_n (JF:131) and the rebuilt trend with the box (JF:133). The returned state is computed by the same expression that the density accepted (JF:132, 147), so the checks at JF:277 cannot fire.
- An empty or degenerate interval, or a non-finite current density, leaves the state unchanged.

**σ_j (JF:280–283).** IG(a_σ + 3n/2, b_σ + Σ{z + (y − θ − ψz)²/(2ω²z)}), from the trend after ASIS and the z_j drawn before it. Each step is a full conditional, so the order is valid. I re-derived the z conditional (inverse Gaussian mean and shape) and the σ conditional by hand.

**Sweep (JF:229–294).** Levels in order; lower bound from this sweep, upper bound from the previous one (JF:231–232); the box is unchanged through the level's update; the state is written back once (JF:291).

**Warm-up, start, adaptation.**
- Sweeps ≤ 200: box-restricted `warm_prox`, λ held (`hold` = 200), no ASIS, no line draws, no δ update.
- Start: `pilot_fit`, ordered and asserted (JF:213); λ_j⁽⁰⁾ = μ_c ℓ_n from the runner (`joint_run.R:51`), where the runner's `ell_n` equals the sampler's `p4_floor` exactly.
- δ_j changes only while `warm < it ≤ gibbs_burn` (JF:284); a support rejection enters as α = 0.
- The line count of each level is set once, at `it == gibbs_burn`, from H's window (JF:299–303).

**z without the clamp (JF:56–67).** Same law and the same random-number calls as H `draw_z`; the guard stops unless `z_guard = "log"`, and the runner hard-codes `"stop"` (`joint_run.R:52`). I ran `draw_z_e30(1e-3, 0.5, 1e-310)` with H's `rinvgauss`: it stops with "overflow guard hit (1 draws …)", and with `z_guard = "log"` it returns z = 27.8 with `n_guard` = 1.

**Hyper interface (JF:172–186, 262–279).** P1, P2, P3, P4, G and the ramp-Pareto branch match H's Block 3, 3b and 3c line for line (H:644–675, 782–798). `rough ≠ "none"`, `prior_scale ≠ "none"`, `p4eff` and `gamma_rate` are refused.

**J = 1.** With `free`, JF calls H's `pmala_step`, `line_sweep_c` and `asis_step` with H's arguments. Tests a1, a2 and a4 are bit-identical on the current sampler sha.

**Other checks.**
- `codetools::findGlobals` on the E30 functions: no variable is read by accident from the globals that `e30_setup` evaluates out of H.
- `git diff 24cab81 46aa4b9` on the sampler folder: the only changes after the b2, c, c2, d and k runs are the two timing lines. JK is unchanged.
- The exact references of b2 and c (ALD noise around y, acceptance g(S)/g(0), kept when ordered, Rao–Blackwell means) are correct as written.
- Paper against code: the joint text in §2.6–2.7, Algorithm 2 and the appendix (box solver, determinism, constrained interweaving, boxed line draws, start, safeguards) agrees with the code. I found no mismatch.

**Observations, not findings.**
- Test d reports 37–52% support rejections per level. δ_j adapts with these counted as α = 0. This is a cost in efficiency, not in exactness; the validation's convergence gate is the right check.
- The interior-point branch still uses the assembled Cholesky factor with a relative ridge, on a system with the uncapped c and the unclamped weights. This can lower the accuracy of T_B, and so the acceptance rate, when λ is very large (chain 4 starts at 1000 ℓ_n). The map stays deterministic, so exactness is not affected.

## 4. Proposed fixes

**F1 (R1).** In the block at JF:252–253, refresh the bound and assert the order:

```r
if ((p4 || rp_guard) && it == warm && j == J) {
  theta[, j] <- th; theta <- joint_poly_guard(theta, y, order); th <- theta[, j]
  if (J > 1L) { lower <- theta[, J - 1L]; stopifnot(all(theta[, -1] >= theta[, -J])) }
}
```

This keeps the guard where H has it (before the z draw), so J = 1 parity under P4 is unchanged. It touches no validated arm, so the a and r regressions must stay bit-identical.

**F2 (R2).** In `line_sweep_box_c` (when `ignore_box` is 0) and in `line_draw_box_c`, replace `if (hi < lo) stop(...)` by `if (hi < lo || lo > 0 || hi < 0) stop(...)`. For a trend inside its box this changes no arithmetic and no random-number call.

**F3 (R4).** In `joint_run.R`, add `stopifnot(task$chain %in% 0:3)` before the fit.

**F4 (R5, R6).** Correct the "Refused" row of `JOINT_LAMBDA_SPEC.md` (the refusal of P5 and P6 is `joint_run.R:49`) and the spec version in the JF header.

## 5. Proposed tests

All run on the PC with the existing fixtures of `test_e30.R`. Gates are stated here so that they can be registered before any run.

**P1. Fixed two-sided box, one-step invariance, at k = 0 and at k = 2 (closes T1 in part, T2 and T3).**
- Design: one level, n = 8, σ fixed 0.3, τ = 0.3, P2 with the floor set by the b2 rule. Fixed box: L_i and U_i are the 25% and 75% reference quantiles of θ_i under the single-level posterior. For k = 2, choose b0 in a reference-only pilot so that the acceptance rate of `ref_level` is at least 1%; fix it before any sampler output is read.
- Exact states: `ref_level` draws kept when L ≤ θ ≤ U, N = 10⁵; λ and z drawn independently as in c2.
- Moves, each applied alone: boxed floored ASIS, boxed line sweep followed by the z refresh, box P-MALA (δ = 0.2).
- Statistics: those of c, plus the indicators 1{θ_i < L_i + (U_i − L_i)/4} for each i.
- Gates: correct moves max |z| < 4. WRONG controls max |z| > 8:
  - ASIS with the box omitted;
  - line sweep with the box omitted;
  - P-MALA that clips the proposal into the box instead of rejecting it;
  - P-MALA without the Hastings term (q_fwd − q_rev)/(2δ).
- Also record, and require to be positive, the number of P-MALA moves whose forward or reverse map took the interior-point branch.
- Expected cost: about 15 minutes per k on 4 cores, to be measured first (c took about 24 minutes for 9 variants at N = 2·10⁵ and two levels).

**P2. b3 as registered (closes the rest of T1).** The J = 3 chain against the ordered exact reference. It is already approved for NOTS; it stays the gate before validation. P1 does not replace it, because only b3 runs the full sweep with an interior level.

**P3. Guard unit tests (T4), exact-identity gates, seconds each.**
- `draw_z_e30(1e-3, 0.5, 1e-310)` must stop with "overflow guard"; with `z_guard = "log"` it must return a finite positive z with `n_guard` = 1.
- `line_sweep_box_c` with one coordinate of θ below its lower bound, such that the first direction's interval is empty, must stop. After F2, a second case with a non-empty interval that excludes 0 must stop too.

**P4. R1 before and after F1, under one minute.**
- Design: J = 2, n = 60, τ = (0.9, 0.95), VS Normal data, `hyper = "p4"`, `warm = 20`, 40 sweeps, and `is_poly_k` overridden in the test by `function(v, order) !identical(v, y)`, so that the guard fires at the start and at sweep 20.
- Gate before the fix: the run stops with "ordering violated after the level update at sweep 20" (this shows the test detects R1). The stop needs one coordinate with θ_2 − θ_1 < 10⁻³(θ_2 − y_i) at sweep 20. I expect it from the reading but did not run it; if the fixture does not stop, move the levels closer (0.90, 0.91). That changes the fixture, not the gate.
- Gate after F1: no stop, and the minimum gap over sweeps 20–40 is ≥ 0.
- After F1, rerun sections a and r: both must stay bit-identical.
