# applications/

Real-data analyses. Moved from `Data Applications/` as-is: the folder names inside are unchanged.

| Folder | What | Feeds paper |
|---|---|---|
| `Growth/` | Dutch growth data (`data/fdgs.csv`), joint P-MALA fit (`Growth_Joint_PMALA_k2.R`), checks, plots, `results_joint_k2/` | `data_application.tex` (boys), appendix (girls, LMS): figures `growth_pmala_*`, `growth_lms_*` |
| `Air Quality/` | raw SPod sensor CSVs (7 files), tracked in this private repository and dropped by the public build (H-RW); see `Air Quality/DATA.md` | `data_application.tex`: figures `spod_*` (the PMALA pair from `../paper/figures/make_spod_pmala_figure.R`, via the E-18 fits) |

Growth kernels: `Growth_Joint_PMALA_k2.R` and `Growth_Joint_checks.R` compile the canonical kernels in `../../method/joint/` and `../../method/individual/`.

## Open items (recorded, not fixed by E-03)

1. **Missing generators.** No script in the repo produces the figures `nile_*` (4 png + `nile_individual_sampler.pdf`; not used by the paper; now in `../archive/nile_figures/`), `spod_detrended_admm.png` and `spod_quantiles_admm.png` (the two PMALA `spod_*` figures come from `../paper/figures/make_spod_pmala_figure.R` since E-18), `growth_lms_*` (2 pdf), `growth_pmala_*` (2 pdf) and `scal_*` (4 pdf). The `growth_joint_*` figures in `Growth/results_joint_k2/figures/` come from `Growth_plots_k2.R` but have different names.
2. **Missing Nile data.** The Nile series (Cobb 1978) used for the `nile_*` figures is not in the repo.
3. **SPod data.** Superseded 2026-11-26 by E-18: `engineering/E18_Air_Refit/e18_prepare_spod.R` reads `S08_2018-06-15.csv` and forms the 10-second series of the paper. The other six days are read by no script. All seven stay tracked here; the public build (H-RW) removes them and ships the derived CSV with `engineering/H_RW/SPOD_DATA.md` as its `DATA.md`.
4. **Windows paths.** `../archive/munich_rent/code/Munich_PMALA_checks.R` contains a Windows home-folder path; the Munich checks are not runnable (historical). `Growth/Growth_Joint_checks.R` no longer does (E-22, 2026-12-02: it finds its folder from `--file`, `BQTF_GROWTH_DIR` or the working directory). `Growth/Growth_Joint_PMALA_k2.R` keeps a `C:/mingw64` compiler fallback, held open under the sampler freeze.
5. **Munich scripts** (moved to `../archive/munich_rent/code/` on 2026-11-26, W-08 M1) read `Simulations/Individual/` (old layout); they are historical and not maintained.
6. Question for Felipe: are the generators on the PC? If so, they go into `applications/` with a README. (Note 2026-12-02: E-01 transfers ran from Owls. Owls down since 2026-12-02; this is not running on the PC.)
