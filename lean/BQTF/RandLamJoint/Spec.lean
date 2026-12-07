import BQTF.RandLam.Spec

/-!
# BQTF, joint levels with random penalties: specification (statements only)

Statements, as `Prop`s, for the Lean formalization of the paper's Theorem 2 (`thm:joint`,
`paper/sections/theory.tex` §3.4, at commit 78a2d78): joint posterior contraction, at `J ≥ 2`
quantile levels at once, of the posterior restricted to non-crossing trends, when the scales are
fixed at `σ_{0j} > 0` and the penalties `λ_1, …, λ_J` are independent under the prior, each with
the prior `G_n` of Theorem 1. Proof: Appendix A.12 (`pf:sec:joint`).

* `JointPosteriorFormStatement`  — the joint posterior defined here is the paper's eq. `joint-post`,
                                   the trend marginal of `pf:eq:joint` (same normalizer), with
                                   independent penalties;
* `JointPosteriorProperStatement` — the joint posterior is proper (§3.4; Proposition
                                   `pf:prop:proper`(a));
* `RandJointStatement`           — **Theorem 2** (`thm:joint`).

This module is new; `BQTF/Spec.lean`, `BQTF/RandLam/Spec.lean` and all proved statements are
unchanged (rule L1). It reuses `orderSet` (`𝒞`), `LevelGrid`, `jointFarSet`, `DataHyp`, `massRate`
from `BQTF/Spec.lean`, and `randWeight`, `mixWeight`, `PriorConditions` from
`BQTF/RandLam/Spec.lean`. Plain-language versions and the differences from the paper:
`docs/RandLamJoint_statements.md`.
-/

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal NNReal

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-! ## The joint posterior with independent random penalties -/

/-- The density of the joint posterior on `(ℝⁿ)^J` before the restriction to `𝒞`:
`Θ ↦ ∏_j Ψ̄_j(θ_j)`, with `Ψ̄_j(θ) = ∫ Ψ_j(θ, λ) G(dλ)` and `Ψ_j` the integrand of level `j`
(`randWeight` at level `τ_j`, scale `σ_j`). Here `Θ j = θ_j`. -/
def jointMixWeight {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) (k n : ℕ) (y : Fin n → ℝ)
    (Θ : Fin J → Fin n → ℝ) : ℝ≥0∞ :=
  ∏ j, mixWeight (τ j) (σ j) G k n y (Θ j)

/-- The joint posterior of the trends (eq. `joint-post`): with `G^⊗` the `J`-fold product of `G`,
`Π_𝒞(B ∣ y) = ∫∫_{B∩𝒞} ∏_j Ψ_j(θ_j, λ_j) dΘ G^⊗(dλ) / ∫∫_𝒞 ∏_j Ψ_j(θ_j, λ_j) dΘ G^⊗(dλ)`.
It is written with the penalties integrated level by level: `jointMixWeight` is the unnormalized
density on `𝒞`, divided by its integral over `𝒞`. It is a measure on trends only, the trend
marginal of the paper's joint law `pf:eq:joint` of `(Θ, λ)`, with the same normalizer;
`JointPosteriorFormStatement` states that this is the paper's ratio (docs J1). -/
def randJointPosterior {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) (k n : ℕ) (y : Fin n → ℝ) :
    Measure (Fin J → Fin n → ℝ) :=
  (∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ)⁻¹ •
    (volume.restrict (orderSet J n)).withDensity (jointMixWeight τ σ G k n y)

/-- **The joint posterior is the paper's ratio** (eq. `joint-post`, with `dΘ` inside
`G^⊗(dλ)` and `G^⊗ = Measure.pi (fun _ => G)`), for every Borel set `B ⊆ (ℝⁿ)^J`, every `n > k+1`,
levels `τ_j ∈ (0,1)`, scales `σ_j > 0`, and every probability distribution `G` on `(0, ∞)`. -/
def JointPosteriorFormStatement : Prop :=
  ∀ (k n J : ℕ), k + 1 < n → ∀ (τ σ : Fin J → ℝ), (∀ j, 0 < τ j ∧ τ j < 1) → (∀ j, 0 < σ j) →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
      ∀ (y : Fin n → ℝ) (B : Set (Fin J → Fin n → ℝ)), MeasurableSet B →
        randJointPosterior τ σ G k n y B =
          (∫⁻ lam, (∫⁻ Θ in B ∩ orderSet J n,
              ∏ j, randWeight (τ j) (σ j) k n y (Θ j) (lam j)) ∂(Measure.pi fun _ : Fin J => G)) /
            (∫⁻ lam, (∫⁻ Θ in orderSet J n,
              ∏ j, randWeight (τ j) (σ j) k n y (Θ j) (lam j)) ∂(Measure.pi fun _ : Fin J => G))

