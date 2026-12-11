# E42 results: n = 4000 confirmation (seed 2) and the ADMM fix (jobs 3186342 = A, 3186341 = B)

**Order:** Felipe, 2026-12-10, via HQ: "Fix admm if it needs fixing, run one more seed to confirm and bring the results, if they are ok we will set order -4 for n=4000".
- **Run folder:** `/scratch/fb31/BQTF/runs/E42-n4000-confirm-20261210`.
- **Snapshot:** 759fc370 (SHA_OK).
- **Manifests and Slurm file:** 9fdf032c.
- **Reader:** 3189829; all 207 tasks are OK.
- **Comparison:** `../e42_compare.R`, a clerical merge.

**Files.**
- `summary_A/`, `summary_B/`: the reader output.
- `e42_admm_fix_seed1.csv`, `e42_admm_fix_counts.csv`: ADMM old (pinned) against new (fixed), seed 1.
- `e42_cells_seed1_seed2.csv`, `e42_summary.csv`: the n = 4000 benchmarks.

In every cell all methods fit the same y; md5 verified.

## 1. ADMM fix (`../ADMM_FIX_RULE.md`; seed 1)

| group | cells | top picks, old | boundary after fix | failed points, old → new | rescued | picks changed | MSE new/old (gm) |
|---|---|---|---|---|---|---|---|
| S 500 | 15 | 1 | 0 | 1 → 0 | 1 | 0 | 1.000 |
| S 1000 | 15 | 1 | 0 | 1 → 0 | 1 | 0 | 1.000 |
| S 2000 | 15 | 4 | 0 | 6 → 1 | 7 | 2 | 0.996 |
| VS 500 / 1000 / 2000 | 45 | — (no old VS rows) | 0 | — → 0 / 0 / 2 | 0 / 3 / 6 | — | — |
| S 4000 | 15 | 6 | **5 (cap)** | 16 → **74** | 15 | 6 | 1.039 |
| Air 4000 | 3 | 0 | 0 | 2 → 0 | 2 | 0 | 1.000 |

- **n ≤ 2000 (the E39 check):** 90/90 picks are interior. 3 residual failed points remain; none can plausibly change a pick (HQ ruling 12-11). Amendment A1 (step 4) rescued 0 of the 3 and was not adopted.
- **n = 4000: a flaw in R2.**
  - In 5 seed-1 cells and 1 seed-2 cell, every grid point above the pick fails in the solver. R2 treats the pick as "the highest solved point", so it kept extending through failing points to the cap, log λ = 20.
  - Those cells have 13–16 failed points each and take 3.2–3.8 h per fit.
  - In one cell (S Beta τ .05, seed 1), a lone solved point at log λ 15.0 became the pick: MSE 2.35·10⁻⁴, against 1.32·10⁻⁴ at the base-grid pick 13.0.
  - Amendment **A2**, which stops after two consecutive failed extension points, is proposed to HQ. It changes nothing at n ≤ 2000 (no extension point failed there).

## 2. n = 4000 benchmarks (geometric-mean MSE ratio, with the number of cells where ours is lower)

| scope | benchmark | κ 10⁻⁴ / comp | κ 10⁻³ / comp | κ 10⁻⁴ / κ 10⁻³ |
|---|---|---|---|---|
| seed 2 | VS vs HS (15) | 0.234 (15) | 0.265 (15) | 0.882 (9 better) |
| seed 2 | S vs ADMM-fixed (15) | 0.904 (11) | 0.894 (11) | 1.012 (7) |
| seed 2 | Air vs ADMM-fixed (3) | 0.940 (2) | 11.8 (0) | 0.080 (3) |
| seed 1 | VS vs HS | 0.260 (15) | 0.307 (15) | 0.847 (8) |
| seed 1 | S vs ADMM-fixed | 0.896 (7) | 0.898 (7) | 0.998 (7) |
| seed 1 | Air vs ADMM-fixed | 0.744 (3) | 14.6 (0) | 0.051 (3) |
| seeds 1 + 2 | VS (30) | **0.246 (30)** | 0.285 (30) | 0.864 (17) |
| seeds 1 + 2 | S (30) | 0.900 (18) | 0.896 (18) | 1.005 (14) |
| seeds 1 + 2 | Air (6) | **0.836 (5)** | 13.1 (0) | **0.064 (6)** |

