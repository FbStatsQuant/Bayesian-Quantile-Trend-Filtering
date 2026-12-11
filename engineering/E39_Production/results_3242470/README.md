# E39 wave 3 — **FINAL**: ours (H+P2, κ = 1e-3) on VS/S and AIR, next to the cycle methods

- **Reader:** job 3242470 on NOTS (bb2u19c1), `reader/e39_read.R` (staged from 4e66460), parts part1 + part2, cycle freeze `E-T21-CYCLE-20261206/data_freeze`. Ran 15:55–16:23 CT 12-11, exit 0.
- **Run:** RUN `/scratch/fb31/BQTF/runs/E39-prod-k1e3-20261211`, code snapshot e2ced038.
- **Coverage:** 12,600 / 12,600 read and OK (9,000 ours VS/S, 3,600 AIR = 4 methods × 900); ERROR 0, MISSING 0; 126 cells, all complete. The retry lists are empty, so no same-seed retry was needed.
- **Pairing:** 12,600/12,600 (freeze sha, freeze file, y md5, truth md5). y identity: 2,100 groups, 0 conflicts.
  - The regenerated AIR y is `identical()` to the freeze for 300/300 seeds, and the truth for 900/900.
  - The VS/S freeze matches the cycle freeze: 18/18 files sha-identical.
- **Cycle columns:** from wave 1, `../results_3220550/cell_summary.csv` (27,000/27,000 OK).
- **`compare_vs_s.csv/.md`:** VS/S, ours next to LAP/HS/ADMM, with ratios ours/method and absolute MSEs, coverage and MCIW.
- **`compare_air.csv/.md`:** AIR per n × τ. For each method: MSE, CL, CAA_h, coverage, MCIW. Ratios ours/method of MSE and of CL.
  - Both tables were built with `../e39_merge_tables.R`, a clerical merge.
- **Caveats:**
  - **No est for 500 fits:** 500 VS n=2000 H fits were written before the restage without `est`. Their MSE, coverage and MCIW are the values the runner stored; they were not recomputed from est.
  - **AIR ADMM discards:** 167 of the 900 AIR ADMM fits have a paper-rule discard flag (n=500: 3, n=1000: 32, n=2000: 132). The AIR ADMM means include them, and 0 grids were extended.
