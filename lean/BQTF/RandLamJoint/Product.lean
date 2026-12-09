import BQTF.RandLamJoint.Interfaces
import BQTF.RandLamJoint.Posterior

/-!
# Joint levels, random penalties: the joint posterior as a conditioned product

Owner: Opus CP-1.

Appendix A.12: Lemma `pf:lem:tp`, Proposition `pf:prop:proper`(b).

The key identity: `jointMixWeight = ∏_j mixWeight_j(θ_j)` and each `randPosterior_j` has density
`Z_j⁻¹ mixWeight_j` with `Z_j ∈ (0, ∞)` (`RandLam.posterior_proper`), so
`Π^⊗ = (∏_j Z_j⁻¹) • volume.withDensity jointMixWeight` (Tonelli, `lintegral_fin_pi_prod`, on
boxes) and `Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y) / Π^⊗(𝒞 ∣ y)`, the factor `∏_j Z_j⁻¹` cancelling.

Main results: `measurable_randJointPosterior` and `randJointPosterior_eq_cond`. The fixed-penalty
templates are `BQTF/Joint/Product.lean` and `BQTF/Joint/Conditioning.lean`.
-/

namespace BQTF.RandLamJoint

open MeasureTheory RandLam
open scoped ENNReal

/-- Measurability of `y ↦ Π_𝒞(B ∣ y)`, for every set `B`. -/
theorem measurable_randJointPosterior {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) [SFinite G]
    (k n : ℕ) (B : Set (Fin J → Fin n → ℝ)) :
    Measurable (fun y => randJointPosterior τ σ G k n y B) := by
  -- Joint measurability of `(y, Θ) ↦ jointMixWeight τ σ G k n y Θ`.
  have hw : Measurable (fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) =>
      jointMixWeight τ σ G k n p.1 p.2) := by
    refine Finset.measurable_prod _ fun j _ =>
      (measurable_mixWeight_pair _ _ G k n).comp (f := fun p : _ × (Fin J → _) => (p.1, p.2 j)) ?_
    fun_prop
  simp_rw [randJointPosterior_apply]
  exact hw.lintegral_prod_right.inv.mul hw.lintegral_prod_right

/-- Lemma `pf:lem:tp`: `Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y) / Π^⊗(𝒞 ∣ y)`, for every set `B`. -/
theorem randJointPosterior_eq_cond (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ)
    (B : Set (Fin J → Fin n → ℝ)) :
    randJointPosterior τ σ G k n y B =
      prodPosterior τ σ G k n y (B ∩ orderSet J n) / prodPosterior τ σ G k n y (orderSet J n) := by
  -- Each `Z_j = ∫ mixWeight_j` is in `(0, ∞)` and each `Π_j(· ∣ y)` is a probability measure.
  have hP (j) := posterior_proper k n hn _ _ (hτ j).1 (hτ j).2 (hσ j) G ‹_› hG y
  have := fun j => (hP j).2.2
  -- The density of the product (Lemma `pf:lem:tp`), checked on boxes by Tonelli.
  have hden : prodPosterior τ σ G k n y = (∏ j, (∫⁻ θ, mixWeight (τ j) (σ j) G k n y θ)⁻¹) •
      volume.withDensity (jointMixWeight τ σ G k n y) := by
    refine Measure.pi_eq fun s hs => ?_
    simp [withDensity_apply', jointMixWeight, randPosterior_apply _ _ _ _ _ _ (hs _),
      Finset.prod_mul_distrib, ← lintegral_fin_pi_prod (μ := fun j => volume.restrict (s j))
        fun j => measurable_mixWeight (τ j) (σ j) G k n y, ← Measure.restrict_pi_pi, ← volume_pi]
  simp [hden, withDensity_apply', randJointPosterior_apply]
  rw [ENNReal.mul_div_mul_left, div_eq_mul_inv, mul_comm]
  · exact Finset.prod_ne_zero_iff.mpr fun j _ => by simp [(hP j).2.1.ne]
  · exact ENNReal.prod_ne_top fun j _ => by simp [(hP j).1.ne']

end BQTF.RandLamJoint
