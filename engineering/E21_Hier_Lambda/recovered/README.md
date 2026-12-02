# E-21 code and pilot logs recovered from NOTS (2026-12-02)

**Recovered from NOTS snapshots, 2026-12-02; Owls commits not on origin.** Recovered as found: not reviewed, not rerun, not adopted. The five runner files are also at the top of `engineering/E21_Hier_Lambda/`, at their original Owls paths. The Owls Engineering thread built this code on the branch `e21-hier-lambda` (commits `7658d08`, `15c510d`, `73dd7d4`). None of those commits reached origin, and Owls is down. NOTS kept the run snapshots that the Owls side copied there for each pilot. This folder is the latest of them.

## Provenance

| Item | Source on NOTS (`$HOME/BQTF/runs/`) | Check |
|---|---|---|
| `snapshot_73dd7d4/` | `E21-cf-20261202/code/` (identical to `e21-73dd7d4.tgz` in the same folder) | All 9 entries in `snapshot_73dd7d4/SHA256SUMS` verified on the PC, 2026-12-02 |
| `logs/cf_3036905.out` | `E21-cf-20261202/slurm-3036905.out` | Copied; `/projects/...` and `/home/...` prefixes replaced by `$BQTF` and `$HOME` |
| `logs/cost2_3027917.out` | `E21-cost2-20261201/logs/slurm-3027917.out` | Same treatment |
| `logs/units_3036906.out` | `E21-units-20261202/slurm-3036906.out` | Same treatment |

The earlier snapshots `E21-cost-20261201` (commit `7658d08`) and `E21-cost2-20261201` (commit `15c510d`) stay on NOTS. They share one sampler file, blob `41e8adf`. The `cost` array failed all 18 tasks at once because `/usr/bin/time` does not exist on the compute nodes, so it produced no fit. The fit outputs (`out/*.rds`) stay on NOTS.

## What the snapshot changes

These changes are relative to `method/` at origin. They are read from the diff, and **no test result is known for them**.

- `Individual_Sampler_PMALA_Augmented.R`:
  - `hyper_lambda = "gamma_rate"`: the beta-prime (two-level Gamma) prior, with Block 3c drawing b | λ ~ Gamma(α + a0, β + λ). The defaults are (a0, α, β) = (1, 1, 1000).
  - `"p4"`: the P4 prior, K = nλ^(−1/r) ~ Gamma(v, β_n) truncated at the floor κ n^(r−1/2). The λ draw is an independence MH step from a truncated Gamma proposal. A guard keeps ‖Dθ‖₁ > 0 (R0 finding 8).
  - `"p4eff"`: an "effective P4" on ψ = λσ, attributed to Theory A2e. **A2e is not in the repository.**
  - `null_gibbs`: an exact Gibbs draw of the polynomial (null-space) coefficients.
  - `metric_sqrt` and `line_q`, labelled the "cap fix": a square-root metric kernel with the 1e8 cap on κλ²/2 removed, and collapsed exact line draws.
  - With every new option at its default, the code comments claim the pre-E-21 path is reproduced bit for bit. **This is unverified.**
- `prox_admm_metric.cpp` adds the square-root kernel (`pmala_move_sqrt`) and the line draws (`line_sweep_c`).
- `engineering/E21_Hier_Lambda/` in the snapshot holds the runner `e21_run.R`, `fit.R` and the Slurm scripts, copied to the top of this task folder.

## Pilot results (one seed each, τ = 0.5; read from the logs, which do not state the noise law. They print each fit's σ against 0.10. The `cf` runs carry an `_N` suffix in their names.)

Here d2 is the loss Δ², λ̃ is the posterior median of λ, and ESS(θ) min is the smallest pointwise θ ESS over 20,000 draws.

**`cost2` (job 3027917, 2026-12-01, without the cap fix):**

| Truth, arm, n | Acceptance | d2 | λ̃ | ESS(θ) min |
|---|---|---|---|---|
| zero, fixed, 1000 | 0.50 | 9.0e-4 | 1.8e4 | 9 |
| sine, fixed, 1000 | 0.50 | 7.5e-4 | 1.9e4 | 7 |
| sine, hier_alt, 1000 | 0.50 | 7.6e-4 | 3.1e5 | 2 |
| zero, hier_def, 1000 | 0.50 | 5.1e-4 | 1.2e6 | 3 |
| kink2, hier_def, 1000 | 0.49 | 6.1e-4 | 7.1e5 | 3 |
| sine, fixed, 4000 | 0.51 | 1.4e-3 | 6.0e4 | 2 |
| kink2, fixed, 4000 | 0.51 | 1.3e-3 | 5.5e4 | 2 |
| sine, hier_def, 4000 | 0.21 | 6.5e-4 | 9.8e5 | 8 |
| kink2, hier_def, 4000 | 0.04 | 1.8e-4 | 3.8e7 | 26 |
| zero, hier_def, 4000 | 0.30 | 2.1e-4 | 1.8e7 | 36 |

Without the cap fix, θ barely mixes once λ exceeds about 1e4. Note that this happens with the **fixed** Gamma(1, 1e-3) prior as well, which is the current sampler.

**`cf` (job 3036905, 2026-12-02, with the cap fix):**

| Truth, arm, n | Acceptance | d2 | λ̃ | ESS(θ) min | 95% coverage | Wall time |
|---|---|---|---|---|---|---|
| sine, fixed, 1000 | 0.50 | 2.0e-3 | 1.75e4 | 1223 | 0.95 | 556 s |
| sine, p4eff, 1000 | 0.50 | 5.4e-4 | 1.6e5 | 1586 | 1.00 | 560 s |
| VS, fixed, 1000 | 0.50 | 4.9e-3 | 8.2e3 | 873 | 0.93 | 556 s |
| VS, p4eff, 500 | 0.50 | 9.7e-3 | 890 | 818 | 0.86 | 290 s |
| VS, p4eff, 1000 | 0.50 | 7.1e-3 | 5.0e3 | 856 | 0.82 | 567 s |
| VS, p4eff, 2000 | 0.50 | 3.5e-3 | 2.3e4 | 620 | 0.79 | 1030 s |
| zero, hier_def, 1000 | 0.51 | 4.2e-5 | 1.3e7 | 944 | 1.00 | 504 s |
| zero, hier_alt, 1000 | 0.50 | 4.3e-5 | 1.3e7 | 630 | 1.00 | 557 s |

Peak RSS was 0.6–1.65 GB.

`units` (job 3036906) failed at start because the compute node lacked the R package `posterior`.

## Before any use

Review the diff. Run the snapshot's tests, including the claimed bit-identity of the default path, on NOTS. Get Theory to confirm A2e and the "cap fix" exactness argument (Fable "fix L"). Agree the design in `theory/T11_Random_Lambda/ENG_THEORY_PLAN.md`.

The cost2 finding also bears on the paper's current sampler at n ≥ 1000, including the SPod fit at n = 8,640. Engineering reports it to HQ separately.
