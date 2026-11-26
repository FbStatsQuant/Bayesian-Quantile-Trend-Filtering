import BQTF.Basic

/-!
# Prékopa–Leindler for Laplace slices

The mass of a Euclidean ball constraint under a product Laplace law is jointly
log-concave in its shift and radius. This is the classical input for the
quadratic shift lemma.
-/

open scoped ENNReal

noncomputable section

namespace BQTF

/-- Mass of the shifted ball constraint `‖A x + b‖₂ ≤ s`. -/
def laplaceSlice {p d : ℕ} (A : (Fin d → ℝ) →ₗ[ℝ] (Fin p → ℝ))
    (lam : ℝ) (b : Fin p → ℝ) (s : ℝ) : ℝ≥0∞ :=
  Qlam d lam {x | l2norm (A x + b) ≤ s}

/-- Joint log-concavity in the shift and positive radius, in multiplicative form.
The real powers on `ℝ≥0∞` include zero-mass slices and the endpoint convention `0 ^ 0 = 1`. -/
theorem prekopa_laplace {p d : ℕ} (A : (Fin d → ℝ) →ₗ[ℝ] (Fin p → ℝ))
    (lam : ℝ) (hlam : 0 < lam) (b₀ b₁ : Fin p → ℝ)
    (s₀ s₁ : ℝ) (hs₀ : 0 < s₀) (hs₁ : 0 < s₁) (t : ℝ) (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) :
    laplaceSlice A lam b₀ s₀ ^ (1 - t) * laplaceSlice A lam b₁ s₁ ^ t ≤
      laplaceSlice A lam ((1 - t) • b₀ + t • b₁) ((1 - t) * s₀ + t * s₁) := by
  sorry

end BQTF
