import BQTF.Coord
import BQTF.Scale.Posterior

/-!
# Joint posterior as a conditioned product (appendix §`pf:sec:joint`, opening display; docs D5)

Owner: TBD (assigned at the Theorem 2 trigger).

`Π^⊗(· ∣ y)` is the product of the individual posteriors `Π_1, …, Π_J`. The paper's opening
display of §`pf:sec:joint` is `Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y) / Π^⊗(𝒞 ∣ y)`; here it is the lemma
`jointPosterior_eq_cond`, which also discharges D5 (the Spec definition cancels the per-level
normalizers).

Nonvacuity: the level hypotheses (`τ_j ∈ (0,1)`, `σ_j > 0`, `λ_j ≥ 0`, `n ≥ 1`) hold for
`J = 2`, `τ = (1/4, 3/4)`, `σ = 1`, `λ_j = lamSeq 1 k n`, any `n ≥ 1` and any `y`.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF

/-- The product posterior `Π^⊗(· ∣ y) = ⊗_j Π_j(· ∣ y)` on `(ℝⁿ)^J`, with `Π_j` the posterior at
`(τ_j, σ_j, λ_j)`. -/
def prodPosterior {J : ℕ} (τ σ lam : Fin J → ℝ) (k n : ℕ) (y : Fin n → ℝ) :
    Measure (Fin J → Fin n → ℝ) :=
  Measure.pi fun j => posterior (τ j) (σ j) (lam j) k n y

/-- `𝒞` is measurable (it is closed). -/
theorem measurableSet_orderSet (J n : ℕ) : MeasurableSet (orderSet J n) := by
  sorry

/-- `U_M` is measurable. -/
theorem measurableSet_jointFarSet {J n : ℕ} (k : ℕ) (θs : Fin J → Fin n → ℝ) (M : ℝ) :
    MeasurableSet (jointFarSet k θs M) := by
  sorry

/-- `U_M = ⋃_j {Θ : θ_j ∈ A_j}` with `A_j = farSet k θ*_j M` (the paper's `U`, proof of
`thm:joint`, "Transfer"). Definitional unfolding. -/
theorem jointFarSet_eq_iUnion {J n : ℕ} (k : ℕ) (θs : Fin J → Fin n → ℝ) (M : ℝ) :
    jointFarSet k θs M = ⋃ j, {Θ | Θ j ∈ farSet k (θs j) M} := by
  ext Θ
  simp [jointFarSet, farSet]

/-- `Π^⊗(· ∣ y)` is a probability measure (each factor is, by `posterior_isProbability`). -/
theorem prodPosterior_isProbability (k n : ℕ) (hn : 1 ≤ n) {J : ℕ} (τ σ lam : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (hlam : ∀ j, 0 ≤ lam j)
    (y : Fin n → ℝ) :
    IsProbabilityMeasure (prodPosterior τ σ lam k n y) := by
  sorry

/-- The marginal of `Π^⊗` at level `j` is `Π_j`: `Π^⊗(θ_j ∈ A ∣ y) = Π_j(A ∣ y)` (used in the
proof of Lemma `pf:lem:cond`). -/
theorem prodPosterior_level (k n : ℕ) (hn : 1 ≤ n) {J : ℕ} (τ σ lam : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (hlam : ∀ j, 0 ≤ lam j)
    (y : Fin n → ℝ) (j : Fin J) {A : Set (Fin n → ℝ)} (hA : MeasurableSet A) :
    prodPosterior τ σ lam k n y {Θ | Θ j ∈ A} = posterior (τ j) (σ j) (lam j) k n y A := by
  sorry

/-- §`pf:sec:joint`, opening display (and docs D5): for measurable `B`,
`Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y) / Π^⊗(𝒞 ∣ y)`. (If `Π^⊗(𝒞 ∣ y) = 0` both sides are `0`; Lemma
`pf:lem:cond` excludes that case.) -/
theorem jointPosterior_eq_cond (k n : ℕ) (hn : 1 ≤ n) {J : ℕ} (τ σ lam : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (hlam : ∀ j, 0 ≤ lam j)
    (y : Fin n → ℝ) {B : Set (Fin J → Fin n → ℝ)} (hB : MeasurableSet B) :
    jointPosterior τ σ lam k n y B =
      prodPosterior τ σ lam k n y (B ∩ orderSet J n) / prodPosterior τ σ lam k n y (orderSet J n) := by
  sorry

/-- Measurability of `y ↦ Π_𝒞(B ∣ y)` for measurable `B` (docs D8; Theory 2026-11-25 item 3:
Tonelli, the integrands are jointly measurable in `(Θ, y)`). No level hypotheses are needed:
the definition is a ratio of two measurable `ℝ≥0∞`-valued functions of `y`. -/
theorem measurable_jointPosterior_apply {J : ℕ} (τ σ lam : Fin J → ℝ) (k n : ℕ)
    {B : Set (Fin J → Fin n → ℝ)} (hB : MeasurableSet B) :
    Measurable (fun y => jointPosterior τ σ lam k n y B) := by
  sorry

end BQTF
