# E48: growth-centile application rerun with H + P2 (grouped)

Felipe (via ED, 12-11): rerun paper §5.2 (`sec:app:growth`) with the current individual sampler H and prior P2.

## Files

| file | role |
|---|---|
| `gibbs_grp.R` | grouped port of H's `gibbs_pmala_aug` (H+P2 path of E33 `air_fit()` only). Evaluated after H; every changed line marked `# [grp]`. Also `e48_load_H`, `grp_fit`. |
| `e48_common.R` | data prep (fdgs.csv → children sorted by slot = round(10·age)), seeds, posterior summaries, crossings. |
| `e48_run.R` | runner: one manifest row = one (scale, sex, tau) fit, one chain → `out/<task>.rds`. |
| `e48_manifest.csv` | production: rows 1–10 standardised heights (primary), rows 11–20 cm (the paper's scale); 30,000 / 10,000, kappa 1e-3, n = G. |
| `e48n_manifest.csv` | optional: standardised, n = number of children in the prior rate and floor. |
| `e48_lms.R` | LMS benchmark, `gamlss::lms` per sex (primary BCCGo, trans.x FALSE; also lms's default family set). |
| `e48_read.R` | deliverables: fits/crossings/vs_lms/vs_paper CSVs, figures (cairo PNG + PDF), `summary.txt`. |
| `e48_stage.sh` | snapshot from committed git blobs → `code/` + `SHA256SUMS` (REV=WORKTREE only for local tests). |
| `e48_batch.slurm`, `e48_lms.slurm`, `e48_read.slurm` | NOTS jobs (fits on R/4.5.2; LMS on R/4.2.2, the only NOTS R with gamlss). |
| `reference/` | the published curves (old PMALA, old LMS) recovered from the paper's vector figures, plus the extractor. |
| `tests/` | T1 (identical draws to H with one child per slot), T2 (agreement with the frozen joint growth copy at J = 1), T3 (fraction below). |

## Data and prior

Boys N = 4,817 on G = 220 slots (ages 0.1–22.0), girls N = 5,190 on G = 221 slots (0.0–22.0); every slot occupied.
P2: lambda ~ Gamma(1, b0 n^-3) on [ell_n, ∞), b0 = 1, ell_n = 1e-3 · n^2.5.

| n | boys | girls |
|---|---|---|
| n = G (default) | rate 9.39e-8, ell_n 717.9 | rate 9.26e-8, ell_n 726.1 |
| n = N (children) | rate 8.95e-12, ell_n 1.61e6 | rate 7.15e-12, ell_n 1.94e6 |

The floor is not scale-invariant: in cm the posterior sits on the floor (floor share 0.4–0.55); with standardised heights lambda is 1.6–4 ell_n
and the floor share is 0. Hence two arms.

## NOTS (ED submits)

```
# Owls (pure git + copies, no R; <REV> = the E48 commit):
cd ~/BQTF-owls && bash engineering/E48_Growth_Rerun/e48_stage.sh ~/BQTF-owls _local/stage/E48-growth-20261211/code <REV>
rsync -a _local/stage/E48-growth-20261211/ nots:/scratch/fb31/BQTF/runs/E48-growth-20261211/
# NOTS, from the run folder:
cd /scratch/fb31/BQTF/runs/E48-growth-20261211 && mkdir -p logs
sbatch --array=1-20 code/engineering/E48_Growth_Rerun/e48_batch.slurm      # 1-10 std (primary), 11-20 cm
sbatch code/engineering/E48_Growth_Rerun/e48_lms.slurm
sbatch --dependency=afterok:<fits job>:<lms job> code/engineering/E48_Growth_Rerun/e48_read.slurm summary
# optional n = children arm: sbatch --array=1-10 code/engineering/E48_Growth_Rerun/e48_batch.slurm e48n_manifest.csv
```

## Local checks (Owls, 2026-12-11; `tests/results_owls_20261211/`)

- **T1** (one child per slot, n = 200, 2000/1000, 3 cases): `identical()` to H on every returned field.
- **T2** (unfloored, cm, vs the frozen joint copy at J = 1; boys .1/.5, girls .9): per-slot |z| > 2 in 2–6% of slots, none > 3;
  sigma |z| ≤ 0.37; log lambda |z| ≤ 1.5 (posterior lambda medians 29 / 54 / 91 in cm).
- **T3** (2000/1000, kappa 1e-3, n = G): fraction below within 0.004 of tau for both sexes and both scales.
- **LMS**: the published arrays are lost; vs the curves recovered from the paper figures, `lms(families = "BCCGo")` gives
  max |diff| 1.21 cm (boys) and 0.60 cm (girls), medians 0.10 / 0.11 cm: close, not exact (gamlss version / settings unknown).
- Short pipeline test (600/300, all 20 rows, stage → run → read) passes; ~0.02–0.03 s per sweep → ~10–16 min per 30k-sweep fit.
