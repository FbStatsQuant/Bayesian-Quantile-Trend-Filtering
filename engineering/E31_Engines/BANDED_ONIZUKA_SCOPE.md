# Scoping note: an exact banded sampler for the Onizuka BQTF model (E31)

**Status:** scoping only (Stage A has since been built as `BQTF-function_banded.R`, see README.md; Stage B is not built). No implementation and no compute (nothing was run to write this). Every runtime figure below is an arithmetic estimate, not a measurement; the one measurement available is the audit's "7-9 minutes for 8,000 sweeps at n = 500".

**Source read:** `experiments/extreme_quantiles/packages/Extreme_Onizuka/source/BQTF-function.R`, the θ update and the rest of the sweep in `BQTF.MCMC.HS.multi` (lines 101-152) and `BQTF.MCMC.Lap.multi` (lines 243-288). The file is hash-pinned and is not edited by anything here.

**Why bother.** The audit puts n = 2000 at 8-10 hours per fit (10,000 sweeps), against an 8-hour limit. The cost is the dense θ step, which is O(n³) per sweep and is not needed: the θ precision matrix is banded.

## 1. Structure of the θ conditional

For θ | · the code builds (HS, lines 105-109; Laplace, 247-251):

- precision (up to the factor σ²⁻¹): $Q = D^\top W^{-1} D + \mathrm{diag}(c)$, with $W = \mathrm{diag}(w_i\,\tau^2_i)$ for HS (`ww*tau2vec`) and $W = \mathrm{diag}(w_i)$ for Laplace;
- $c_j = \frac{1}{t^2}\sum_{i:\,X_i = x_j} v_i^{-1}$ (a diagonal);
- $B_j = \frac{1}{t^2}\sum_{i:\,X_i=x_j}(Y_i - \psi v_i)/v_i$;
- draw $\theta \sim N(Q^{-1}B,\ \sigma^2 Q^{-1})$. The code forms $A = Q^{-1}$ by `solve`, symmetrises it, and calls `MASS::mvrnorm(1, A %*% B, sig2 * A)`.

**Band structure for k = 2 (`TForder = 2`).** $D$ stacks 3 initial-value rows and $n-3$ third-difference rows:

- the 3 initial rows are the unit vectors $e_1, e_2, e_3$;
- row $i$ of the third-difference block is supported on the four consecutive columns $i, i+1, i+2, i+3$ (the entries are $\pm 1,\ \mp 3,\ \pm 3,\ \mp 1$ times a constant: 2 for `X = 1..n`, $2n^2$ for `X = i/n`; the pattern does not change).

Hence $D^\top W^{-1} D = \sum_i w_i^{-1} d_i d_i^\top$ is a sum of rank-one terms, each touching a 4 × 4 block of consecutive indices. It is **banded with half-bandwidth $b = 3$** (seven non-zero diagonals): the three initial rows add only to the first three diagonal entries, and $\mathrm{diag}(c)$ adds to the main diagonal. This holds for any strictly increasing, distinct `location`, so it holds for both `X = 1..n` and `X = i/n`. It does not depend on the multiple-observations-per-location feature either, because that only enters through $c$ and $B$. For general $k$ the bandwidth is $k+1$.

$Q$ is symmetric positive definite whenever $c > 0$ and $W$ is finite and positive. The code guarantees both: $v \ge 10^{-6}$, $w \in [10^{-6}, 10^{6}]$, and for HS $\tau^2 \in [10^{-5}, 10^{5}]$.

## 2. Drawing θ exactly with a banded Cholesky

1. Build the three stored lower diagonals of $Q$ (4 numbers per row) directly from $w$ (and $\tau^2$), $c$ and the fixed row coefficients of $D$: $O(n b)$ work, no dense matrix. The row coefficients of $D$ are built once, directly, instead of by the dense loops of the pinned file.
2. Factor $Q = L L^\top$ with $L$ lower-banded (half-bandwidth 3). Tools, in order of preference:
   - **`Matrix`**: `Cholesky(Q, perm = FALSE, LDL = FALSE)` on a `dsCMatrix` (CHOLMOD). Natural ordering keeps the factor banded; the sparsity pattern is the same every sweep, so the symbolic step can be reused with `update()` (CHOLMOD) instead of refactoring from scratch. No compilation.
   - **`spam`**: `chol()` on a `spam` matrix; `rmvnorm.prec` does the draw. A second no-compilation option.
   - **LAPACK `dpbtrf` / `dpbtrs`** (band Cholesky, band solve): not exposed by base R; needs a small Rcpp file. The repository already compiles Rcpp on NOTS for `prox_admm_metric.cpp`. A hand-written 30-line banded Cholesky in C++ is an equally good route and avoids the BLAS dependency.
