# E-21 adviser brief: θ mixing under large λ (individual P-MALA sampler)

Prepared by the BQTF Engineering head on 2026-12-01. Two independent advisers, one Astra and one Fable, each write a proposal. Each then checks the other's proposal. You recommend; Engineering implements on the branch.

## Where things are
- Worktree (branch `e21-hier-lambda`, local only): `/home/fb31/bqtf-wt-e21`. **Read only for you, except the `advisers/` folder.**
- Sampler: `method/individual/Individual_Sampler_PMALA_Augmented.R`. Key places:
  - `pmala_step`, about line 288; metric `"curv"` P = diag(a) + κ (λ²/2) DᵀD with κ = 3 (lines 104–105);
  - `asis_step` / `asis_projector`, lines 321–346 (spline-held ASIS λ move, q grid {10, 20, 40});
  - `block_step` (spline-subspace MALA, off by default);
  - `gibbs_pmala_aug`, the sweep;
  - `null_gibbs_step` (Block 1c, new, default off);
  - `run_tests` (unit tests 1–8, including exact-reference checks you can copy).
- Runner for the diagnostic fits: `engineering/E21_Hier_Lambda/e21_run.R` (grids `diag`, `diag_ng`). The record is `engineering/E21_Hier_Lambda/README.md`.
- Paper description of the sampler: `/home/fb31/Bayesian-Quantile-Trend-Filtering/paper/sections/appendix_pmala.tex`.
- Old related problem: `/home/fb31/Bayesian-Quantile-Trend-Filtering/engineering/E10_Lambda_Mixing/STATUS.md`, section 4. At n = 2000, VS/S, τ = 0.5, b0 = 1e-5, λ mixes after the spline ASIS move, but θ does not: split R-hat median/max 3.9/14.4, and the chains differ by low-frequency gaps.

## Model and sweep
- Data: y_i = θ_i + ALD(τ, σ) noise, i = 1..n.
- Location-scale mixture augmentation with z_i: given (z, σ), the likelihood in θ is Gaussian with weights a_i = 1/(t2 σ z_i) and pseudo-data r_i = y_i − ψ z_i.
- Prior on θ: ∝ λ^m exp(−λ‖D θ‖₁), with D the (k+1)-th difference matrix. k = 2 here, so null(D) is the quadratics, of dimension k+1 = 3, and the prior is flat on it.
- λ | b ~ Gamma(a0, b). Arms:
  - `fixed`: b = 1e-3;
  - `hier`: b ~ Gamma(α, β) with (1, 1, 1000) or (1, 1, 1).
- σ ~ IG(0.1, 0.1).
- The sweep, in order:
  - warm-up (200 optimisation sweeps), then λ held until a hold point;
  - **Block 1**: one P-MALA move on θ at fixed (z, λ, σ), with a single step δ adapted by Robbins–Monro to acceptance 0.5;
  - **Block 1c**: optional, default OFF;
  - **Block 2**: z | · (GIG);
  - **Block 3**: λ | θ, b ~ Gamma(a0 + m, b + ‖Dθ‖₁);
  - **Block 3b**: ASIS: the spline-held subspace is kept fixed, the complement is rescaled with λ, and there is a slice draw on log λ;
  - **Block 3c**: b | λ ~ Gamma(α + a0, β + λ) (hier only);
  - **Block 4**: σ | · (IG).

## Evidence (Owls, zero truth θ* ≡ 0, ALD σ* = 0.1, τ = 0.5, n = 1000, seed 1, 30k sweeps / 10k burn)
| arm | λ med | δ final | null-space ESS (3 coords) | null move/sd per sweep | null post. sd | rest-of-θ ESS med (min) | ‖Dθ‖₁ ESS | Δ² functional ESS |
|---|---|---|---|---|---|---|---|---|
| fixed | 1.76e4 | 1.2e-2 | 15 / 18 / 13 | 0.03 | 0.18–0.21 | 23 (11) | 575 | 101 |
| hier (1, 1, 1000) | 1.23e6 | 2.8e-6 | 1 / 2 / 2 | 0.007 | 0.011–0.015 | 30 (5) | 516 | 13 |
| hier (1, 1, 1) | 1.23e6 | 2.0e-6 | 2 / 13 / 3 | 0.007–0.023 | 0.004–0.014 | 38 (4) | 395 | 116 |

- ESS is per 20k kept draws (coda).
- "Rest of θ" is θ minus its null-space projection, measured at 50 coordinates.
- Δ² functional = mean((θ − θ*)²) per draw.
- NOTS shows the same picture for (x−½)₊² and sin(2πx) truths at n = 1000: null-space ESS 1–5 under hier, worst θ coordinate 1.5–3.
- Acceptance is about 0.50 everywhere; there are no σ-guard events.
- Under hier the null-space posterior sd is about 15× smaller than under fixed, although λ does not act on those directions, so the chain is effectively frozen there.

