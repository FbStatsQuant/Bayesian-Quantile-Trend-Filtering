# E45 results: SPod S08 sensor d, 1 Hz window 13:10–15:10 (n = 7,200), job 3248670

- **Fits:** array 3248670_[1-6], all COMPLETED with exit 0. Submitted 16:54 CT, last finished 19:06 CT (2026-12-11).
  - Ours (H+P2, κ = 1e-4, ℓ_n = 1e-4·n^2.5 ≈ 4.40·10⁵; 30k/10k, one chain): 1 h 58 min to 2 h 12 min each.
  - ADMM (E39 rule, eBIC; n = 7,200 uses the n = 2000 grid, flagged extrapolated): 1 h 02 min to 1 h 38 min each.
- **Reader:**
  - The first try, job 3264225, failed: a headless node had no X11 for PNG. Its partial output is kept on NOTS as `results_3248670_failed_3264225`.
  - Job 3264249 succeeded, with the reader restaged at fe18ecd (cairo PNG).
- **Run folder:** `/scratch/fb31/BQTF/runs/E45-spod1hz-20261211`, snapshot bd1d6c8.
- **Metrics:** computed on the 7,080 observed seconds. The 120 interpolated seconds (red rug in the figures) are excluded.
- **Files:**
  - `summary.csv`: one row per fit;
  - `fits.csv.gz`: the fitted baselines and our 95% band;
  - `fig_tau01.png`, `fig_tau05.png`, `fig_tau10.png`;
  - `report.txt`.
- **E45b** (κ = 1e-5, job 3264901, run folder E45b-spod1hz-k1e5-20261211, snapshot 45ac68f) was held, then cancelled before any task started (Felipe 12-11: "let's roll only for this window and k=10^-4"); the folder is kept for the record.
