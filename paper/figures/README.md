# Paper figures

**Purpose.** The figure files that the paper includes (Growth, scalability and SPod), and the script that draws the PMALA SPod figure (`paper/README.md:28` lists the figures the paper includes).

**Status.** ACTIVE. `make_spod_pmala_figure.R:1` says it draws the Section 4.4.1 figure. The five Nile figures are no longer here: they moved to `archive/nile_figures/` (`archive/README.md:10`). The move was an organiser move; its commit is `25976fe` (2026-12-02).

**Key files.** 11 tracked.
- `make_spod_pmala_figure.R`: draws `spod_*_pmala.png` from the E-18 export (lines 1–2, 19).
- `growth_pmala_boys.pdf`, `growth_pmala_girls.pdf`, `growth_lms_boys.pdf`, `growth_lms_girls.pdf`: the Growth figures.
- `scal_time.pdf`, `scal_breakdown.pdf`: the scalability figures.
- `spod_detrended_pmala.png`, `spod_quantiles_pmala.png`: script output.
- `spod_detrended_admm.png`, `spod_quantiles_admm.png`: ADMM benchmark figures with no generator in the repo (`applications/README.md:14`).

**Made by.** Newest commit `25976fe` (2026-12-02, the Nile move). Oldest commit `cf8df62` (2026-11-22, the rename from `Project_Paper/`). Owner: Writing.

**Superseded by.** The Section 4.4.1 figure was redrawn in `9bedeaf` (2026-11-26), replacing Engineering's PDF (commit message).

**Notes.** There is no Nile data in the repo (`applications/README.md:15`).