3. The mean: $\mu = Q^{-1}B$ by one forward and one backward banded solve ($L u = B$, $L^\top \mu = u$).
4. The draw: $\theta = \mu + \sigma\, L^{-\top} z$ with $z \sim N(0, I_n)$ (one backward banded solve). Then $\mathrm{Cov}(\theta) = \sigma^2 L^{-\top}L^{-1} = \sigma^2 Q^{-1}$, which is exactly the target; there is no approximation. The sample is exact, not a Gaussian approximation or a reordered sweep.

Pitfalls to handle in the implementation: with `Matrix` and a permuted factor, the solve needs the permutation applied on both sides (`perm = FALSE` avoids it); `A <- (t(A)+A)/2` symmetrisation is not needed; if the Cholesky fails ("not positive definite", from entries ranging over about $10^{-6}$ to $10^{6}$), stop with a clear error rather than falling back silently. The pinned code can fail in the same regime through `mvrnorm`'s eigenvalue check; the banded factor is the more robust of the two, which is one reason the validation compares draws, not failure behaviour.

## 3. Expected cost per sweep

**What the pinned sweep costs now (dense).** Per sweep, in flops:

| Step (HS lines 105-109) | Cost |
|---|---|
| `diag(1/(ww*tau2vec))`, an n × n allocation | $O(n^2)$ memory |
| `TD %*% diag(...) %*% D`, two dense products | $\approx 4n^3$ |
| `solve(...)`, LU with n right-hand sides | $\approx \tfrac{8}{3}n^3$ |
| `mvrnorm`: `eigen` (symmetric, with vectors) | $\approx 5$–$8\,n^3$ |
| `mvrnorm`: `vectors %*% diag(sqrt(ev), p)`, a dense product | $\approx 2n^3$ |
| Total | **roughly $15\,n^3$** |

The `sparse = TRUE` option does not help: `diag()` is dense, so the products and the inverse are still dense.

Scaling from the one measurement (about 60 ms per sweep at n = 500, i.e. 7-9 minutes for 8,000 sweeps) by $n^3$: about 0.5 s per sweep at n = 1000 and about 4 s per sweep at n = 2000, i.e. about 11 hours for 10,000 sweeps at n = 2000. This is an extrapolation and agrees with the audit.

**Banded θ step.** Formation, Cholesky and three banded solves are each $O(n b^2)$ or less: on the order of $100\,n$ flops in total, about $2 \times 10^5$ flops at n = 2000. The compiled part is microseconds; in R the call overhead (building the matrix, `Matrix` dispatch) dominates, about 0.2-1 ms per sweep. So the θ step goes from $O(n^3)$ to $O(n\,b^2)$, about $10^3$-$10^4$ times cheaper at n = 2000.

**But the sweep is then limited by the O(N) R-level loops (next section).** Estimates for the whole sweep, per stage (assuming 10-30 µs per R-level `rgig` call, which is an assumption and has not been measured):

| Per sweep | Pinned (dense) | Stage A: banded θ only | Stage B: A + vectorised loops |
|---|---|---|---|
| n = 500 | ~60 ms (measured) | ~5-30 ms | ~0.3-1 ms |
| n = 1000 | ~0.5 s (extrapolated) | ~10-60 ms | ~0.5-1.5 ms |
| n = 2000 | ~4 s (extrapolated) | ~30-130 ms | ~1-3 ms |
| **Whole-sweep speedup at n = 2000** | 1 | **~30-130×** | **~10³-10⁴×** |
| Speedup at n = 500 | 1 | ~2-10× | ~50-200× |
| 10,000 sweeps at n = 2000 | ~11 h | ~5-20 min | ~10-30 s |

These are **estimates**: the step-0 profile (below) replaces them. They suggest that the n = 2000 budget question (decision (e)) mostly disappears under Stage A, and entirely under Stage B.