Candidate 1, already implemented, default OFF, unit test pending (`null_gibbs_step`): an exact Gibbs draw of the null-space coefficients c given v = (I − QQᵀ)θ, z, σ. Since ‖Dθ‖₁ = ‖Dv‖₁ and the prior is flat in c, c | · ~ N((QᵀAQ)⁻¹QᵀA(r − v), (QᵀAQ)⁻¹), with Q orthonormal. Owls before/after runs are under way; Engineering will add the numbers to README.md.

## Ask
1. **Diagnosis** of every direction that mixes badly, not only the null space. Possible causes include the δ scaling of the curvature metric P = W + κλ²DᵀD/2 at huge λ, the interplay with ASIS (which rescales only the complement of a spline subspace), and the conditioning between the near-kink set of Dθ and the smooth complement. Which directions does a single δ starve, and why does the rest of θ have ESS of about 4–5 at λ ~ 1e6? Quantify where you can, for example the eigen-structure of P against the local posterior curvature.
2. **Sampler fix**: ranked candidates. For each give an exactness argument (it leaves the posterior invariant), its cost per sweep, and what it does to the bad directions. Candidate 1 is the null-space Gibbs draw. Also consider:
   - a better preconditioner or δ scaling for large λ (for example metric scaling, a direction-dependent step, or position-dependent preconditioning with the correct MH correction);
   - blocking, for example exact Gaussian draws of other directions given the sign pattern of Dθ;
   - interweaving or ASIS extended to the null space or to other directions.
3. **Test plan**:
   - exact-reference unit tests, in the style of `run_tests` tests 4b, 6 and 7, small n with grid or importance-sampling references, each with a deliberately wrong variant that must fail;
   - before/after ESS on the Owls diagnostic cells (grid `diag`, three arms) and on the E-10 case (VS, τ = 0.5, n = 2000, Normal noise, b0 = 1e-5, 2 chains, R-hat).

## Constraints (owner's, binding)
- θ stays sampled by the proximal P-MALA step. Additional exact blocks are allowed.
- Every other block must be conjugate or directly samplable.
- **No new hand-tuned MH steps.** An MH correction that is part of an exact proposal mechanism, as in P-MALA itself, needs a clear justification and no tuning constants.
- The fix must extend to the joint (non-crossing, box-constrained) sampler later. You don't have to solve that case, but say whether your candidate extends, because there the null-space conditional is truncated by the ordering.
- Nothing changes in main or the paper sampler. Engineering implements your recommendation on the branch behind a default-OFF switch.

## Compute and rules
- You may run small R experiments on Owls, but ONLY through `~/.config/bvs-hq/owls/owls_run -j 2 -- Rscript ...` (2 cores at most per adviser).
- Set `R_LIBS_USER="/home/fb31/Bayesian-Quantile-Trend-Filtering/ops/Rlib:/home/fb31/R/x86_64-redhat-linux-gnu-library/4.6"`.
- To load the sampler without running its main section, follow `e21_load_sampler` in `e21_run.R`.
- Keep your scripts and outputs in `engineering/E21_Hier_Lambda/advisers/<your name>/`.
- No NOTS, no ssh, no git commands, no edits outside `advisers/`, no other projects. Don't start subagents.
- If you hit a usage limit, stop and say when it resets.

## Deliverable
Write `engineering/E21_Hier_Lambda/advisers/<your name>/PROPOSAL.md` containing:
- (1) the diagnosis, with numbers;
- (2) ranked candidates, each with exactness argument, cost and expected effect;
- (3) the test plan;
- (4) a one-paragraph recommendation.

Separate what you verified numerically from what you only argued. Your final message should give the file path and a summary of at most 10 lines.

## Constraint refinement (owner, 2026-12-01, relayed by HQ; verbatim)
Felipe: "Proximal step could be removed as last resort but I'd need a way with as low complexity as the current theta sampler, extendible to joint quantiles and about as fast, so it is not sacred but I'd need a lot, a lot of evidence to let it go."

What this means for the proposals:
1. **Preferred:** fixes that keep P-MALA for θ (extra exact blocks, preconditioning or step scaling, interweaving extensions). These are the default path.
2. **Replacing the θ sampler is allowed only as a last resort.** A replacement must be:
   - no more complex than the current θ step: per-sweep cost of the same order, banded or sparse linear algebra only;
   - extendible to the joint non-crossing sampler;
   - about as fast in wall time per sweep;
   - better in ESS per second.

   The evidence bar is very high: head-to-head against the fixed P-MALA (with the best in-family fix) on the Owls diagnostic cells, the E-10 case and at least one joint-sampler case. Report ESS per second for the Δ² functional, the null-space and the worst θ coordinates, plus runtime and exactness tests.
3. **Each proposal ranks keep-P-MALA fixes first,** and lists any replacement separately, labelled "last resort", with its evidence plan and cost.
