# Reproducing the paper

Start with the [manuscript](paper/main.pdf). The links below pair each analysis with its runner and the small results files used for reporting. The full simulation drivers use staged code, frozen inputs and Slurm. Reading the tables, drawing the figures and running the [small joint example](examples/gallery/) are separate local tasks.

## From the paper to the code

| Section | Fit and processing | Results |
| --- | --- | --- |
| 4.1.1 · Interior quantiles | [Simulation runner](engineering/E39_Production/e39_run.R) · [reader](engineering/E39_Production/e39_read.R) · [merge](engineering/E39_Production/e39_merge_tables.R) | [Method comparisons](engineering/E39_Production/results_3242470/compare_vs_s.csv) · [pairing checks](engineering/E39_Production/results_3242470/) |
| 4.1.2 · Extreme upper quantiles | [Individual](engineering/E47_Extreme_Ours_n500/e47_run_ind.R) · [joint](engineering/E30_Joint/joint_run.R) · [staging](engineering/E47_Extreme_Ours_n500/e47_stage.sh) · [reader](engineering/E47_Extreme_Ours_n500/e47_read.R) | [Summary and per-fit results](engineering/E47_Extreme_Ours_n500/results_3253204/) · [earlier comparators](experiments/extreme_quantiles/tables_20261023/) |
| 4.2 · Updated computational cost | [Timing code](engineering/E46_Cost_Update/owls/fit.R) · [protocol](engineering/E46_Cost_Update/owls/PROTOCOL.md) | [Sweep times](engineering/E46_Cost_Update/owls/cost_scaling.csv) · [component shares](engineering/E46_Cost_Update/owls/shares_pct.csv) |
| 4.3 · Peak detection | [Data generation](engineering/E39_Production/e39_air_freeze.R) · [runner](engineering/E39_Production/e39_run.R) · [reader](engineering/E39_Production/e39_read.R) | [Accuracy by threshold](engineering/E39_Production/results_3242470/compare_air.csv) |
| 5.1 · SPod readings | [Fitting](engineering/E45_SPod_1Hz_Window/e45_run.R) · [reader](engineering/E45_SPod_1Hz_Window/e45_read.R) | [50 minutes](engineering/E45_SPod_1Hz_Window/results_3265072/) · [two hours](engineering/E45_SPod_1Hz_Window/results_3248670/) |
| 5.2 · Growth centiles | [Data and earlier joint example](applications/Growth/) · [new individual fits](engineering/E48_Growth_Rerun/) | [Current manuscript figures](paper/figures/) · [separate rerun](engineering/E48_Growth_Rerun/results_3273482/) |

The simulations use the truncated Gamma prior with κ = 0.001. In the extreme-quantile files, `k1e3` or the label `1e3` denotes this setting. The 1 Hz SPod fits use κ = 0.0001. For the exact run lengths and initialization see [Appendix C.6](paper/sections/appendix_pmala.tex).

### Reading the results

- **Interior quantiles.** The latest comparison combines updated Bayesian fits with three comparator methods. The [run record](engineering/E39_Production/results_3242470/) identifies the source of each column and the cases where only metrics survive.
- **Extreme quantiles.** Use the files ending in `k1e3` for the manuscript. The [run record](engineering/E47_Extreme_Ours_n500/results_3253204/) reports mixing diagnostics and the alternative prior setting. The [gallery](examples/gallery/) counts data sets with any crossing across all six levels.
- **Timings.** The files linked above cover a newer benchmark than the one in the earlier manuscript. Compare times on the same host. At 4,000 observations each comparator time comes from only two retained sweeps in one fit. The [timing record](engineering/E46_Cost_Update/owls/RESULTS.md) lists exclusions and hardware. Its orchestration scripts assume the original workstation.
- **Peak detection.** In the simulation, the main table uses class-averaged accuracy. At 500 observations only 91 of 100 series have both classes. The sensor example instead uses measured readings in uncalibrated counts.
- **Growth.** The original individual-fit and LMS plotting scripts are unavailable. The current paper retains their four PDFs. The joint example and the newer individual rerun use different fits, so neither regenerates those four PDFs exactly.

## Local commands

Run from the repository root. The first command uses base R with Cairo. The next three update tracked PDF files in `paper/figures/`. For the figure inputs and dependencies see the [figure index](paper/figures/).

```sh
Rscript --vanilla examples/gallery/draw.R
Rscript --vanilla paper/figures/make_interior_ratios.R
Rscript --vanilla paper/figures/make_scalability.R
Rscript --vanilla paper/figures/make_spod_window.R
(cd paper && latexmk -pdf main.tex)
```

## Proofs and supporting material

- [Theorem 1](lean/docs/RandLam_statements.md) and [Theorem 2](lean/docs/RandLamJoint_statements.md) have statement guides, assumption lists and links to the formalization. The [Lean instructions](lean/) cover the build and axiom checks.
- [Sampler code](method/) distinguishes current kernels from earlier standalone scripts. The [experiment index](experiments/) preserves the original campaigns and comparator implementations.
- [Application data](applications/) records the sensor windows and the source of the growth measurements. Third-party data retain their original terms.
- [Archive](archive/) contains historical experiments and manuscript material. Some raw draws, cluster task files and frozen inputs live outside this checkout. The saved summaries and plotting inputs above are the starting point for local reproduction.
