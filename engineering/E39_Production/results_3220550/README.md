# E39 wave 1: cycle methods on VS/S (job 3220550)
- Reader: E31 `cycle_tables_read.R` (cddfe27b), production config f6684a01, no overlay. Ran 12-11 11:11–12:36 CT on bb2u21c1.
- Roots: `/scratch/fb31/BQTF/runs/E-T21-CYCLE-20261206` (Onizuka) and `E-T21-CYCLE-ADMM-20261207` (ADMM, R1 + R2 + A2).
- **Status: COMPLETE.** 27,000 of 27,000 tasks read and OK; 0 discarded, 0 failed, 0 missing. `retry_indices.txt` is empty, so no same-seed retry is needed. HQ asked for the label INTERIM until the retry step; since nothing needs a retry, these cycle numbers are final.
- Files:
  - `cell_summary.csv`, `per_task.csv.gz`, `tables/*.tex` (paper layout), `tables_report.txt`: from the reader;
  - `compare_vs_s.csv` / `.md`: from `e39_merge_tables.R` (MSE by method; ADMM residual-failure share and paper-rule discard count).
- ADMM "resid-fail share" = the share of fits with ≥ 1 grid point unsolved after the R1 rescue. Every such fit is kept (primary rule). "discards" = the fits the paper's old rule would drop. Production never discards at run time.
