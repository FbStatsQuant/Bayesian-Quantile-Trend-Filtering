# Exact moves for the roughness / λ direction (G2) · Theory draft · PRE-REVIEW

Requested by HQ on 2026-12-03, after the VS n = 4000 shift test (e8a6c0f) failed. This is a proposal only. Nothing is built or run until HQ approves.
Status: Theory draft v0, sent to Engineering for a feasibility and cost check. The final version goes to HQ after their reply.

## 1. What the data say

| Run | θ ESS / 20k | ‖Dθ‖₁ ESS / 20k | λ ESS / 20k |
|---|---|---|---|
| n = 1000, **λ fixed** (R2, cap fix), λ ∈ {1e3, 1e4, 1e5} | 247 – 2340 | **70 – 100** | — |
| n = 4000, λ learned, published settings + cap fix | 119 (p05 51) | 272 | 354 |
| n = 4000, λ learned, cap (published) | 10 (p05 3) | 685 | 807 |

Reading:
- **‖Dθ‖₁ is slow even with λ fixed** (R2), while the θ coordinates mix well there. So the slow mode is not only the λ–θ coupling, which Block 3b (ASIS) was built for. It sits inside the θ block itself: the overall **amplitude of the roughness**, U = ‖Dθ‖₁, a sum of m ≈ n terms. Local P-MALA steps change it only slowly, the usual slow "radial" mode of Langevin samplers on Laplace-type targets.
- The cap arm's higher λ and U ESS is an artefact. With θ frozen (ESS 10), the conjugate λ | θ draws look nearly iid around a conditional that does not move.
- At n = 4000 the fix arm's θ ESS (119) is far below the n = 1000 fixed-λ values. The data do not yet show whether that comes from n-scaling or from λ being learned (see the diagnostic D1 in §4).

## 2. What the sampler already has (engineering/E21_Hier_Lambda/sampler/)

- **Block 3:** the conjugate λ | θ draw (truncated for P1/P2).
- **Block 3b, generalised ASIS** (`asis_step`, E-10). It holds p = Pθ fixed, where P projects onto a q-dimensional cubic-spline space S that contains the degree-≤k polynomials, and rescales v = θ − p with λ (θ → p + (λ/λ′)v). This is a 1-D slice draw. The default q grid is `"fixed"` = {10, 20, 40}, cycled one q per sweep, and **does not grow with n**.
- Off by default: `block_step` (spline-subspace move), `line_sweep_c` (fix L, exact line draws on fixed smooth directions) and `null_gibbs`.

ASIS moves along λ·v = const, and the conjugate draw moves λ at fixed v. **No move changes the roughness amplitude at fixed λ**, and that is exactly the direction R2 shows to be slow.

## 3. Proposed moves (all exact; all are group moves in the sense of Liu & Sabatti, 2000)

Notation: P is a **fixed** linear projection onto S (dim q, S ⊇ null(D)). p = Pθ, v = θ − p, θ(s) = p + e^s v. Conditional on (z, σ): a_i = 1/(t2 σ z_i), r_i = y_i − ψ z_i, lik(θ) = Σ a_i (θ_i − r_i)²/2, W(s) = ‖D p + e^s D v‖₁, m = n − k − 1, A = a0 + m. b* is b0 for G and P1, b0 n^{−r} for P2, and the current b for BP (conditional on b).

**M1 · Amplitude move at fixed λ** (every arm, including DET and fixed-λ diagnostics). Draw s by a stepping-out slice sampler from

  log g₁(s) = (n − q) s − λ W(s) − lik(θ(s)),

then set θ ← θ(s). The term (n − q)s is the Jacobian of v ↦ e^s v on the (n − q)-dimensional complement, with Haar measure ds. Each density evaluation costs O(n). This is `asis_step` with λ held fixed and the Jacobian adjusted.

**M2 · Collapsed amplitude–λ move** (sampled-λ arms G, BP, P1, P2). Draw (s, λ′) jointly from their conditional, with λ′ integrated out in closed form:

  log g₂(s) = (n − q) s − A log(b* + W(s)) + log Q(A, (b* + W(s)) ℓ_n) − lik(θ(s)),