## 4. Every other O(n²) or worse step in the sweep

Per-sweep (the loop body of lines 101-152 and 243-288):

| Step | Cost | Note |
|---|---|---|
| θ precision, `solve`, `mvrnorm` (HS 105-109, Lap 248-251) | $O(n^3)$ | the subject of this note |
| `A <- (t(A)+A)/2`, `A %*% B` | $O(n^2)$ | disappear with the banded solve |
| `sapply(split(vv^-1, X), sum)` and the same for `B` (105, 108, 247, 250) | $O(N \log N)$ plus $n$ closure calls | `split` makes a factor of `X` every sweep; replace by a precomputed index and `rowsum`/`tabulate`-style sums. With one observation per location this is the identity map |
| `for (i in 2:(n+1)) bb[...] <- Y[...] - th[i-1]` (116-118, 258-260) | $O(n)$ R loop | vectorise: `bb <- Y - th[idx]` with a precomputed `idx` |
| `tapply(bb2, 1:N, rgig, n=1, lambda=1/2, psi=cc)` for v (126, 268) | $N$ R-level `rgig` calls plus an N-level factor | the dominant remaining cost after the θ step |
| Laplace: `tapply(bb[...], 1:(n-k-1), rgig, ...)` for w (275) | $n-k-1$ R-level `rgig` calls | doubles the above for Laplace; HS draws w with a vectorised `rinvgamma` (133-134) |
| `th.pos[k,] <- th` | $O(n)$ strided write | the output matrix is `mc × n`: 160 MB at n = 2000, 10,000 sweeps; it is never thinned |
| `sig.pos[k] <- sig2` | $O(1)$ amortised | the vector grows; `sig.pos` is not returned |

Setup, once per call (not per sweep, but also O(n³) or O(n²) in the pinned file):

| Step | Cost |
|---|---|
| `subset(Data, X == location[i])` for each of n locations (31-37, 175-181) | $O(n^2)$ |
| nested `for (i in 1:n-1) for (j in 1:n)` filling `D1` (46-55, 190-199) | $n^2$ R-level iterations: seconds at n = 2000 |
| dense `D2`, `DD` from products of dense matrices (65-71, 209-215) | $O(n^3)$, a few seconds at n = 2000 |

Not a cost issue, noted for completeness: the GIG(1/2) draws can be vectorised exactly. If $X \sim \mathrm{GIG}(\lambda, \chi, \psi)$ then $1/X \sim \mathrm{GIG}(-\lambda, \psi, \chi)$, and $\mathrm{GIG}(-1/2, \chi', \psi')$ is the inverse-Gaussian law with mean $\sqrt{\chi'/\psi'}$ and shape $\chi'$. So $v_i$ and the Laplace $w_i$ can be drawn as reciprocals of vectorised inverse-Gaussian draws (e.g. the Michael-Schucany-Haas transform in a few lines, or `statmod::rinvgauss`). I checked the identity algebraically; the implementation must check it numerically against `GIGrvg::rgig` moments. The final GIG draw in the Laplace sweep (`gam`, lambda = n − k − 3/2, line 280) is a single scalar draw and stays as it is.

**Order of work.** Stage A (banded θ, same everything else) is already worth most of the gain at n = 2000. Stage B is only needed to make n = 2000 cheap and to make the HQ pilot loop fast.

## 5. Validation plan against the pinned file

Bit-identity is impossible once the RNG usage changes (Cholesky and `eigen` map the same normals to different θ, and the draw order changes). The plan is statistical and has three layers. The pinned file is the reference throughout. Keep the pinned conditionals as they are (including the shape-1/2 updates, flagged as decision (a)); expose the shape as a parameter defaulting to the pinned 1/2, so that the banded copy matches the reference exactly and decision (a) stays independent.

**Layer 0: unit checks (no MCMC).** At n = 50: the directly built band of $D^\top W^{-1}D$ equals the dense $D^\top \mathrm{diag}(1/w)\, D$ built the pinned way, for random $w$, for `X = 1..n` and `X = i/n`; the pinned `D` equals the direct banded `D`.

