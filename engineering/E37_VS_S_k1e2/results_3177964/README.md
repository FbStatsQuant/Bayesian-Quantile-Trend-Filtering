# E37 job 3177964: what is valid

`per_task.csv` comes from the E37 run (120/120 COMPLETED; y identical across methods in all 12 (baseline, noise, n) cells).

- **VALID:** the ONZ_HS rows (VS) and the ADMM rows (S). Those processes never load H.
- **INVALID: every method = H row.** Loading H overwrote the global `tau` with its config default 0.5, and e37_run.R (8f128816) passed `tau` rather than `task$tau` to the sampler, so all 60 H fits ran at τ = 0.5.
  - Fixed in cdabf1ad.
  - Rerun as E37c, job 3178226, run folder `/scratch/fb31/BQTF/runs/E37c-vss-H-fix-20261210`, with κ = 1e-2 and 1e-3.
  - The `mse_VS.csv` / `mse_S.csv` here are the INVALID first comparison, kept only as the record.