where Q is the regularised upper incomplete gamma (Q ≡ 1 when there is no floor). Then draw λ′ | s ~ Gamma(A, b* + W(s)) truncated to [ℓ_n, ∞) (`rtgamma_lower`), and set θ ← θ(s).
- **Why it is exact.** The group (s, c) acts by θ ↦ p + e^s v and λ ↦ cλ, with Haar measure ds dc/c and Jacobian e^{s(n−q)}·c. Drawing (s, c) from π(θ(s), cλ)·e^{s(n−q)}·c·ds dc/c is a draw of (s, λ′) from π(θ(s), λ′)·e^{s(n−q)} ds dλ′, and that leaves π invariant. Collapsing λ′ analytically and then drawing λ′ | s is the same joint draw.
- **What it adds.** M2 contains ASIS (the line λ·e^{s} = const) and the conjugate draw (s = 0) as special cases. It draws the whole (λ, amplitude) plane in one step instead of alternating between two correlated directions.
- **What it needs.** The closed-form λ marginal and log Q, which Engineering already uses in the job 3037870 IS weights. P4 has no closed form, so it keeps its current moves; P4 is gated anyway.
- **Sanity check.** When q = k + 1 we have D p = 0. If also b* ≪ W, then log g₂ ≈ −a0 s − lik, so the **amplitude of the whole non-polynomial signal is set by the data alone**. That direction is not slow. The gain should come from a **large q**, where v is mostly prior-dominated roughness.

**Choice of q.** It should grow with n, so that the complement carries little signal. The candidate is the existing `asis_q_grid` rule `"n_prop"` = {n/50, n/25, n/12.5}, cycled. Cycling fixed projections on a deterministic schedule composes π-invariant kernels, so it stays exact. The `"fixed"` default {10, 20, 40} probably leaves signal in v at n = 4000, which pins the existing ASIS move through the likelihood.

**M3 · Local amplitude moves** (optional, only if needed). M1 restricted to windows: θ ↦ θ + (e^s − 1)·1_window·v, Jacobian e^{s·|window|}, with an exact MH or slice draw. Use these only if D2 shows the slow mode is spatially local rather than global.

## 4. Sequence (each step needs HQ's OK for compute)

- **D0 · Zero build.** Rerun the n = 4000 λ-learned diagnostic with `asis_q = "n_prop"`, which is already implemented and was tested in test 6b. This shows how much of the λ/U problem a q that grows with n removes on its own.
- **D1 · Diagnostic.** n = 4000 with λ fixed at the fix arm's posterior median. This separates n-scaling of θ mixing from λ coupling.
- **B1 · Build M1 and M2.** About 40 lines that reuse `asis_step` and `rtgamma_lower`. Exactness tests:
  - small n (6–8) with a fixed basis (the `asis_projector(basis = …)` hook), against the refcheck-style sharp IS reference (θ from its exact Gaussian factor, λ in closed form);
  - M1 at fixed λ, and M2 with ℓ = 3 (the floor binding about 55%, as in test 11(b));
  - WRONG controls that must fail: Jacobian n − q − 1 (the `q_jac` hook), and M2 with log Q dropped under the binding floor.
- **E1 · Efficiency.** n ∈ {1000, 4000}, VS, cap fix, δ frozen. Report θ, U and λ ESS per core-hour against the current kernel, plus a no-shift check against a long reference chain.
  - Success: U and λ ESS per core-hour ≥ 3× the current kernel, θ ESS not worse, no shift beyond Monte Carlo error.
- **D2** (only if E1 helps U but not θ). Look at windowed U autocorrelations to decide whether M3 is needed.

## 5. Limits and risks

- Neither move addresses any θ–z coupling from the ALD augmentation. If D1 shows θ mixing degrading with n at fixed λ, that is a separate problem.
- These are sampler changes only. All T-11 theorems concern the posterior, so exact moves do not touch them.
- Whether published results are rerun is HQ's decision (G2).
- The expected gains are a hypothesis from the mechanism in §1, not a computation.