## 3. Air per τ

| seed | τ | MSE κ 10⁻⁴ | MSE κ 10⁻³ | MSE ADMM | MAD κ 10⁻⁴ / κ 10⁻³ / ADMM | coverage κ 10⁻⁴ / κ 10⁻³ | floor κ 10⁻⁴ / κ 10⁻³ |
|---|---|---|---|---|---|---|---|
| 1 | .01 | 0.0110 | 0.144 | 0.0136 | 0.087 / 0.230 / 0.098 | 0.34 / 0.21 | 0.87 / 0.99 |
| 1 | .05 | 0.0040 | 0.110 | 0.0057 | 0.048 / 0.209 / 0.059 | 0.64 / 0.19 | 0.74 / 0.99 |
| 1 | .10 | 0.0047 | 0.099 | 0.0065 | 0.052 / 0.202 / 0.063 | 0.68 / 0.17 | 0.78 / 0.99 |
| 2 | .01 | 0.0120 | 0.109 | 0.0140 | 0.088 / 0.193 / 0.090 | 0.42 / 0.24 | 0.78 / 0.99 |
| 2 | .05 | 0.0057 | 0.086 | 0.0059 | 0.057 / 0.166 / 0.055 | 0.59 / 0.31 | 0.65 / 1.00 |
| 2 | .10 | 0.0058 | 0.083 | 0.0057 | 0.055 / 0.161 / 0.051 | 0.66 / 0.34 | 0.63 / 1.00 |

## 4. Floor and λ/ℓ_n, seed 2 (seed 1 as in E40)

| benchmark | floor share κ 10⁻⁴ | floor share κ 10⁻³ | λ/ℓ_n κ 10⁻⁴ |
|---|---|---|---|
| VS | ≤ 0.02 | 0.24–0.68 | 1.3–5.2 |
| S | 0 | 0 | 30–306 |
| Air | 0.63–0.78 | 0.99–1.00 | ≈ 1.00 |

## 5. Diagnostics, seed 2 (information only)

| | κ 10⁻⁴ | κ 10⁻³ |
|---|---|---|
| acceptance | 0.48–0.52 | 0.48–0.53 |
| median θ ESS | 321–2305 | 409–2135 |
| log λ ESS | 40–4218 | 168–18300 |
| fit time | 1959–3812 s | 1600–3164 s |

- HS takes 222–229 s per fit.
- Fixed ADMM at n = 4000 takes 243–4014 s, except the cap cells, which take 3.2–3.8 h (see §1).

## Addendum: Amendment A2 (HQ 12-11), adopted for E39

The R2 extension now stops after 2 consecutive failed extension points (`ADMM_FIX_RULE.md`).

**Replay on the stored paths** (diag job 3189847): 6 of the 126 ADMM fits stop earlier, and 1 pick changes (S Beta 4000 .05 s1, log λ 15.0 → 13.0).

**Smoke check of that fit** with the restaged engine (job 3189861): the fit stopped at `ext_failed` after 2 failed points, with pick 13.0, df 9 and MSE 1.322·10⁻⁴. That equals E38's pinned fit at the same λ. The fit took 37 min, against 3.4 h before.

**Re-run summary:** `a2_addendum/` (from `../e42_a2_overrides.R` → `a2_overrides.csv` → `../e42_compare.R` with the override).

| | before A2 | after A2 |
|---|---|---|
| S 4000 seed 1, failed points (pinned: 16) | 74 | 15 |
| S 4000 seed 1, MSE fixed/pinned (gm) | 1.039 | 1.000 |
| boundary-flagged fits | 5 (cap) | 5 (ext_failed) |
| S, seed 1: κ 10⁻⁴ / ADMM | 0.896 | **0.932** (7/15) |
| S, seeds 1 + 2: κ 10⁻⁴ / ADMM | 0.900 | **0.918** (18/30) |

- The S ratios move up because ADMM's MSE in the changed cell goes **down**.
- VS and air are unchanged.
