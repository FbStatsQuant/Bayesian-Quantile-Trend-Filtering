# E30 mixing probe (PC, 12-07): the floored joint sampler at J = 3 and J = 6

**Status:** running. **This is a PROBE, not the D1 standard.** The runs are short (J = 6: 12k sweeps / 4k burn-in; J = 3: 22k / 7k), mostly 2 chains per cell, on one data seed, on a loaded PC. No gate of `VALIDATION_PLAN.md` §6 is computed or claimed here. Nothing in the sampler, the runner, the plan or the gates was changed.
**Ordered by:** Felipe, 12-07, via the ED. **Author:** Opus helper (joint team).

## 1. Setup

- **Code:** `run/code/` was staged with `sampler/stage_code.sh`. Every sha256 prefix matches the plan's §7 table: H 0f6cc26d, H01 ce4cf22c, box e42e541e, OLD 339a1660, E30 78e7300d, sqrt kernel 5fa071fa, generator 300d2b66, joint_run.R ce69d51d (an unchanged copy in `run/`), harness_priors.R 9bee99e3, joint_read.R 4dcfa473.
- **Runner:** `joint_run.R` unchanged, so the probe uses the plan's E30 settings: P2, 200 warm-up sweeps with λ held, the uncapped square-root metric, 40 line directions in burn-in and then the E24 rule frozen, ASIS with q ∈ {10, 20, 40}, δ frozen after burn-in, z unclamped with the guard set to stop. λ⁽⁰⁾ = μ_c ℓ_n with μ = (1.01, 10, 100, 1000) for chains 0–3, and the same chain seeds as validation A.
- **Data:** the paper's generator, n = 500, **data seed 1**.
- **Reader:** `probe_read.R`. Its split-R̂, bulk ESS, tail ESS and pooled bands are `joint_read.R`'s own functions, parsed out of the frozen file and run unchanged. θ diagnostics use the stored traces thinned by 5, at 41 coordinates, as in D1.
- **Load:** the 8-core PC was at 100% CPU throughout. Five agents share it; the ED's budget for this probe is ≤ 2 concurrent R processes. While the probe ran there were about 8 other R processes, including 4 long-running ones from 12-05. **Every s/sweep and ESS/s figure below is therefore under oversubscription:** a NOTS core should be as fast or faster.

## 2. Timing (measured first; 600 sweeps, 400 of them burn-in, VS Mixed)

| Run | Sampler seconds | Warm-up (200 sweeps) | s/sweep after the warm-up | Wall time incl. setup |
|---|---|---|---|---|
| J = 6, chain 0 | 81.1 | 35.0 | 0.115 | ≈ 190 s |
| J = 6, chain 3 | 79.2 | 33.7 | 0.114 | ≈ 190 s |
| J = 1, τ = 0.99 | 16.1 | 4.0 | 0.030 | — |

These match the 12-06 pilot (0.109 and 0.029 s/sweep). Budget per process is 30 min, about 1,450 sampler seconds after setup and post-processing, which sets J = 6 to 12,000 sweeps and J = 3 to 22,000.

## 3. Cells

| Lane | Rows (`manifest_probe.csv`) |
|---|---|
| A | VS Mixed J6 c0 → VS Mixed J3 c0 → S Normal J6 c0 → IND (J = 1) VS Mixed τ 0.90 / 0.96 / 0.99 c0 → VS Mixed J6 c1 → S Normal J3 c0 |
| B | the same rows with chain 3 (c3), then J6 c2 |

- Chains 0 and 3 are the most dispersed starts (λ⁽⁰⁾ = 1.01 ℓ_n and 1000 ℓ_n).
- Chains 1 and 2 of VS Mixed J6 run last, if time allows, to complete the stress design as a 4-chain fit like D1's.
- Each lane starts no new row after 14:15, the ED's 15:00 full stop less one row.
