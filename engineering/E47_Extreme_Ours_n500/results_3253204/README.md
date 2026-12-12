# E47 results: extreme upper quantiles, n = 500, OUR rows rerun (refill driver job 3253204; reader 3273325 parts, 3273326 merge)

- Run folder: /scratch/fb31/BQTF/runs/E47-extreme-ours-20261211 (snapshot c6bd374; reader 699da72).
- Status: 7,200 / 7,200 individual tasks ok and 2,400 / 2,400 joint chains ok, at both kappa.
- Designs: VS/S x Beta/Mixed/Gaussian, tau .90 .93 .96 .97 .98 .99, 100 seeds. The data are identical to the published runs (e47_ycheck).
- Rows rerun:
  - Bayesian-PMALA = H+P2 (30k/10k, 1 chain);
  - Joint = E30 floored, 2 pooled chains, lambda starts 1.01 ell and 10 ell.
  - The published Oct 7 joint row used 1 chain.
- Other rows (Onizuka L/HS, ADMM) are the published values (mse_consolidated_oct7.csv).
- Files:
  - table_{vs,s}_ext_upper_mse_k1e{3,4}{.md,_body.tex}: paper layout, MSE (MC SE);
  - e47_summary.csv: per kappa x design x level, with MSE, SE, coverage, MCIW, acceptance, lambda/ell, floor share, crossings, ESS log lambda, R-hat;
  - e47_new_vs_old.csv, e47_kappa_compare.csv, report.txt;
  - per-task, per-chain and per-fit CSVs.
- Caveat: the VS joint chains mix slowly. Median over seeds of the max R-hat is 1.1-1.8 at kappa 1e-3 (Beta) and up to 1.96 at kappa 1e-4. ESS of log lambda is 3-56 for the VS Beta and Gaussian joint fits at kappa 1e-4.
