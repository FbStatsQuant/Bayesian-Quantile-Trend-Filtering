# E48 results: growth centiles (Fifth Dutch Growth Study), grouped H+P2, kappa 1e-3, n = G

- Fit job 3273482_[1-20] (all COMPLETED, 11-18 min each). LMS job 3273483 (R 4.2.2, gamlss 5.4-12, BCCGo). Reader job 3273484.
- Run folder: /scratch/fb31/BQTF/runs/E48-growth-20261211. Code snapshot bbe6fa8.
- Two arms of 10 fits:
  - std: heights standardised by mean/SD, mapped back to cm;
  - cm: heights as measured, the paper's scale.
- Both arms: tau .1 .3 .5 .7 .9, 30k sweeps / 10k burn-in, 1 chain. n = G (220 boys, 221 girls) in b0 n^-3 and ell_n.
- Files:
  - fits_*.csv: per sex x tau;
  - crossings_*.csv;
  - vs_lms_*.csv: |ours - LMS| by age band;
  - vs_paper_*.csv: |ours - published PMALA curves|;
  - curves_*.csv;
  - growth_*.png/pdf: 5 curves;
  - growth_lms_overlay_*: with LMS dashed;
  - lms/: LMS centiles and metadata;
  - summary.txt: 5 lines per arm.