**Layer 1: the θ conditional itself (strongest, cheap).** At n = 500, take one full state $(v, w, \tau^2, \sigma^2)$ (for example the state at sweep 5,000 of a pinned run, or a state generated by a short pinned run). Compute $Q$, $\mu = Q^{-1}B$ densely once. Draw $M = 20{,}000$ values of θ with the banded routine (and, as a control, with the pinned `mvrnorm`). Check:
- the per-coordinate mean error $z_j = (\bar\theta_j - \mu_j)/\sqrt{\sigma^2 (Q^{-1})_{jj}/M}$: all $|z_j| < 4$ and about 5% above 2 (both routines);
- the Mahalanobis statistic $\sigma^{-2}(\theta-\mu)^\top Q(\theta-\mu) \sim \chi^2_n$: its mean over draws is n and its variance 2n, within Monte-Carlo error;
- the empirical covariance of a 41-coordinate subset against $\sigma^2 Q^{-1}$ (entrywise relative error against the Monte-Carlo error).
This isolates the θ step from every other source of difference, with no MCMC noise.

**Layer 2: full chains, n = 500.** Fixed data seeds (1 and 2), baseline VS, τ ∈ {0.05, 0.50, 0.95}, both priors (HS, Laplace). For each cell run $K = 4$ independent chains of each sampler (pinned and banded), 10,000 sweeps with 3,000 burn-in (the config's setting), dispersed MCMC seeds. Compare, at the 41 ESS coordinates:
- posterior mean and posterior sd of θ_j: the difference between the pooled pinned and banded values, divided by its Monte-Carlo standard error (from the ESS and the between-chain spread): all $|z| < 4$ and at most about 10% above 2 (coordinates are correlated, so do not read 5% literally);
- the 0.025 and 0.975 pointwise quantiles, the same way;
- run-level summaries: MSE to the truth, coverage and MCIW; the difference lies within the spread of the K chains;
- ESS per coordinate: similar (the banded sampler targets the same chain, so its mixing is the same; a large difference signals a bug);
- the banded copy also returns σ² (the pinned file does not): report σ² only for the banded sampler and compare its range with the pinned σ² implied by the residuals, or compare σ² after a one-line wrapper edit of a *copy* of the pinned file (never the pinned file itself).

If Layer 1 passes and Layer 2 fails, the problem lies outside the θ step (a vectorised draw or an index change in Stage B): bisect Stage A and Stage B against the pinned file separately. Run the layers after Stage A and again after Stage B.

**Compute for Layer 2 (NOTS, not the PC):** the pinned arm is the only expensive part. 2 data seeds × 3 τ × 2 priors × 4 chains = 48 pinned runs at about 10 minutes (n = 500, 10,000 sweeps) = about 8 core-hours; the banded arm is negligible. A NOTS batch needs the usual coordination with the SMC thread (E28).

## 6. Effort estimate

Human working hours (compute time excluded), one engineer:

| Item | Hours |
|---|---|
| Step 0: profile one pinned sweep at n = 500 on NOTS (one short job) and read the split; replaces the estimates above | 1 |
| Stage A: a copy of `BQTF-function.R` as `BQTF_banded.R` (new name, pinned file untouched), direct banded `D`, banded Cholesky draw (`Matrix`), shape parameter, the flag to return σ², unit checks (Layer 0) | 5-7 |
| Layer 1 test script and a run (a few seconds of compute) | 2 |
| Stage B: vectorise `split`, the `bb` loop, the two GIG draws (with a numerical check against `rgig`); re-run Layers 0-1 | 3-5 |
| Layer 2: manifest, the 48-task NOTS batch, the reader and the comparison tables | 4-6 |
| Integration into the E31 Onizuka worker (a flag or a second worker name) and README, plus a size-2000 timing job | 2 |
| **Total** | **about 17-23 hours** (Stage A alone, with its validation: about 10-13) |

**Dependencies and decisions that this scope leaves open:**
- decision (a) (shape-1/2 vs shape-1 updates) is independent: the banded copy carries the shape as a parameter;
- decision (b) (sweep count) is independent, and under Stage A or B the sweep count stops being constrained by the n = 2000 time limit;
- editing the pinned authors' file is not needed (the banded sampler is a copy); using the banded sampler for production, however, changes the engine from the authors' file to a derived one, which is Felipe's decision (the same kind of decision as the shape update). The validation above is what would support that decision.
