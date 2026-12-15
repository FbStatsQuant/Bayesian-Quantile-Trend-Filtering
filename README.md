# Bayesian Quantile Trend Filtering

**[Paper](paper/main.pdf) · [Quick start](#quick-start) · [Samplers](method/) · [Reproduce the results](REPRODUCING.md) · [Lean proofs](lean/)**

Estimate how the center and tails of a distribution change along an ordered series. Fit one quantile at a time, or fit several together so their curves stay in order in every posterior draw.

![Nine fitted quantiles spread out and narrow along a simulated signal. The white median follows a sharp central peak.](examples/gallery/fan.png)

*Nine quantiles of a simulated series. The white line tracks the median. Each ribbon spans two neighboring quantile estimates.*

[Bayesian Quantile Trend Filtering via Proximal Mappings](paper/main.pdf)<br>
Felipe Bedoya · Eric C. Chi · Meng Li

## Why fit quantiles together?

A fitted 99th percentile can fall below the 98th when the two are estimated separately. The joint sampler restricts each trend to the space between its neighbors. This enforces ordering during sampling, including where few observations reach the upper tail.

![Each grid shows 100 data sets. Separate fits crossed in 561 of 600 data sets. All joint fits stayed ordered.](examples/gallery/crossings.png)

We checked all pairs of posterior means at six levels from 0.90 to 0.99. Separate fits crossed in 561 of 600 simulated data sets. The joint fits stayed ordered in all 600. [Counting rule and inputs](examples/gallery/#other-figures).

## Finding peaks in air-quality data

A sensor records both short peaks and a slowly drifting baseline. In this 50-minute window, the largest reading reaches 1,899 counts. The estimated 5th percentile at that second is about 1,532 counts. Subtracting it leaves a spike of about 367 counts.

![One-second SPod readings with a teal baseline under two peaks. The inset shows the baseline and its pointwise posterior interval.](examples/gallery/spod.png)

[Sensor data and fitted curves](engineering/E45_SPod_1Hz_Window/results_3265072/) · [Peak detection simulation](engineering/E39_Production/results_3242470/compare_air.csv) · [Applications](applications/)

## Posterior contraction in Lean

Theorem 1 establishes contraction at a single quantile. Theorem 2 gives the same rate simultaneously at finitely many ordered levels. For second-order trend filtering the rate is $n^{-5/6}$ in the paper's loss. Both results allow random penalties under the paper's prior conditions and hold the likelihood scales fixed. The numerical experiments also sample the scales.

![Selected Lean modules feed the single-level proof, which the joint proof uses together with the product posterior, sup-norm and constraint results.](examples/gallery/proofs.png)

| Result | Statement and assumptions | Lean proof |
| --- | --- | --- |
| Theorem 1 | [One level](lean/docs/RandLam_statements.md) | [`rand_main_theorem`](lean/BQTF/RandLam/Final.lean) |
| Theorem 2 | [Ordered levels](lean/docs/RandLamJoint_statements.md) | [`rand_joint_theorem`](lean/BQTF/RandLamJoint/Main.lean) |

[Build the proofs](lean/#build-and-check) · [Inspect the axiom checks](lean/AxiomCheck.lean)

## Quick start

From the repository root, redraw all four figures with base R and Cairo. This reads the saved estimates and takes a few seconds.

```sh
Rscript --vanilla examples/gallery/draw.R my-gallery
```

To run the joint sampler on the simulated series, follow the [installation instructions](method/#dependencies), then run the [nine-quantile example](examples/gallery/fit_fan.R). The optional output path keeps your results separate from the saved fit.

```sh
Rscript --vanilla examples/gallery/fit_fan.R my-fit.csv
Rscript --vanilla examples/gallery/draw.R my-gallery my-fit.csv
```

See the [example guide](examples/gallery/) for the data generator, seeds, run length and checks.

## Code and results

The individual sampler uses a proximal Metropolis-adjusted Langevin step to update the trend. On one Xeon Gold 6148 core, a retained sweep took a median of 5.18 ms at 250 observations and 99.59 ms at 4,000. These [updated timings](engineering/E46_Cost_Update/owls/PROTOCOL.md) use the current sampler and supersede the laptop benchmark in the earlier manuscript.

| I want to… | Start here |
| --- | --- |
| Inspect the sampler implementations | [Individual](engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R) · [Joint](engineering/E30_Joint/sampler/Joint_Sampler_Floored.R) · [C++ kernels](method/) |
| Trace the experiments to their scripts and results | [Reproduction guide](REPRODUCING.md) · [Experiment index](experiments/) |
| Redraw the manuscript figures | [Figure sources](paper/figures/) |
| Build the manuscript | [LaTeX instructions](paper/) |

## Citation and license

Please cite the [manuscript](CITATION.cff) if you use this work. The [MIT license](LICENSE) covers the software. The authors reserve rights to the manuscript. Third-party data retain their original terms.
