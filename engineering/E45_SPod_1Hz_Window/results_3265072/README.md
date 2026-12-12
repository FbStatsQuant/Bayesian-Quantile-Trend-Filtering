# E45c results: SPod S08 sensor d, 1 Hz, 13:20:00-14:09:59 (n = 3,000, no missing seconds)

- Fit job 3265072_[1-6] (all COMPLETED, 7-52 min each). Reader job 3269299.
- Run folder: /scratch/fb31/BQTF/runs/E45c-spod1hz-1320-20261211. Code snapshot 7d50530.
- Data: rows sec 600-3599 of the E45 file, byte-identical (subset sha e76174e5...).
- Ours: H+P2 sampler, kappa 1e-4, so the floor is ell_n = 1e-4 * 3000^2.5 = 49,295. That is about 9x lower than on the E45 window (4.40e5).
- ADMM: eBIC. Its tau .10 fit has 1 failed grid point (paper_discard TRUE).
- Reader file pattern widened to `^e45[a-z]?_` so it reads e45c_* outputs.
- Files: summary.csv, fits.csv.gz, probes.csv (13:39:13 peak and the 13:49:30-13:50:30 mean), fig_tau01/05/10.png, report.txt.
- The 14:13 peak lies outside this window, so it has no probe.
