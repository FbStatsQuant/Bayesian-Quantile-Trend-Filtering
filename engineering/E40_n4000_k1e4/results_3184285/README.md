# E40 results: H + P2 at κ = 10⁻⁴, n = 4000, seed 1 (job 3184285)

**Order:** Felipe, 2026-12-10, via HQ: "run everything at n=4000 for our method at k=10^-4 and show me how it compares at VS / S / air data simulation".

**Run.**
- 33 tasks: VS and S × Normal, Mixed and Beta × τ ∈ {.05, .25, .50, .75, .95}, plus air at τ ∈ {.01, .05, .10}.
- Sampler: H + P2 at κ = 10⁻⁴, 30k/10k, one chain, run through E38's `e38_run.R`, unchanged.
- 33/33 tasks COMPLETED and 33/33 rows read OK (reader 3185946).
- y and truth match E38's n = 4000 tasks by md5 in all 33 cells.

**Files.**
- `per_task.csv`: the E40 reader output.
- `e40_comparison.csv`: per cell, the MSE, MAD, coverage, λ/ℓ_n, floor share, acceptance, ESS and fit time of H at κ = 10⁻⁴, alongside H at κ = 10⁻³ and the competitor from E38.
- `e40_summary.csv`: per benchmark. Both CSVs come from `../e40_compare.R`, a clerical merge.
- Competitors: VS against Onizuka horseshoe; S and air against ADMM.

**Summary (geometric-mean MSE ratio, with the number of cells where ours is lower).**

| benchmark | κ 10⁻⁴ / competitor | κ 10⁻³ / competitor (E38) | κ 10⁻⁴ / κ 10⁻³ |
|---|---|---|---|
| VS vs HS (15) | **0.260** (15/15) | 0.307 (15/15) | 0.847 (8/15 better) |
| S vs ADMM (15) | 0.931 (7/15) | 0.933 (7/15) | 0.998 (7/15) |
| Air vs ADMM (3) | **0.744** (3/3) | 14.6 (0/3) | **0.051** (3/3) |

**Air.**

| τ | MSE κ 10⁻⁴ | MSE κ 10⁻³ | MSE ADMM | MAD κ 10⁻⁴ / κ 10⁻³ / ADMM | coverage κ 10⁻⁴ / κ 10⁻³ | floor share κ 10⁻⁴ / κ 10⁻³ |
|---|---|---|---|---|---|---|
| 0.01 | 0.0110 | 0.144 | 0.0135 | 0.087 / 0.230 / 0.098 | 0.34 / 0.21 | 0.87 / 0.99 |
| 0.05 | 0.0040 | 0.110 | 0.0057 | 0.048 / 0.209 / 0.059 | 0.64 / 0.19 | 0.74 / 0.99 |
| 0.10 | 0.0047 | 0.099 | 0.0065 | 0.052 / 0.202 / 0.063 | 0.68 / 0.17 | 0.78 / 0.99 |

At κ = 10⁻⁴ the floor still binds in 74–87% of draws (λ/ℓ_n ≈ 1.00), but ℓ_n is 10× lower. At n = 4000 that is enough to beat ADMM at all three levels.

**VS and S by noise (geometric means).**
- VS κ 10⁻⁴ / HS:
  - 0.26 in all three noises.
  - κ 10⁻⁴ / κ 10⁻³: Normal 0.78, Mixed 0.71, Beta 1.09.
  - At κ 10⁻³ the VS floor bound (share 14–68%). At κ 10⁻⁴ it does not (share ≤ 0.2%, λ/ℓ_n 1.8–5.0).
- S κ 10⁻⁴ / ADMM: Normal 1.08, Mixed 1.09, Beta 0.69. These are identical to κ 10⁻³, because the floor never binds on S at either κ (λ/ℓ_n 34–291 at 10⁻⁴).

**Diagnostics (κ 10⁻⁴).**
- Acceptance is 0.48–0.52.
- Median θ ESS is 352–1901.
- log λ ESS is 34–5394; it is lowest on VS (34–272) and S Mixed .95 (49).
- Fit time is 2016–4264 s, against 1437–3260 s at κ 10⁻³.

**ADMM caveats** (E38's n = 4000 rows):
- Every n = 4000 ADMM fit uses the n = 2000 EBIC grid, extrapolated.
- The selected λ lies on the grid boundary in 6 of 18 ADMM cells:
  - S Beta .05/.25/.50;
  - S Mixed .75/.95;
  - S Normal .50.
- Grid points failed in 11 of 18 cells, 18 points in total. Air has 0 boundary hits and 1 failed point at each of τ .05 and .10.
- The ADMM side of the S and air ratios is therefore provisional.
