# What the clocks measure

The Owls experiment changes the individual sampler to production H+P2. The other two methods retain the implementation and settings in the laptop records (recovered by HQ). All three series in the comparison are newly measured here. The printed §4.2 table is transcribed separately in `laptop_reference.csv` for historical reference only. The scripts never read it. The S-signal, dense five-warm-up pilot in the repository's scalability folder has a different design.

## Inputs

Use the E39 H branch via the E33 library, its E-T21 harness priors and the H01 kernel from the E39 staging recipe. The manifest gives the exact source snapshot. After loading H, restore n, τ, seed and order, pass τ explicitly, and set KAPPA to 0.001. This produces the P2 floor 0.001 n^2.5. The design extends the constant to 250 and 4,000 for timing. In particular 4,000 lies outside P16. It makes no recommendation for production beyond P16.

Every method gets the VS signal, Gaussian errors with standard deviation (1 + (i/n)^2)/4, τ = 0.5 and order 2. The E31 generator and H's own generator must give identical responses. Data seeds are 1000 + replication. The October timing seeds 2000 + replication for H and 3000 + replication for both companions replace the E39 cell formula used by the previous H lead. Each retained comparison uses a newly started R process. Raw records include the y and final RNG hashes, using digest's R serialization. Equal hashes are checked across methods.

| n | H sweeps / excluded | H replicates | Each companion sweeps / excluded | Replicates per companion |
|---:|---:|---:|---:|---:|
| 250 | 30000 / 10000 | 3 | 35 / 5 | 3 |
| 500 | 30000 / 10000 | 3 | 23 / 3 | 3 |
| 1000 | 30000 / 10000 | 3 | 10 / 2 | 3 |
| 2000 | 30000 / 10000 | 3 | 4 / 1 | 2 |
| 4000 | 30000 / 10000 | 3 | 3 / 1 | 1 |

The recovered schedule explicitly gives the later replications and the single 4,000 companion. For the already-completed first companion replications at smaller n, use the same per-size counts as replication two. The historical H predecessor used 600 / 300. The longer H schedule is the full E39 production run. Chain zero starts at 1.01 times the floor. The fit uses 150 ADMM iterations, square-root metric, data pilot, learned σ, prior scale none, ASIS, no roughness move, and adaptation frozen after burn-in.

## Timing boundaries

- The wall clock reads Linux CLOCK_MONOTONIC. It makes no RNG calls. Load includes library loading. H kernel compilation or loading is a subset of load, measured around the production C++ loader. Cold compilation in the first reference process is in the environment record. The grid uses a shared Rcpp cache.
- Setup runs from entry into the fit through the first loop timestamp. For H it includes precomputing the line basis, the data pilot, allocation, initialization, runtime compilation of R code and garbage collection. Eigen time is nested within basis time and excludes the cross-product. The single end-of-burn line-rule evaluation, basis refresh and scale logging are measured separately. None of these one-time costs enter retained timing.
- For H, 200 optimization sweeps precede 9,800 adaptive burn-in sweeps and 20,000 retained sweeps. The warm move column is optimization, and the warm λ column includes the sufficient statistic while λ is held. There are no warm line calls. The successful line branch records the actual number of columns in the direction matrix. The H01 C++ loop draws once per column. The branch runs whenever the basis is present and the sweep exceeds 200 (H lines 777–778). The refresh at burn-in end (817–825) fixes q once using the latter half of post-warm burn-in. Direction counts are checked against the rule and execution on every sweep.
- The sampler's existing E33 timers and the additional loop marks are checked against an uninstrumented fit in a separate process at 250. Only the elapsed seconds field is removed for the equality test. The 650 / 500 H pilot and 12 / 3 companion pilots stay outside production. The marks are inserted in memory without changing sampler files.
- Onizuka uses the original multi-observation functions with sparse = TRUE, sig.init = c(1,1) and the original package attachment order. Matrix is loaded as a namespace. Base solve handles the precision. As in October, the precision expression is evaluated once into a local variable before solve. Assembly includes the weights. Inverse covers solve. Gaussian draw includes symmetrization, the right-hand side and MASS::mvrnorm. Storage and remaining latent draws are other. The first excluded sweeps contain setup effects and have no adaptive burn-in interpretation.
- Sweep time spans consecutive end marks, including loop overhead. The first starts at its own entry mark. H's refresh is removed from the first retained interval. Overhead and storage are other. H's separate λ and ASIS times are added for shares. Shares are calculated within each replication before taking component medians. The chart alone rescales those medians to 100%. The timing chart separates the companion markers slightly in the horizontal direction for readability.
- The body table uses the median of the retained arithmetic mean milliseconds per sweep within each fit, with min and max across fits. Ratios divide unrounded companion medians by unrounded H medians on Owls. A dagger indicates a single replicate. Pilot values, excluded attempts and laptop numbers never enter these calculations.
- Optional coda estimates are computed after timing for λ and for 41 evenly spaced trend coordinates (median of individual effective sizes). The denominator includes the H fit from setup through return, excluding package and kernel load. These single-chain diagnostics do not establish convergence or compare sampler efficiency.
