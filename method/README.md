# Sampler implementations

The [nine-quantile example](../examples/gallery/fit_fan.R) stages and compiles the current kernels in a temporary directory. To trace a paper result, use the [reproduction guide](../REPRODUCING.md). Each study supplies its own settings.

| Component | Source | Role |
| --- | --- | --- |
| Individual sampler | [R](../engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R) · [C++](../engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp) | Trend, latent variables, penalty, scale and line updates |
| Joint sampler | [R](../engineering/E30_Joint/sampler/Joint_Sampler_Floored.R) · [C++](../engineering/E30_Joint/sampler/prox_box_sqrt.cpp) · [box solver](joint/prox_box_metric.cpp) | Restrict each level to its neighbors and retain ordered draws |
| Prior settings | [Simulation runner](../engineering/E39_Production/e39_run.R) · [joint prior table](../engineering/E47_Extreme_Ours_n500/joint/harness_priors_k1e3.R) | Truncated Gamma prior, with κ = 0.001 for the simulations |
| Validation | [Sampler checks](../engineering/E32_Sampler_Check/) | Tests of the conditional draws, kernels and constraints |

## Dependencies

For the joint example use R 4.4 or newer, a C++17 compiler, and R packages `Rcpp`, `Matrix` and `glmgen`. In R, install the dependencies with the pinned revision of `glmgen`.

```r
install.packages(c("Rcpp", "Matrix", "remotes"))
remotes::install_github("glmgen/glmgen", ref = "9e6061503d6dd103712a0c07f6be7293c1c58aaf",
                        subdir = "R_pkg/glmgen", upgrade = "never")
```

## Earlier standalone implementations

The [individual](individual/Individual_Sampler_PMALA_Augmented.R), [joint](joint/Joint_Sampler_PMALA_Augmented.R) and [ADMM](admm_qtf/ADMM_QTF_Individual.R) scripts here support the earlier experiments. Their default priors differ from the manuscript's current settings. Keep the directory layout intact because the joint solver imports the individual kernel.

To test these earlier scripts from the repository root, install `clarabel` for the joint tests, then run each command in its own subshell.

```sh
(cd method/individual && Rscript Individual_Sampler_PMALA_Augmented.R test)
(cd method/joint && Rscript Joint_Sampler_PMALA_Augmented.R test_prox)
(cd method/joint && Rscript Joint_Sampler_PMALA_Augmented.R test)
```

## Bitwise tests and compiler flags
Some tests check exact (bitwise) identities, e.g. joint P1 "free box = unbounded kernel" and the J = 1 draw-for-draw check. They passed with the default flags on Owls until 2026-12-02. On 2026-12-02 all three test modes (individual `test`, joint `test` and `test_prox`) passed on NOTS at 882ec27, with GCC 14.3.0, R 4.5.2 and FMA contraction off (jobs 3037455 and 3037466). On compilers that contract floating-point expressions into FMA instructions by default (seen with GCC 14 on NOTS), P1 differs at 2e-16 and its bitwise assertion fails. That is a rounding difference, not a correctness one. To reproduce the bitwise tests there, build with FMA contraction off, through a user Makevars:
```
CXXFLAGS=-O2 -ffp-contract=off
CXX17FLAGS=-O2 -ffp-contract=off
```
(`export R_MAKEVARS_USER=/path/to/Makevars`). With that, `Rscript Joint_Sampler_PMALA_Augmented.R test_prox` prints "all optimisation-kernel tests passed" (E-03 smoke test, 2026-11-22).
