# E39 wave 2 — ours (H+P2, κ = 1e-3) on VS/S next to the cycle methods — **PARTIAL**

- Reader: job 3223916 on NOTS (bb2u13c1), `reader/e39_read.R` (staged from 4e66460), part1 only, read 12-11 12:36 CT. Exit 0, 12:37 elapsed.
- RUN `/scratch/fb31/BQTF/runs/E39-prod-k1e3-20261211`, code snapshot e2ced038.
- **PARTIAL:** 3,120 of 9,000 ours tasks read (OK 3,120, ERROR 0; the other 5,880 were not run yet at read time). 33 of 90 cells have ours results; 29 are complete (100/100).
- Pairing 3,120/3,120 (freeze sha, freeze file, y md5, truth md5). y identity: 700 groups, 0 conflicts. VS/S freeze vs cycle freeze: 7/7 files sha-identical.
- 500 VS n=2000 H fits were written before the restage without `est`; MSE/coverage/MCIW are stored values in those rows (has_est = FALSE).
- Cycle columns come from wave 1 (`../results_3220550/cell_summary.csv`, 27,000/27,000 OK).
- `compare_vs_s.csv/.md`: built locally with `../e39_merge_tables.R` (clerical merge). Ratios are ours MSE / method MSE. Cells with ours_n_done < 100 are partial; VS Normal 1000 τ=.5 has only 6 tasks.
- The retry lists the reader wrote are not committed here: at this point they only list tasks not yet run.
