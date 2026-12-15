# Joint quantiles and air quality

Run the commands below from the repository root. To redraw all four images without fitting a model, use base R with Cairo support. Pass a directory to keep the tracked images unchanged.

```sh
Rscript --vanilla examples/gallery/draw.R my-gallery
```

## Fit the quantile fan

The [fit script](fit_fan.R) compiles the current C++ kernels in a temporary directory. It requires a C++17 toolchain and the [R dependencies](../../method/#dependencies). It uses the joint sampler on 400 simulated observations, with seed 31415 for data and 27182 for sampling.

```sh
Rscript --vanilla examples/gallery/fit_fan.R my-fit.csv
Rscript --vanilla examples/gallery/draw.R my-gallery my-fit.csv
```

The response combines a sinusoid, a localized peak, a dip and a final rise. The noise changes both scale and asymmetry along the grid. The nine columns `q05` to `q95` of [fan.csv](fan.csv) give posterior means at levels 0.05, 0.10, 0.20, 0.35, 0.50, 0.65, 0.80, 0.90 and 0.95. Ribbons span neighboring quantiles. Each line is a posterior mean. The ribbons describe variation in the response.

This example uses one short chain of 3,200 sweeps, discards the first 1,200 and checks the ordering of every retained draw before writing the means. It illustrates the algorithm. For inferential use, inspect chain convergence and use longer runs such as those in the [simulation study](../../REPRODUCING.md).

With no output arguments, the fit script replaces `examples/gallery/fan.csv`, and the [drawing script](draw.R) redraws the four PNGs in this directory. Fonts, compilers and numerical libraries may affect the exact output.

## Other figures

- **Crossings.** In each of the [six settings](../../engineering/E47_Extreme_Ours_n500/results_3253204/), the same 100 seeds appear in both rows, ordered left to right and then top to bottom. Each data set has 500 points. The script reads `cross_all6` once per seed and design from `ind_cross_k1e3.csv` and the six `joint_fits_k1e3_*.csv` files. A positive count means that at least one of the 15 pairs among the six fitted levels was reversed at some index. The color and shape encode this event, independent of its frequency. [Appendix D.2](../../paper/sections/appendix_simulations.tex) reports the mean number of crossings among the four highest levels.
- **SPod.** The [50-minute fit](../../engineering/E45_SPod_1Hz_Window/results_3265072/) supplies all 3,000 readings, the estimated 5th percentile and its pointwise 95% posterior interval. The amber region highlights 13:38–13:41. The inset magnifies 40 seconds around the largest reading. The highlighted period is a visual selection, without ground-truth plume labels.
- **Lean.** The diagram shows selected imports of [Final.lean](../../lean/BQTF/RandLam/Final.lean) and [Main.lean](../../lean/BQTF/RandLamJoint/Main.lean). The drawing script checks these dependencies against the source files.
