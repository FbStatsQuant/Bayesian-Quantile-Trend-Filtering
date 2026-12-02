# paper/

The manuscript "Bayesian Joint Quantile Trend Filtering via Proximal MCMC with Sequential Gibbs Sampling" (Bedoya, Li, Chi).

**Licence note.** The manuscript text (everything under `paper/`) is all rights reserved until publication. The MIT licence at the repo root covers the code only.

## Build

```sh
cd paper
latexmk -pdf main.tex        # uses ./latexmkrc;  or compile.bat on Windows (pdflatex, bibtex, pdflatex x2)
```

Needs `algpseudocode` (algorithmicx), `bbm`, `bbold` (a user texmf install is enough). `main.pdf` is tracked as the current build; the other LaTeX artifacts are git-ignored.

**MiKTeX.** The build uses `bbold` at 10.95 pt and 14.4 pt (`bbold11`, `bbold14`). MiKTeX ships no METAFONT driver for those sizes, so the first build stops with "Font U/bbold/m/n/10.95=bbold11 ... not loadable". To fix it once per machine:
1. Install the MiKTeX package `sauter`.
2. In the MiKTeX user font tree, add `fonts/source/jknappen/sauter/b-bbold.mf`. Use the same lines as `bbold10.mf`, with `input cmr10;` replaced by `input b-cmr;`.
3. Run `initexmf --user --update-fndb`, then `miktex-maketfm bbold11` and `miktex-maketfm bbold14`.

TeX Live needs none of this.

## Contents

| Path | What |
|---|---|
| `main.tex`, `sections/` | 15 section files: `main.tex` inputs 11 (abstract, five main sections, five appendices), and `numerical.tex` inputs the other 4 (`simulations`, `scalability`, `air_simulation`, `data_application`) |
| `references.bib` | the bibliography actually used (the stale `sections/references.bib` was removed after merging its 3 unique keys) |
| `figures/` | the 10 figures that the paper includes (`growth_*` 4, `scal_*` 2, `spod_*` 4); the five `nile_*` files that no section includes were moved to `archive/nile_figures/` (HQ-organizer M1); and `make_spod_pmala_figure.R`, which draws `spod_detrended_pmala.png` and `spod_quantiles_pmala.png` from the E-18 export `engineering/E18_Air_Refit/results_a0_n/spod_curves.csv` |
| (`history/`) | moved to `archive/paper/history/` on 2026-12-02 (HQ-organizer M3): dated edit-session notes (`*_2026MMDD/`), `noncrossing_review/`, `TODO_2026-03.txt`. Old-paper PDF snapshots were removed (they are in git history only if the history was not rewritten) |

Unreferenced figures moved: `munich_*` to `archive/munich_rent/figures/`, `cost_scaling.*`, `scal_speedup`, `scal_pmala_per_obs` to `experiments/scalability/figures_unused/`.

Where the numbers come from: `experiments/README.md` (table and figure index).
