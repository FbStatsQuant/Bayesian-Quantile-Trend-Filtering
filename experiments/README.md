# Experiments

The [reproduction guide](../REPRODUCING.md) maps the manuscript to scripts, saved estimates and tables. The original campaign directories below retain their historical paths and checksums.

| Study | Scripts | Summaries |
| --- | --- | --- |
| Interior quantiles and peak detection | [Simulation code and manifests](../engineering/E39_Production/) | [Final tables](../engineering/E39_Production/results_3242470/) |
| Extreme upper quantiles | [Individual and joint runs](../engineering/E47_Extreme_Ours_n500/) | [Estimates, crossings and diagnostics](../engineering/E47_Extreme_Ours_n500/results_3253204/) |
| Computational cost | [Timing and validation](../engineering/E46_Cost_Update/owls/) | [Per-sweep timings](../engineering/E46_Cost_Update/owls/cost_scaling.csv) |

## Historical provenance

The following inventory describes earlier manuscript versions. Table labels, run settings, and missing-file notes refer to those versions. Some comparator results are still used in the current analysis. Preserve the frozen packages and their checksums when working with earlier results.

| Paper item (label) | In | Produced by |
|---|---|---|
| Table `tab:vs_int_mse` (VS, interior levels, MSE) | `simulations.tex` | Bayesian-PMALA rows: the E-14 rerun, `../engineering/E14_Inner_Rerun/` (runner `e14_run.R`, table builder `e14_tables.R`, fragments `out/*_int_*.tex`; inserted into the paper in 1a4149e from a9bcabe). Competitor rows are copied from the published campaign: `interior_quantiles/individual_nots_20261003/` (`paper_reference/`; builder `deployment/paper_mse_tables.py`). Joint reference: `interior_quantiles/joint_nots/paper_reference/{interior_tables_long.csv, provenance.txt}` |
| Table `tab:s_int_mse` (S, interior levels, MSE) | `simulations.tex` | same as above |
| Tables `tab:vs_int_mad`, `tab:vs_int_mciw`, `tab:s_int_mad`, `tab:s_int_mciw` | `appendix_simulations.tex` | same as above |
| Tables `tab:vs_ext_upper_mse`, `tab:s_ext_upper_mse` (extreme upper levels, MSE) | `simulations.tex` | `extreme_quantiles/packages/{Extreme_Individual, Extreme_Joint_Sampler, Extreme_Onizuka, Extreme_admm}`; tables `extreme_quantiles/tables_20261008/`, `tables_20261023/` (`mse_consolidated_oct7.*`, `gen_tex.R`), `tables_4lev_20261023/` (4-level vs 6-level) |
| Tables `tab:vs_ext_upper_cross_nb`, `tab:s_ext_upper_cross_nb`, `tab:vs_ext_upper_cross_all`, `tab:s_ext_upper_cross_all` (crossings) | `appendix_simulations.tex` | `extreme_quantiles/tables_20261008/crossings_*.csv/.tex` |
| Six-level VS joint run (0.90 to 0.99, 100 seeds), SUPERSEDED | none: no number in the current paper comes from it (Writing check 2026-12-02); the joint rows of Tables 3–4 and the crossing tables come from the October 7 run of `extreme_quantiles/packages/Extreme_Joint_Sampler` (VS and S), above | Kept as the earlier record: `joint_upper_levels/runs/VS_upper6_100seeds_Rdefaults_b001_20261002/` (`summary/`, `analysis/`, `paper_reference/table2_mse.csv`); package files in `joint_upper_levels/`; notes `archive/paper/history/joint_extreme_results_20261002/` |
| Table `tab:air_n500` (air simulation, n = 500) and Table `tab:air_paired` | `air_simulation.tex`, `appendix_simulations.tex` | Since E-18 (2026-11-26): `../engineering/E18_Air_Refit/results_a0_n/` (`paper_air_table.csv`, `paired_pmala_minus_admm.csv`, `per_fit.csv`; builder `../engineering/E18_Air_Refit/e18_paper_air.R`; ADMM τ=.05 seed 62 timed out, see `discarded_reps.csv`). The October drivers remain as the earlier record: `air_simulation/drivers/{individual_air_sim.R, admm_air_sim.R}`; Onizuka-Laplace add-on (its per-seed records feed the E-18 table) `air_simulation/onizuka_laplace_20261023/` (`attempt_*/summary.csv`, `per_task_metrics.csv`, `tables/`; code in `package_stage/`; build record `BUILD_REPORT.md`); notes `archive/paper/history/air_*` |
| Table `tab:cost_scaling`, Figures `fig:cost_scaling`, `fig:cost_breakdown` (`scal_time.pdf`, `scal_breakdown.pdf`) | `scalability.tex` | [Historical benchmark record](scalability/README.md). The [paper's cost table](../paper/sections/scalability.tex) is authoritative. Generators of `scal_*.pdf` are not in the repo (open item) |
| Table `tab:pmala_variants` | `appendix_pmala.tex` | `interior_quantiles/individual_nots_20261003/paper_reference/appendix_pmala.tex` (and the 2026-09 variant study in `archive/paper/history/`) |
| Figures `growth_pmala_*`, `growth_lms_*` | `data_application.tex`, appendix | data and fits in `applications/Growth/` (the `growth_joint_*` figures there are the generated ones; the `growth_pmala_*`/`growth_lms_*` generators are missing) |
| Figures `spod_detrended_pmala.png`, `spod_quantiles_pmala.png` | `data_application.tex` | `../paper/figures/make_spod_pmala_figure.R`, from the E-18 curves `../engineering/E18_Air_Refit/results_a0_n/spod_curves.csv` |
| Figures `spod_detrended_admm.png`, `spod_quantiles_admm.png`; `nile_*` (not used by the paper; now in `../archive/nile_figures/`) | `data_application.tex` | no generator in the repo, and no Nile data; see `applications/README.md` |

### Earlier folders

| Folder | Content |
|---|---|
| `interior_quantiles/individual_nots_20261003/` | NOTS package of the individual-sampler campaign (VS and S, interior levels) with `S_b00005/`, `S_b0001/`, `VS_b0001/` sub-packages |
| `interior_quantiles/joint_nots/` | earlier joint interior-level package, `paper_reference/` |
| `extreme_quantiles/` | four NOTS packages (`packages/`), three table folders, `DEPLOYMENT_NOTES.md` (issues log), `tables_20261023/gen_tex.R` |
| `joint_upper_levels/` | SUPERSEDED by the October 7 joint run in `extreme_quantiles/` (no paper number comes from it): joint six-level package and run `VS_upper6_100seeds_Rdefaults_b001_20261002`; the 10.8 MB monitor log is on the PC (`MONITOR_LOG_POINTER.md`) |
| `air_simulation/` | Brantley-style air-quality simulation: drivers, Onizuka-Laplace add-on |
| [`scalability/`](scalability/README.md) | historical time-per-sweep benchmark and unused figures |
| (`pilots/`) | moved to `../archive/pilots/` on 2026-12-02 (HQ-organizer M2): small pilot runs (n = 500, seed 1) that no table or figure of the paper uses |
