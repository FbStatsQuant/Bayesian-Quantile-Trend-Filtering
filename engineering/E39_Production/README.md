# E39 production: VS/S interior τ and air, n ≤ 2000, 100 seeds, 4 methods (HQ 12-11; P16 as amended 12-11c)

**Run folder:** `/scratch/fb31/BQTF/runs/E39-prod-k1e3-20261211`. This holds the control files, the refill driver, our VS/S fits, every air fit and the E39 data freeze.

The cycle fits (Onizuka HS/Laplace and ADMM on VS/S) write `tasks/` inside the restaged cycle run roots, as the cycle design and readers require:
- `E-T21-CYCLE-20261206` (Onizuka; SHA256SUMS 37993036…);
- `E-T21-CYCLE-ADMM-20261207` (ADMM; 1ae0b755…; config f6684a01, engine 260454fa).

**Methods**
- **Ours:** H+P2 at κ = 1e-3 (`e39_run.R` constant `E39_KAPPA`; ℓ_n = 1e-3 n^{5/2} asserted before and after each fit), 30k/10k, one chain.
- **Onizuka HS and Laplace:** banded, 8000/2000.
- **ADMM:** the fixed engine (R1 + R2 + A2, `engineering/E42_n4000_confirm/ADMM_FIX_RULE.md`).

All four methods fit identical frozen y.

**Data:** `data_freeze/` (FREEZE_SHA256SUMS 601364e8…).
- VS/S are copied from the cycle freeze, sha-identical across both cycle runs and /projects.
- AIR comes from `e39_air_freeze.R`. Seed 1 equals E35b at each n. At n = 500 every seed equals the sealed E-18 Table 2 archive.

**Packing:** `e39_refill.sh` runs as a Slurm job. It keeps queued + running tasks ≤ 600 on fb31 (SMC included), with ≤ 500 per array. Chunks live in `refill/chunks/` and the state in `refill/submitted.tsv`.

Order:
1. the cycle (Part 1 Onizuka/ADMM), 270 chunks;
2. ours on VS/S, 90 chunks;
3. air, all 4 methods, 36 chunks.

**Reproducibility note (HQ 12-11).** H fits are reproducible **in distribution, not bitwise**, across NOTS node types.
- In the smoke run (job 3192482), S Beta n = 500 τ = .95 seed 1 gave MSE 0.003684, against E37c's 0.003452. The inputs were identical: y and truth md5, chain seed, κ, ℓ_n, λ start, prior arguments, sampler and kernel md5.
- The cause is CPU-dependent floating-point rounding, on which the chain diverges. VS Normal n = 500 τ = .5 and the air fits reproduced earlier runs exactly.
- From commit (this one) on, each E39 runner result records `slurm_nodelist` and `cpu_model`. The 6 smoke fits predate that field; their host is recorded.

## Code restages of the E39 runner (run folder `code/`)

| when (CT, 12-11) | snapshot commit | what changed | how | record of the previous code |
|---|---|---|---|---|
| 08:38 | ae972e40 | first staging | staged before any E39 runner task | none |
| about 08:52 | 33043b69 | `e39_run.R` records `slurm_nodelist` and `cpu_model` | `mv code code_pre_cpu_20261211`, then the new `code/` (no runner task was queued) | `code_pre_cpu_20261211/` |
| **10:56** | **e2ced038** | `e39_run.R` also stores `est`, `lo`, `hi` (for the air check loss and CAA) | **atomic per-file swap** (HQ 12-11, consultant review): `cp -a code code_pre_est_1056`; `.new` files, then `mv -f` for `e39_run.R`, SNAPSHOT and SHA256SUMS; `sha256sum -c` OK. Only `e39_run.R` and SNAPSHOT differ from the previous snapshot. | `code_pre_est_1056/` (verified) |

- After the 10:56 swap, `e39_run.R` sha256 is `69c358d287ba351873765abc6488bd86457849652f2ca83ac18998cd784c3265`, equal to the e2ced038 blob, and SHA256SUMS is `de5e4afe…`.
- **No air (`p2a_*`) chunk had been submitted at the swap.** So every air fit stores `est`.
- 5 chunks of ours (`p1o_c000`–`c004`) had been submitted before it. Tasks of ours that had started by 10:56 ran the 33043b69 runner and lack `est`; this is harmless for the VS/S tables, and the E39 reader flags `has_est`.
- NOTS was reached through Owls (`ssh -J owls nots`), because direct ssh from the PC timed out.
