# Exact moves for the roughness / λ direction (G2) · Theory draft · PRE-REVIEW

Requested by HQ on 2026-12-02, after the VS n = 4000 shift test (e8a6c0f) failed. This is a proposal only. Nothing is built or run until HQ approves.
Status: v1, costed by Engineering on 2026-12-02 ~09:40Z (§6). HQ ruling ~10:20Z: D0 running (frozen δ); D1 and B1 (build M1+M2 with exactness tests) APPROVED, after the pilot and the Thursday-note items; Theory signs off the exactness results before any production use; E1 deferred until D0, D1 and B1 have read.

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
- **The e8a6c0f n = 4000 diagnostic ran** with `asis_q = "fixed"` (q ∈ {10, 20, 40}), `block = 0`, **`line_q = 40` in the cap-fix arm** (0 in the cap arm), and adapted δ (`adapt_all = TRUE`, the published setting). E-10 never finished a large-n q calibration: it ran n = 500 and 2000, and n = 5000 did not complete. The line draws already move amplitude along the 40 smoothest directions at fixed λ, yet ‖Dθ‖₁ stays slow. That supports a single scale move on all of v as the complement.

ASIS moves along λ·v = const, and the conjugate draw moves λ at fixed v. **No move rescales the rough part as a whole at fixed λ.** The line draws, when on, move only the 40 smoothest directions. Yet the rough part is exactly the direction R2 shows to be slow.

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
- **Sanity check.** **[The large-q conclusion of this bullet is withdrawn after D0; see §7.]** When q = k + 1 we have D p = 0. If also b* ≪ W, then log g₂ ≈ −a0 s − lik, so the **amplitude of the whole non-polynomial signal is set by the data alone**. That direction is not slow. The gain should come from a **large q**, where v is mostly prior-dominated roughness.

