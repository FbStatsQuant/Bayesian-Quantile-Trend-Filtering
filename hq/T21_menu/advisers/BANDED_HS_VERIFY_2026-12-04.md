**HS diagnosis upheld.** The pinned θ update fails on the saved HS state. Its error plausibly explains the six failed HS cells.  
**Banded θ update endorsed.** Its mean and covariance match the intended conditional for both priors in exact arithmetic.  
**Cycle recommendation.** Use the banded engine for both priors once HQ documents and approves a revised validation basis. Job 3078464 retains its failed verdict.  
**Laplace needs a targeted rerun.** The left-boundary result crosses the registered limit. The successful fixed-state check used a different baseline.

## Which conditional is being drawn?

Both samplers target θ conditional on the current state with mean μ solving Qμ = B and covariance σ²Q⁻¹.
For quantile p, both use t₂ = 2/[p(1−p)] and ψ = (1−2p)/[p(1−p)]. At each location they sum 1/(t₂v) for c and (y−ψv)/(t₂v) for B.
The precision before division by σ² is Q = D′W⁻¹D + diag(c). For order 2 the first three rows of D anchor θ₁, θ₂, θ₃.
Both priors use Wᵢ = wwᵢ there. The remaining rows use wwᵢτ² for HS and wwᵢ for Laplace. The sparse difference coefficients expand the same pinned products.

The banded code forms Q from the cross-product of W⁻¹ᐟ²D. It requests LL′ with natural ordering (`perm = FALSE, LDL = FALSE`), so there is no permutation to undo.
The full factor solve gives μ. The `Lt` solve gives L⁻ᵀz for standard normal z. Multiplying by √σ² gives covariance σ²L⁻ᵀL⁻¹ = σ²Q⁻¹.
The first-sweep energy check would catch many factor-order mistakes. The factorization and solve identities establish the result.

## What the saved diagnostics establish

Part 2 rebuilds Q from the pinned dense D and the same saved weights, v and σ² used for both arms. With one observation per index its B agrees with the sampler's grouped B.
For r = θ−μ, r′Qr/σ² has a χ² distribution with n degrees of freedom. The score multiplies by the independently assembled Q and never uses the dense inverse.
Both arms are centered on the banded solve. This tests the pinned mean and covariance jointly, while giving no independent test of banded mean accuracy.
The scaled residual in Qμ = B is 1.38×10⁻¹⁶ for banded and 6.29×10⁻⁶ for pinned. Ill-conditioning limits what a small residual establishes about forward error.

At the saved HS state, the normalized energy mean and variance are 1.001 and 1.043 for banded, versus 250.287 and about 4,475 for pinned (2,000 draws, n = 500).
The score tests aggregate energy. Directional errors can escape it, and the dense quadratic form is susceptible to cancellation. A cross-check could sum (Dr)ᵢ²/Wᵢ + cᵢrᵢ² before division by σ².
The unit script separately tests coordinate means and a 41×41 covariance block on milder states. The fixed-θ check compares the full σ² trace and terminal latent blocks after 20 sweeps in two configurations per prior, with maximum reported relative discrepancy 1.2×10⁻¹³.

The HS floors permit 1/(wwᵢτ²) up to 10¹¹. The saved state reaches 9.74×10¹⁰ and κ(Q) ≈ 1.28×10¹³.
Pinned computes a dense inverse, symmetrizes it to A, and uses AB and σ²A in `mvrnorm`. Already before sampling, max|QA−I| = 943,157.
A has three negative eigenvalues and its minimum is −1.08×10⁻¹², whereas the target minimum is positive, about 6.48×10⁻¹⁴. The eigen draw clips tolerated negatives to zero.
This locates a defect in the dense path. The log does not apportion the excess energy among mean error, covariance error and clipping. One banded-chain state demonstrates failure there, without measuring its frequency across the grid.

## Decision for HQ

Use the description **“Onizuka et al.’s published sampler with an exact Cholesky θ update, retaining its auxiliary updates and numerical clamps.”** This limits the exactness claim to θ and identifies the comparator implemented.
Pinned HS agreement is an unsuitable acceptance criterion once the reference fails its own conditional. Record that finding and HQ’s decision alongside the original rule and verdict before production.

For Laplace, S/Normal at p = 0.50 gave pinned minus banded −0.00715 at j = 1 (z = −4.903, limit 4.5). The fixed-state Laplace energy means of 1.003 and 1.001 came from VS/Normal.
With four chains per arm, the reader averages chain means equally but uses pooled ESS for their uncertainty. Unequal chain efficiencies can understate that uncertainty.
Use the planned independent pinned-versus-pinned control and compare the new pinned chains with banded on the same S data. Report the signed endpoint difference and between-chain uncertainty alongside the original statistic. If the discrepancy persists, test the conditional on an S-cell state before clearing Laplace.

Static review of the two sampler sources, `banded_diagnose.R`, diagnostic job 3080615, the unit-check script, the validation readers, and job 3078464’s saved results and registered README rule.
