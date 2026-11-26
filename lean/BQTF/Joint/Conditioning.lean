import BQTF.Joint.Product

/-!
# Conditioning (appendix, Lemma `pf:lem:cond`)

Owner: TBD (assigned at the Theorem 2 trigger).

For every `y`, `Π^⊗(𝒞 ∣ y) > 0`, so `Π_𝒞(· ∣ y)` is a probability measure, and for every level
`j` and Borel `A ⊆ ℝⁿ`, `Π_𝒞(θ_j ∈ A ∣ y) ≤ Π_j(A ∣ y) / Π^⊗(𝒞 ∣ y)`.

The paper assumes `n > r` (it cites Lemma `pf:lem:coord`(b) for properness). Here the
hypothesis is `n ≥ 1`, which is weaker, so these statements are at least as general: properness
holds for `n ≥ 1` (docs D4, `posterior_isProbability`), each `Π_j` has an everywhere-positive
density, and `𝒞` contains the nonempty open set of strictly ordered `Θ`.

Nonvacuity: as in `Joint/Product` (`J = 2`, `τ = (1/4, 3/4)`, `σ = 1`, `λ_j ≥ 0`, `n ≥ 1`).
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF

/-- Lemma `pf:lem:cond`, positivity: `Π^⊗(𝒞 ∣ y) > 0` for every `y`. -/
theorem prodPosterior_orderSet_pos (k n : ℕ) (hn : 1 ≤ n) {J : ℕ} (τ σ lam : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (hlam : ∀ j, 0 ≤ lam j)
    (y : Fin n → ℝ) :
    0 < prodPosterior τ σ lam k n y (orderSet J n) := by
  sorry

/-- Lemma `pf:lem:cond`: `Π_𝒞(· ∣ y)` is a probability measure. -/
theorem jointPosterior_isProbability (k n : ℕ) (hn : 1 ≤ n) {J : ℕ} (τ σ lam : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (hlam : ∀ j, 0 ≤ lam j)
    (y : Fin n → ℝ) :
    IsProbabilityMeasure (jointPosterior τ σ lam k n y) := by
  sorry

/-- Lemma `pf:lem:cond`, the inequality: for every level `j` and measurable `A ⊆ ℝⁿ`,
`Π_𝒞(Θ : θ_j ∈ A ∣ y) ≤ Π_j(A ∣ y) / Π^⊗(𝒞 ∣ y)`. -/
theorem jointPosterior_level_le (k n : ℕ) (hn : 1 ≤ n) {J : ℕ} (τ σ lam : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (hlam : ∀ j, 0 ≤ lam j)
    (y : Fin n → ℝ) (j : Fin J) {A : Set (Fin n → ℝ)} (hA : MeasurableSet A) :
    jointPosterior τ σ lam k n y {Θ | Θ j ∈ A}
      ≤ posterior (τ j) (σ j) (lam j) k n y A / prodPosterior τ σ lam k n y (orderSet J n) := by
  sorry

end BQTF
