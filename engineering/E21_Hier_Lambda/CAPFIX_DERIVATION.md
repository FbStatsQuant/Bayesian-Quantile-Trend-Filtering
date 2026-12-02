# E-21 cap fix: why the two changes leave the posterior unchanged

This is the one-page derivation that `theory/T11_Random_Lambda/ENG_THEORY_PLAN.md` §A.1(iii) asks for, written for Theory's review. The code is the recovered snapshot `recovered/snapshot_73dd7d4/`:

- `method/individual/Individual_Sampler_PMALA_Augmented.R`: `pmala_step(sqrtm = TRUE)`, `line_basis`, and the `line_q` branch of the sweep;
- `method/individual/prox_admm_metric.cpp`: `band_sqrt_factor`, `pmala_move_sqrt`, `line_core`, `line_sweep_c`.

Engineering wrote this from the code. The Owls adviser notes it cites (Fable "fix U" and "fix L") are not in the repository.

## Setting

The sampler targets the joint posterior of (θ, z, λ, σ) under the normal–exponential augmentation of the ALD working likelihood. Write c_τ = τ(1−τ), t₂ = 2/c_τ and ψ_τ = (1−2τ)/c_τ. Given z, the θ block has the target

  π(θ | z, λ, σ) ∝ exp{−U(θ)},  U(θ) = ½ Σᵢ aᵢ(θᵢ − rᵢ)² + λₑ‖Dθ‖₁,  aᵢ = 1/(t₂σzᵢ),  rᵢ = yᵢ − ψ_τ zᵢ.

Here λₑ = λ under prior scale "none", which is the raw λ of the plan. Integrating z out gives

  π(θ | λ, σ) ∝ exp{−σ⁻¹ Σᵢ ρ_τ(yᵢ − θᵢ) − λₑ‖Dθ‖₁}.

Test 1 of the sampler checks the augmentation identity.

## Change 1 (fix U): uncapped metric in square-root form

**What it does.** P-MALA proposes θ* ~ N(T(θ), δP⁻¹), where P = diag(d) + c DᵀD and T is the proximal map under P. It accepts with

  log α = U(θ) − U(θ*) + [‖θ* − T(θ)‖²_P − ‖θ − T(θ*)‖²_P] / (2δ).

The current code sets c = min(κλₑ²/2, 1e8). The fix sets c = κλₑ²/2 with no cap. It factors P as LLᵀ by Givens rotations of the stacked matrix [diag(√d); √c D] instead of assembling P and taking a banded Cholesky.

**Why the target is unchanged.**

1. P depends on (z, λ, σ) only, and these are fixed within the θ step. So P is the same in the forward and reverse proposal densities, and their normalising constants |P|^{1/2} cancel.
2. The displayed log α is then the exact Metropolis–Hastings ratio π(θ*)q(θ | θ*) / [π(θ)q(θ* | θ)] for any symmetric positive definite P, capped or not.
3. The noise is drawn as L⁻ᵀξ. Both norms are computed as ‖Lᵀv‖² with the same L, so the Hastings term matches the proposal actually drawn. Test 10(d) checks this: its WRONG control uses the uncapped proposal with capped norms, and it must fail.

The cap therefore never affected exactness, and removing it does not either. What changes is efficiency. With the cap, P understates the curvature λₑ² in the D-directions once κλₑ²/2 > 1e8, that is λₑ ≳ 8.2e3 at κ = 3. The step δ then adapts down to keep acceptance near 0.5, and θ stops moving. This is the θ ESS collapse of 2–36 seen in the cost2 pilots.

**Why the cap existed.** It was a numerical guard. Assembling P and taking a Cholesky loses diag(d) relative to cDᵀD once c ≳ 1e12, because the rounding error is about ε·cond(P). The square-root factor has error about ε·√cond(P), so no cap and no ridge are needed. Test 10(b) checks this at c up to 1.5e16, on the null(D) block, where only diag(d) carries information.

## Change 2 (fix L): collapsed exact line draws

**What it does.** After the P-MALA step and before z is redrawn, the sweep updates θ along q fixed directions u₁, …, u_q. These are the columns of U: an orthonormal basis of null(D), then the next smoothest eigenvectors of DᵀD. Each update draws t from π(θ + tu | λ, σ), the z-marginal target, and sets θ ← θ + tu.

**Why each draw is exact.** With e = y − θ, d = Dθ and w = Du,

  log f(t) = −σ⁻¹ Σᵢ ρ_τ(eᵢ − tuᵢ) − λₑ Σⱼ |dⱼ + twⱼ|.

This is concave and piecewise linear in t. The breakpoints are eᵢ/uᵢ, where the slope drops by |uᵢ|/σ, and −dⱼ/wⱼ, where it drops by 2λₑ|wⱼ|.

- So f is piecewise exponential.
- `line_core` computes every segment's mass in closed form, with the log-density anchored at the mode (Astra audit 12-02, finding 1, which fixed a cancellation).
- It picks a segment by inversion and then a point within it by inversion. This is an exact draw, with no Metropolis–Hastings step and no tuning.
- f is integrable whenever u ≠ 0, because ρ_τ grows linearly in both directions.
- The WRONG control in test 10(e) uses the slope drop λₑ|wⱼ|, which targets λₑ/2, and it must fail.

**Why the sweep keeps the joint posterior.** This is a partially collapsed Gibbs argument (van Dyk and Park, 2008). Suppose (θ, z) ~ π(θ, z | λ, σ) before the line draws.

- Then θ is marginally π(θ | λ, σ).
- A Gibbs draw along a fixed, state-independent direction leaves π(θ | λ, σ) invariant. So does a systematic scan over fixed directions.
- Redrawing z ~ π(z | θ) immediately afterwards restores the joint law.
- The old z is never used after the line draws. This is why the line draws must sit between the θ step and the z step.
- Test 10(f) checks the order: its WRONG control redraws z before the line draws, so the P-MALA step conditions on a stale z, and it must fail.
- Test 10(g) runs the whole sampler with both changes against an importance-sampling reference at n = 4.

**The directions must be fixed.** U is built once for each (n, k, q) and cached, independently of the state. State-dependent directions would need a Jacobian or MH correction, and the code does not use any.

## What Theory is asked to check

1. The MH ratio is exact for an arbitrary, state-independent SPD metric.
2. The partially collapsed sweep order (θ | z, then θ | λ, σ along fixed lines, then z | θ) is valid.
3. The z-marginal line density above is the right target for both prior scales.

The numerical checks are tests 10(a)–(g). They have not yet been run on NOTS; Engineering has requested the compute from HQ.
