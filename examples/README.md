# examples/

**Status:** DONE. **Owner:** Writing (W-08); the fit curves come from Engineering (E-20). The hero image `readme_figures/reference_outputs/readme_combined.png` is shown on the root `README.md` and must not move. The map of the whole repository is `hq/REPO_MAP.md`.

The figure on the front page of the repository, with the script that draws it and the saved curves it is drawn from.

| Path | What |
|---|---|
| `readme_figures/README.md` | How the figures are drawn, the flags, the panels |
| `readme_figures/make_readme_figures.R` | Draws the figures from saved curves. It fits nothing and runs in under 30 seconds |
| `readme_figures/reference_outputs/` | The images only: `readme_combined`, `readme_hero_vs`, `readme_growth_boys`, `readme_growth_girls`, each as PNG and PDF. The curves they are drawn from are not in this folder: see below |

## Made by

W-08 (`8be4523`, first commit, to `b291029`). The curves of the hero panel are `engineering/E20_Showcase/curves.csv` (E-20). The growth panels are drawn from `applications/Growth/results_joint_k2/{boy,girl}/posterior_summary.csv` and `applications/Growth/data/fdgs.csv`. The README hero band is an in-sample fraction, not coverage (owner rule W7).

## Superseded by

Nothing.
