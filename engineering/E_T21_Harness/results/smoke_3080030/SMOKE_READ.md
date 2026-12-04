# E31 smoke readout (job 3080030, 104 tasks; reader job 3082224)

**What this is.** One data seed, 2 chains per arm, τ = 0.5 only, Gaussian noise. It checks that the arms run and gives a first look. It is **not** a selection result.
- Full tables: `smoke_summary_table.csv` (52 rows, by prior × σ mode × rough × baseline × n) and `smoke_summary_cells.csv`.
- Coverage is a chain average and exploratory.

## Health: all 52 cells pass

- **Completion:** 104 of 104 tasks completed, 0 failures, 0 non-finite values.
- **Mixing:**
  - **Split-R̂:** at most 1.014, in P2 VS n2000 with σ learned. Every other cell is at most 1.012.
  - **Pooled ESS:** U at least 580, λ at least 580.
- **Floor:** the share of draws below ℓ_n is 0 for every floored arm.
- **G below ℓ_n:** only 1–3% of G's draws fall below ℓ_n, at n2000. That bears on P1 ≡ G, below.
- **Burn-in drift:** the burn λ̃ / retained λ̃ ratio is at most 1.24, for P2–P4 at VS n2000. That is milder than v1's n4000 drift. The dispersed starts work.
- **Runtime per chain:** about 220–340 s at n500 and about 900–1500 s at n2000, for every arm. P2–P4 and P6 are slightly faster than G at n2000.

## First look at MSE against G with σ learned (the production comparator)

One seed, so treat these as signals only.

| Cell | P1 | P2 | P3 | P4 | P5 (fixed σ, M1) | P6 (fixed σ, M1) |
|---|---|---|---|---|---|---|
| S n500 | 0.99 | 0.67 | 0.63 | 0.74 | 2.04 | 0.63 |
| S n2000 | 1.00 | 0.135 | 0.151 | 0.128 | 0.89 | 0.154 |
| VS n500 | 0.99 | 1.00 | 1.00 | 1.20 | 1.09 | 1.00 |
| VS n2000 | 0.99 | 0.72 | 0.73 | 0.68 | 0.87 | 0.72 |

- **Fixed σ vs learned σ:** the hard-floor arms (G, P1–P4) behave almost the same either way. On MSE ratios the two agree to about ±5%.
- **P1 ≡ G at these n.** λ/ℓ_n for G is 1.4–17, so the floor almost never binds, and P1's MSE equals G's to within 1–4%. P1 differs from G only at larger n, as the v1 n4000 read showed.
- **P5 behaves like a fixed-λ arm.**
  - λ/ℓ_n is 2.00 everywhere, held by its prior mean 2ℓ_n.
  - λ/G is 0.12 on S at n500: badly under-smoothed, with MSE 2.0× G's.
  - λ/G is 1.35–1.46 at n2000, giving MSE 0.87–0.89× G's.
  - Its ESS per second is the highest of all arms. That comes from M1 together with a pinned λ, not from better accuracy.
- **P2, P3, P4 and P6 form one group.**
  - They are much better than G on S: about 0.63–0.74× at n500 and about 0.13–0.15× at n2000. G's rate 1e-3 holds λ far too small on S.
  - They are better on VS at n2000, about 0.68–0.73×.
  - They tie G on VS at n500, except P4 at 1.20×.
  - Their coverage on S is 1.000, which suggests over-wide bands at these smooth truths. It is exploratory.

## What this means for the selection experiments

- **P1:** keep P1 ≡ G as a recorded fact, and drop P1 from selection at n ≤ 2000.
- **P5:** keep it, with σ learned once E32's test passes. Expect it to be dominated.
- **The selection has to separate P2, P3, P4 and P6.** That needs more seeds, τ ≠ 0.5, and the non-Gaussian noises.