/-- **Propriety** (§3.4; Proposition `pf:prop:proper`(a)): for every `n > k+1`, levels
`τ_j ∈ (0,1)`, scales `σ_j > 0`, every probability distribution `G` on `(0, ∞)` and every data
vector `y`, the normalizing integral over `𝒞` is positive and finite, so `randJointPosterior` is
a probability measure. -/
def JointPosteriorProperStatement : Prop :=
  ∀ (k n J : ℕ), k + 1 < n → ∀ (τ σ : Fin J → ℝ), (∀ j, 0 < τ j ∧ τ j < 1) → (∀ j, 0 < σ j) →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
      ∀ (y : Fin n → ℝ),
        0 < ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ ∧
        ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ < ∞ ∧
          IsProbabilityMeasure (randJointPosterior τ σ G k n y)

/-! ## Theorem 2 -/

/-- The conclusion of Theorem 2 at one `n`: `y ↦ Π_𝒞(U_M ∣ y)` is measurable and
`E_{θ*} Π_𝒞(Θ : max_j Δ²_n(θ_j − θ*_j) > M n^{−(2k+1)/(2k+2)} ∣ y) ≤ C n^{−1/(2k+2)}`, where
`U_M = jointFarSet k θs M` (for `J ≥ 1` it is the event "the maximum exceeds", docs D9), `E_{θ*}`
is the expectation under the product law `⊗_i μ_i` of `y`, and `Π_𝒞 = randJointPosterior` at
scales `σ₀` with penalty prior `G` at every level. -/
def RandJointConclusion {J : ℕ} (k n : ℕ) (τ σ₀ : Fin J → ℝ) (G : Measure ℝ)
    (μ : Fin n → Measure ℝ) (θs : Fin J → Fin n → ℝ) (M C : ℝ) : Prop :=
  Measurable (fun y => randJointPosterior τ σ₀ G k n y (jointFarSet k θs M)) ∧
  ∫⁻ y, randJointPosterior τ σ₀ G k n y (jointFarSet k θs M) ∂(Measure.pi μ)
    ≤ ENNReal.ofReal (C * massRate k n)

/-- **Theorem 2** (`thm:joint`). For every order `k ≥ 1`, number of levels `J ≥ 2`, scales
`σ_{0j} > 0`, prior constants `κ > 0`, `κ' ≥ κ`, `B₁ ≥ 0`, and data constants `L > 0`, `f̲ > 0`,
`f̄`, `V̄`, there are `M, C > 0` such that for every spacing bound `gmin > 0` and every `n₁` there is
`n₀` such that: for every sequence of priors `G` satisfying (Λ0), (Λ1) and the support condition
with `(κ, κ', B₁, n₁)`, every `n ≥ n₀`, every level grid `τ_0 < ⋯ < τ_{J−1}` in `(0,1)` whose
consecutive spacings are at least `gmin`, and every law of `y` and targets `θ*_j` satisfying
`DataHyp` at every level `τ_j` with the same `(L, f̲, f̄, V̄)`, `RandJointConclusion` holds for the
joint posterior with independent penalties, each with prior `G n`.

The quantifier order encodes the paper's claims: `M, C` depend only on
`k, J, L, f̲, f̄, V̄, σ_{01}, …, σ_{0J}, κ, κ', B₁`, and not on the levels; `n₀` depends also on
`n₁`, and on the levels only through (a lower bound on) their smallest spacing; nothing depends
on the law of `y`, on `θ*`, or on `G` beyond its constants; the bound is uniform over the class. -/
def RandJointStatement : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (J : ℕ), 2 ≤ J → ∀ (σ₀ : Fin J → ℝ), (∀ j, 0 < σ₀ j) →
    ∀ (κ κ' B₁ L fl fu Vb : ℝ), 0 < κ → κ ≤ κ' → 0 ≤ B₁ → 0 < L → 0 < fl →
      ∃ (M C : ℝ), 0 < M ∧ 0 < C ∧ ∀ (gmin : ℝ), 0 < gmin → ∀ n₁ : ℕ, ∃ n₀ : ℕ,
        ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
          ∀ n, n₀ ≤ n → ∀ (τ : Fin J → ℝ), LevelGrid J τ gmin →
            ∀ (μ : Fin n → Measure ℝ) (θs : Fin J → Fin n → ℝ),
              (∀ j, DataHyp k n (τ j) μ (θs j) L fl fu Vb) →
              RandJointConclusion k n τ σ₀ (G n) μ θs M C

end BQTF.RandLamJoint
