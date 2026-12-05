# E-T21-J1J2: TD's optional checks J1 and J2 (build only, not yet run)

Spec: `theory/T21_Natural_Prior/lower_tail_doc_checks/CHECK_DOSSIER.md` section 4, bullets J1 and J2. J3 is skipped.

| File | Role |
|---|---|
| `j1j2_common.R` | constants (eleven τ, noise ids, n grid, σ₀ = 0.15, radius table of dossier §3.1) and functions; DC1's `load_generator` and `Vstar` copied with attribution; `m(u)` for the three families |
| `j1j2_task.R` | one array task: task 1 = J1; tasks 2–34 = J2 for one (noise, τ), both baselines inside, so 66 cells |
| `j1j2_reader.R` | builds the CSV tables and plots from the task files and prints PASS/FAIL |
| `j1j2.slurm` | array `1-34` (E29 guard inside), `commons`, 1 CPU, 4 GB, 1 h per task |
| `j1j2_reader.slurm` | runs the reader as a job (no R on the login node) |

**What is confirmed against the code.**
- τ: {0.05, 0.25, 0.50, 0.75, 0.95} and {0.90, 0.93, 0.96, 0.97, 0.98, 0.99} (`paper/sections/appendix_assumptions.tex` l.28).
- Gaussian s(u) = (1+u²)/4. Beta(1, 11−10u).
- Mixed normal: weight u on N(−0.2, 0.5) and 1−u on N(+0.2, 0.5), so δ = 0.2 and ς² = 0.5 (`simulate_data`, l.154–157).
- The closed forms of `m(u)` in dossier J1 were re-derived by hand (m = τ(μ−q) − E[(X−q)1{X<q}]) and agree. Task 1 also checks each against a direct integral of ρ_τ at u = 0, 0.35, 1.

**How J2 differs from a literal rerun of DC1 (same numbers, less work).**
- `simulate_data` recomputes q_τ (a `uniroot` per grid point for the mixed normal) on every call, although q does not depend on the seed. J2 calls `simulate_data` once per (baseline, n) for the truth and V*, and draws the noise with `draw_noise`, which holds the noise lines of `simulate_data` verbatim.
- Every task first checks that `baseline + draw_noise(seed)` is bit-identical to `simulate_data(seed)$y`, and that the truth does not depend on the seed. A failure stops the task.
- y − θ* does not involve the baseline, so the two baselines share each noise draw; their Q*/n differ only by floating-point rounding. Both rows are still reported.
- Tasks store the raw Q*/n draws (raw units, M × 7 per baseline); the reader computes the statistics and the exceedance frequencies, so no task waits for J1.

**Cost.** DC1 (job 3057247) took 6 s for the Gaussian case (vectorised noise). J2's Gaussian tasks cost about the same. The Beta and mixed-normal noise is drawn point by point (about 31.75 M points per task, estimated 3–10 µs each: 1.5–5 min per task; not measured). Estimate: about 1 core-h in all (at most about 3 core-h even at 3 times slower); wall about 10 min after the queue.

**Run on NOTS** (no R on the login node; both steps are jobs):
```
RUN=/scratch/fb31/BQTF/runs/E-T21-J1J2; mkdir -p $RUN/code $RUN/out $RUN/logs
cp <repo>/engineering/E_T21_DesignChecks/J1J2/j1j2* $RUN/code/
sbatch $RUN/code/j1j2.slurm                                     # prints the array job id
sbatch --dependency=afterok:<ARRAY_JOBID> $RUN/code/j1j2_reader.slurm
```
Outputs in `$RUN/out`: `j1_table.csv`, `j2_q_stats.csv`, `j2_exceedance.csv`, `j2_vstar.csv`, `j1j2_plots.pdf`, `j1j2_checks.csv`, `j1j2_report.txt`. Logs in `$RUN/logs`.

The generator source defaults to the copy DC1 used under `$HOME/BQTF/runs/E21-E1-20261202/...` (read only); override with `GEN_SRC=...` in the environment.
