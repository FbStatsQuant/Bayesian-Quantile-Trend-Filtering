import BQTF.Joint.Product
import BQTF.RandLam.Mixture
import BQTF.RandLamJoint.Spec

/-!
# Form and propriety of the joint random-penalty posterior

Tonelli gives the marginal on trends of the paper's eq. `pf:eq:joint`. The normalizer
is positive on the ordered box from Lemma `pf:lem:tp`(c) and bounded by the product
of the single-level normalizers, as in Proposition `pf:prop:proper`(a).

The Tonelli lemma `lintegral_fin_pi_prod` and `randJointPosterior_apply` are also used by
`RandLamJoint/Product.lean`.
-/

namespace BQTF.RandLamJoint

open MeasureTheory RandLam
open scoped ENNReal

/-- Tonelli for a product of functions, each depending on one coordinate, under a product of
σ-finite measures (which may differ by coordinate). -/
lemma lintegral_fin_pi_prod {α : Type*} [MeasurableSpace α] {J : ℕ} {μ : Fin J → Measure α}
    [∀ j, SigmaFinite (μ j)] {f : Fin J → α → ℝ≥0∞} (hf : ∀ j, Measurable (f j)) :
    ∫⁻ x, ∏ j, f j (x j) ∂Measure.pi μ = ∏ j, ∫⁻ t, f j t ∂μ j := by
  induction J with
  | zero => simp [Measure.pi_empty_univ]
  | succ J ih =>
    rw [(measurePreserving_piFinSuccAbove μ 0).symm.lintegral_map_equiv _ _]
    simp [Fin.prod_univ_succ]
    have h : Measurable (fun x : Fin J → α => ∏ j, f j.succ (x j)) :=
      Finset.measurable_prod _ fun j _ => (hf j.succ).comp (measurable_pi_apply j)
    rw [lintegral_prod_mul (hf 0).aemeasurable h.aemeasurable,
      ih (μ := fun j => μ j.succ) fun j => hf j.succ]

/-- `Π_𝒞(B ∣ y) = (∫_𝒞 jointMixWeight)⁻¹ ∫_{B ∩ 𝒞} jointMixWeight`, for every set `B`. -/
lemma randJointPosterior_apply {J k n τ σ G y B} :
    randJointPosterior τ σ G k n y B =
      (∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ)⁻¹ *
        ∫⁻ Θ in B ∩ orderSet J n, jointMixWeight τ σ G k n y Θ := by
  simp [randJointPosterior, withDensity_apply',
    Measure.restrict_restrict' (measurableSet_orderSet J n)]

/-- The posterior on trends is the paper's ratio with the penalties integrated outside. -/
theorem joint_posterior_form : JointPosteriorFormStatement := by
  intro k n J _ τ σ _ _ G _ _ y B _
  -- Integrating the independent penalties first gives the product of the mixed densities.
  have hswap (S) : ∫⁻ Θ in S, jointMixWeight τ σ G k n y Θ =
      ∫⁻ lam, (∫⁻ Θ in S, ∏ j, randWeight (τ j) (σ j) k n y (Θ j) (lam j))
        ∂Measure.pi fun _ => G := by
    rw [← lintegral_lintegral_swap]
    · refine lintegral_congr fun Θ => Eq.symm (lintegral_fin_pi_prod fun j => ?_)
      exact (measurable_randWeight _ _ k n).comp (f := fun l => (y, Θ j, l)) (by fun_prop)
    · apply Measurable.aemeasurable
      refine Finset.measurable_prod _ fun j _ => (measurable_randWeight _ _ k n).comp
        (f := fun p : (Fin J → _) × (Fin J → _) => (y, p.1 j, p.2 j)) ?_
      fun_prop
  rw [randJointPosterior_apply, hswap, hswap, div_eq_mul_inv, mul_comm]

/-- The restricted normalizer is positive and finite, giving a probability measure. -/
theorem joint_posterior_proper : JointPosteriorProperStatement := by
  intro k n J hn τ σ hτ hσ G _ hG y
  -- The non-crossing set contains the product of unit boxes with ordered coordinates.
  have hpos : 0 < ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ := by
    rw [setLIntegral_pos_iff]
    · refine lt_of_lt_of_le (b := volume (Set.Icc (fun (j : Fin J) (_ : Fin n) => (j.1 : ℝ))
        fun j _ => (j.1.succ : ℝ))) ?_ (measure_mono fun Θ hΘ => ?_)
      · simp [← Set.pi_univ_Icc, volume_pi_pi]
      · refine ⟨Finset.prod_ne_zero_iff.mpr fun j _ => (mixWeight_pos _ _ G hG k n y _).ne',
          fun i j₁ j₂ hle => ?_⟩
        rcases hle.eq_or_lt with rfl | hlt
        · rfl
        · exact (hΘ.2 j₁ i).trans (le_trans (Nat.cast_le.mpr hlt) (hΘ.1 j₂ i))
    · exact Finset.measurable_prod _ fun j _ =>
        (measurable_mixWeight _ _ G k n y).comp (measurable_pi_apply j)
  have hfin : ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ < ∞ :=
    (setLIntegral_le_lintegral _ _).trans_lt <| (lintegral_fin_pi_prod
      fun j => measurable_mixWeight _ _ G k n y).trans_lt <| ENNReal.prod_lt_top
        fun j _ => lintegral_mixWeight_lt_top k n hn _ _ (hτ j).1 (hτ j).2 (hσ j) G hG y
  refine ⟨hpos, hfin, ⟨?_⟩⟩
  simp [randJointPosterior_apply, ENNReal.inv_mul_cancel hpos.ne' hfin.ne]

end BQTF.RandLamJoint