**Placement and normaliser (confirmed with Engineering).** M1 and M2 use the z-conditional Gaussian likelihood Σ a(θ − r)²/2, so each leaves π(θ, λ | z, σ) invariant. They can therefore sit anywhere in the sweep; only the collapsed line draws must sit before the z refresh. Recommended position: between Block 1 and Block 2 (Engineering's confirmed placement, since logf uses the z-conditional Gaussian), so also before Blocks 3/3b, which are kept. A variant with the collapsed ALD likelihood Σ ρ_τ(y − θ(s))/σ is also exact, but it needs the z refresh afterwards. Try it only if E1 points to θ–z coupling. M2 uses the same A = a0 + m (the λ^m Laplace normaliser of θ | λ) and the same b* as Block 3.

**Choice of q.** **[Superseded by D0, see §7: a large q made ASIS about 10× worse.]** It should grow with n, so that the complement carries little signal. The candidate is the existing `asis_q_grid` rule `"n_prop"` = {n/50, n/25, n/12.5}, cycled. Cycling fixed projections on a deterministic schedule composes π-invariant kernels, so it stays exact. The `"fixed"` default {10, 20, 40} probably leaves signal in v at n = 4000, which pins the existing ASIS move through the likelihood.

**M3 · Local amplitude moves** (optional, only if needed). M1 restricted to windows: θ ↦ θ + (e^s − 1)·1_window·v, Jacobian e^{s·|window|}, with an exact MH or slice draw. Use these only if D2 shows the slow mode is spatially local rather than global.

## 4. Sequence (each step needs HQ's OK for compute)

- **D0 · Zero build (HQ-APPROVED).** Rerun the n = 4000 λ-learned diagnostic with `asis_q = "n_prop"` (q = 80/160/320), which is already implemented and was tested in test 6b. **Match e8a6c0f in everything except q**, including `line_q = 40`. HQ's order says δ frozen, but e8a6c0f adapted δ, so a frozen-δ D0 changes two things at once. **Running as job 3038268 with δ frozen**; Theory's earlier `adapt_all = TRUE` request is withdrawn. Reading rule (ENG_THEORY_PLAN, 1f6a2ea): λ and U ESS ≥ 3× the fix arm is read as mainly the q effect; a marginal result needs the single-factor baseline (frozen δ, `asis_q = "fixed"`, ≈ 0.6 core-h, HQ OK).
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

## 6. Engineering's costing (2026-12-02 ~09:40Z)

| Item | Code | Compute | Needs |
|---|---|---|---|
| D0: n = 4000, `n_prop` | none | ≈ 0.65 core-h | HQ-approved |
| D1: n = 4000, λ fixed at the posterior median (≈ 4.6e4) | none | ≈ 0.6 core-h | HQ OK |
| B1: M1 (≈ 25–35 lines) + M2 (≈ 40 lines), with small-n IS exactness tests and WRONG controls | ≈ 0.5 day | ≈ 0.1 core-h | HQ OK |
| E1: efficiency at n ∈ {1000, 4000}, VS, current kernel against M1/M2 | none beyond B1 | ≈ 2–3 core-h (one chain per arm and n; estimate) | HQ OK after B1 |

- **Overhead per sweep:** each slice draw makes about 5–10 O(n) evaluations, against 150 ADMM iterations in P-MALA, so roughly +3–8% per sweep.
- **Theory's recommendation:**
  1. Run D0 now, matched to e8a6c0f.
  2. Approve D1 together with B1, so the build is justified by evidence: D1 says whether θ mixing degrades with n at fixed λ, and B1 is cheap and fully tested before any use.
  3. Decide on E1 after D0, D1 and B1.

## 7. D0 result and revision (2026-12-02 ~15:15Z)

**Result** (job 3038268, f4a5e4b): VS n = 4000, `asis_q = "n_prop"` (q = 80/160/320), δ frozen. Against the e8a6c0f fix arm (q ∈ {10, 20, 40}, δ adapted):

| | e8a6c0f fix arm | D0 |
|---|---|---|
| θ ESS (median / p05) | 119 / 51 | 96 / 42 |
| ‖Dθ‖₁ ESS | 272 | 27 |
| λ ESS | 354 | 29 |
| λ̃ | 4.64e4 | 4.56e4 |
| mse | 0.0022 | 0.00226 |

**About 10× worse on U and λ.** The final δ values are within 7% (0.0214 frozen against 0.0228 adapted), so Theory provisionally attributed the loss to q. **CONFIRMED by the single-factor fit D0b (job 3039733: frozen δ, fixed q): U/λ ESS 235/235, so the loss is the large q and the frozen-δ default is safe at n = 4000.** This is one chain each, and ESS near 30 is noisy, but a 10× effect is not.

**Theory's reading.**
- The hypothesis "the gain should come from a large q" (§3) is **contradicted for ASIS and withdrawn**.
- **Mechanism (two candidates; not settled by hand):**
  - (a) Engineering's: at large q most of U sits in p, so rescaling v barely moves U.
  - (b) Theory's: in the ASIS λ′-conditional, the held-fixed p contributes the factor λ′^{q−r} (the Jacobian (λ/λ′)^{n−q} against the normaliser λ′^m) together with exp{−λ′‖Dp + (λ/λ′)Dv‖₁}. The q degrees of freedom held in p pin λ′, roughly to relative width 1/√q, so larger q gives smaller λ moves even if U sits mostly in v.
  - A rough prior calculation suggests a q = 320 cubic-spline projection carries only about √(q/n) ≈ 30% of ‖D³θ‖₁ at n = 4000, which favours (b). Both predict the observed direction.
- **Bearing on B1 / E1:**
  - **M1** (fixed λ) draws U given λ and the direction of v exactly. Its target has relative width about 1/√(n−q), which is the true conditional width, so its value does not depend on a large q.
  - **M2** keeps p fixed, so the same pinning applies. A small q is likely better. At q = k + 1 ("poly"), M2 rescales the whole non-polynomial signal, a data-limited move (the §3 sanity check).
  - **E1 must therefore scan q ∈ {poly, fixed {10, 20, 40}, n_prop}** for both the current kernel and M1/M2, with δ frozen throughout (frozen-δ fixed-q is then E1's baseline).
  - Exactness (B1, test 13) does not depend on q.
- **Single-factor baseline D0b: done** (job 3039733). It confirms q as the cause and shows frozen δ is safe at n = 4000. D1 against D0b shows learning λ costs nothing in θ ESS (108 against 110), and that U mixes far better with λ learned (235) than with λ fixed (43). So M1 is aimed mainly at the fixed-λ arms, and the binding large-n problem in the learned arms is per-coordinate θ (D3).
- **Production settings are unaffected:** the pilot and V-e use `asis_q = "fixed"`.

## 8. E1 result (2026-12-02 CT; Engineering 8521031; read in ENG_THEORY_PLAN)

- **M2 is not adopted.** It is exact but brings < 3× in every cell, at 0.83–2.07×. The current kernel with the line rule already mixes λ and U well in the learned arms.
- **M1** passes in 4 of 6 fixed-λ cells (30–270× in U, θ not worse). DETo VS n1000 fails no-shift on an unreliable comparator; DET VS n4000 is unconverged under both kernels. So M1 is not the default for DET/DETo.
- **§7's prediction "a small q is likely better" is contradicted.** asis_q = poly is 17–100× worse than fixed, and n_prop was 10× worse (D0). The interweaving gain peaks at moderate q, and asis_q = fixed stays.
