# E42: ADMM grid and solver fix. The rule, written before any refit

**Order:** Felipe, 2026-12-10, via HQ: "Fix admm if it needs fixing".
- The rule is chosen from **selection behaviour only**: boundary picks and failed grid points.
- It is fixed here, before any refit. It is not tuned on MSE against the truth.
- Everything else is the cycle's production ADMM: Brantley's estimator (exact LP, PIQP), k = 2, eBIC with γ = 1, df_tol = 10⁻⁶ (500/n)², and selection over the converged grid points with no run-time discard.

## Diagnosis (seed-1 eBIC paths, job 3186278, `e42_paths.R`)

| n | S cells | pick at the grid top, df > 0 | cells with a failed point | failed points |
|---|---|---|---|---|
| 500 | 15 | 1 | 1 | 1 |
| 1000 | 15 | 1 | 1 | 1 |
| 2000 | 15 | 4 | 5 | 6 |
| 4000 | 15 + 3 air | 6 | 11 | 18 |

- **Boundary hits:** every one is at the **top** (log λ = 12 at n = 500; 13 at n ≥ 1000) with df > 0, on the smooth S signal. None is at the bottom.
- **Failures:** all 26 failed points have status `max iterations reached` after the 300,000-iteration retry at eps 10⁻⁹. Most are at log λ 12–13; the rest are at 5.5–7.5.
- **Earlier evidence:** E33 (HQ O17/E34) saw the same failure mode at n ≤ 2000. In its solver test, PIQP cost scaling (`preconditioner_scale_cost = TRUE`) rescued 155 of 156 failed points in a median of 20–28 iterations. On the 123 points that both the 300k cap and cost scaling rescued, the two θ agree to a median 9.9·10⁻⁷ sd(y) (max 2.4·10⁻³).
- **Conclusion:** the n ≤ 2000 grids are **not clean**, so the fix applies to them too (HQ's E42 order).

## The rule

**R1. Solving one grid point.**
- Attempts 1 and 2 are unchanged: eps 10⁻⁹, with 5,000 and then 300,000 iterations. Every point production solves gets bit-identical results.
- **Attempt 3 is new.** It runs only if attempts 1 and 2 fail: eps 10⁻⁹, 50,000 iterations, PIQP `preconditioner_scale_cost = TRUE` (E33 variant iii).
- The point counts as solved if any attempt returns `solved` with a finite θ. The attempt used is recorded (`rescued`).
- A point still unsolved after attempt 3 is dropped from the eBIC selection, as in production, and counted.

**R2. The λ grid at n.**
- The base grid is the cycle grid: log λ = 0, 0.5, …, 12 at n = 500, and 1, 1.5, …, 13 at n ≥ 1000. n = 4000 now has its own explicit entry, equal to the n ≥ 1000 grid, instead of borrowing n = 2000's.
- **Upward extension:** after the base path, if the eBIC pick over the solved points is the highest solved point, and the pick has df > 0, add log λ_top + 0.5. Solve it with R1 and re-select. Repeat. Stop when any of these holds:
  - (a) the pick is no longer the highest solved point: interior;
  - (b) the pick has df = 0. Then λ is at or above λ_max, where every larger λ gives the same polynomial fit, so the pick is not a grid artefact;
  - (c) the cap log λ = 20 is reached: flagged `ext_cap`.
- **Downward extension, the mirror case** (never observed): if the pick is the lowest solved point, add log λ_bottom − 0.5 until it is interior, or until the cap log λ = −6.
- Selection itself is unchanged: the eBIC argmin over the solved points (`which.min`; ties go to the smaller λ).

**R3. Reported per fit:**
- boundary after the fix (pick at the top with df > 0, or at the bottom);
- points failed after R1, and points rescued by attempt 3;
- extension steps, and the stop reason (interior / df0 / cap);
- the selected log λ and df.

## Implementation
- In `engineering/E31_Engines/qtf_lp_ebic_cycle.R`, behind two new `cfg$admm` switches, `rescue_scale_cost` and `grid_extend`, with `grid_extend_max_log` and `grid_extend_min_log`.
  - **Absent or FALSE gives the pinned behaviour, unchanged:** the same PIQP calls and the same returned fields, plus new fields only when a switch is on.
- The switches are turned on by `engineering/E31_Engines/config_overlay_admm_fix.R`, which also adds the explicit n = 4000 grid entry.
- E42 loads that overlay for its ADMM tasks.
- For E39 (n ≤ 2000), turning the fix on means exporting this overlay, or setting the same fields in `config_cycle.R`. HQ is told exactly what changes.

## Amendment A1 (HQ ruling 12-11, option (c); written before the test)

**Why.** In batch A (job 3186342), 3 grid points at n ≤ 2000 stayed unsolved after R1. Each stopped at `max iterations reached` at the 50,000-iteration cap of attempt 3, the cost-scaled solve.

**Change: R1 step 4.** The cost-scaled attempt's iteration cap becomes **300,000**, the same as the production retry cap. Its settings are otherwise unchanged: eps 10⁻⁹ and `preconditioner_scale_cost = TRUE`. The config field is `piqp_rescue_max_iter = 300000L`.
- PIQP is deterministic and has no warm start, so a point that attempt 3 solved within 50,000 iterations follows the same trajectory under the higher cap and gives an identical result.
- Only points that hit the 50,000 cap can change.

**Basis.** Solver behaviour only: the status and iteration count of the cost-scaled solve. Never MSE.

**Test:** `e42_step4_test.R`. It re-solves exactly the residual failed points of E42 (seed 1, n ≤ 2000; plus any residual points at n = 4000) under step 4. For each it reports status, iterations, df and eBIC, and whether the eBIC pick of that fit would change.

**E42's own fits ran under the pre-amendment R1 (50,000).** Residual failures in them are reported as such.

**A1 result (job 3189263, 12-11): NOT ADOPTED.**
- Step 4 rescued **0 of the 3** residual points. All three again hit the cap: `max iterations reached` at 300,000 iterations, about 195 s each.
- No pick would change.
- Per HQ's ruling ("with step 4 if it rescues anything"), R1 stays as first written: the cost-scaled attempt has a 50,000 cap.
- Residual failures are recorded per fit:
  - `n_failed_points`;
  - `margin`;
  - `failed_adjacent_to_pick`, a new field (TRUE when a failed point neighbours the pick).

## Amendment A2 (HQ ruling 12-11, option (i); written before the code commit)

**Why.** At n = 4000, in 6 of the 36 fits (5 on seed 1, 1 on seed 2), every grid point above the pick failed in PIQP. R2 counts the pick as "the highest *solved* point", so it extended through failing points to the cap, log λ = 20.
- The cost was 13–16 failed points per fit, and 3.2–3.8 h per fit.
- In one fit (S Beta τ .05, seed 1), a lone solved point at log λ 15.0 became the pick.

In the cycle (E39), such a runaway would hit the batch time limit (60 min at n = 2000), and the 12-07 rules make that a non-reseedable failure.

**Change.** The extension stops after **2 consecutive failed extension points**:
- `stop = "ext_failed"`;
- the cap is the engine constant `A2_MAX_FAILED_EXT = 2L` in `qtf_lp_ebic_cycle.R`; the config is unchanged;
- `boundary_fix` is TRUE when the pick is still the highest solved point.

**Basis.** Solver behaviour only: extension-point status and cost. Never MSE.

**Replay on the stored E42 paths** (diag job 3189847): 126 ADMM fits.
- 6 fits stop earlier.
- **1 pick changes:** S Beta 4000 .05 s1, from log λ 15.0 to 13.0, the base-grid pick.
- n ≤ 2000: no change, because no extension point failed there.
