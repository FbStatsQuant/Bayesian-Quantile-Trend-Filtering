import BQTF.Joint.Product
import BQTF.RandLam.Mixture
import BQTF.RandLamJoint.Spec

/-!
# Form and propriety of the joint random-penalty posterior

Tonelli gives the marginal on trends of the paper's eq. `pf:eq:joint`. The normalizer
is positive on the ordered box from Lemma `pf:lem:tp`(c) and bounded by the product
of the single-level normalizers, as in Proposition `pf:prop:proper`(a).
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- Tonelli for a product of functions, each depending on one coordinate. -/
private lemma lintegral_fin_prod_measure {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [SigmaFinite μ] {J : ℕ} (f : Fin J → α → ℝ≥0∞)
    (hf : ∀ j, Measurable (f j)) :
    ∫⁻ x : Fin J → α, (∏ j, f j (x j)) ∂(Measure.pi fun _ => μ) =
      ∏ j, ∫⁻ t, f j t ∂μ := by
  induction J with
  | zero => simp [Measure.pi_empty_univ]
  | succ J ih =>
    have hpres := (measurePreserving_piFinSuccAbove (fun _ : Fin (J + 1) => μ) 0).symm
    rw [← hpres.lintegral_comp_emb (MeasurableEquiv.measurableEmbedding _)
      (fun x : Fin (J + 1) → α => ∏ j, f j (x j))]
    have hprod : (fun p : α × (Fin J → α) =>
        ∏ j, f j ((MeasurableEquiv.piFinSuccAbove (fun _ => α) 0).symm p j)) =
        fun p : α × (Fin J → α) => f 0 p.1 * ∏ j : Fin J, f j.succ (p.2 j) := by
      funext p
      rw [Fin.prod_univ_succ]
      simp [MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
    rw [hprod]
    have htail : Measurable (fun x : Fin J → α => ∏ j : Fin J, f j.succ (x j)) :=
      Finset.measurable_prod _ fun j _ => (hf j.succ).comp (measurable_pi_apply j)
    rw [lintegral_prod_mul (hf 0).aemeasurable htail.aemeasurable,
      ih (fun j => f j.succ) (fun j => hf j.succ), Fin.prod_univ_succ]

private lemma randJointPosterior_apply {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ)
    (k n : ℕ) (y : Fin n → ℝ) {B : Set (Fin J → Fin n → ℝ)} (hB : MeasurableSet B) :
    randJointPosterior τ σ G k n y B =
      (∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ)⁻¹ *
        ∫⁻ Θ in B ∩ orderSet J n, jointMixWeight τ σ G k n y Θ := by
  rw [randJointPosterior, Measure.smul_apply, withDensity_apply _ hB,
    Measure.restrict_restrict hB, smul_eq_mul]

/-- Integrating the independent penalties first gives the product of the mixed densities. -/
private lemma setLIntegral_jointMixWeight {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ)
    [SigmaFinite G] (k n : ℕ) (y : Fin n → ℝ) (S : Set (Fin J → Fin n → ℝ)) :
    ∫⁻ Θ in S, jointMixWeight τ σ G k n y Θ =
      ∫⁻ lam, (∫⁻ Θ in S, ∏ j, randWeight (τ j) (σ j) k n y (Θ j) (lam j))
        ∂(Measure.pi fun _ : Fin J => G) := by
  have hargs (j : Fin J) : Measurable (fun p : (Fin J → Fin n → ℝ) × (Fin J → ℝ) =>
      (y, p.1 j, p.2 j)) :=
    measurable_const.prodMk (((measurable_pi_apply j).comp measurable_fst).prodMk
      ((measurable_pi_apply j).comp measurable_snd))
  have hmeas : Measurable (fun p : (Fin J → Fin n → ℝ) × (Fin J → ℝ) =>
      ∏ j, randWeight (τ j) (σ j) k n y (p.1 j) (p.2 j)) :=
    Finset.measurable_prod _ fun j _ => (measurable_randWeight (τ j) (σ j) k n).comp (hargs j)
  calc
    _ = ∫⁻ Θ in S, (∫⁻ lam, ∏ j, randWeight (τ j) (σ j) k n y (Θ j) (lam j)
        ∂(Measure.pi fun _ : Fin J => G)) := by
      apply lintegral_congr
      intro Θ
      exact (lintegral_fin_prod_measure G (fun j => randWeight (τ j) (σ j) k n y (Θ j))
        (fun j => (measurable_randWeight (τ j) (σ j) k n).comp
          (measurable_const.prodMk (measurable_const.prodMk measurable_id)))).symm
    _ = _ := lintegral_lintegral_swap hmeas.aemeasurable

/-- The posterior on trends is the paper's ratio with the penalties integrated outside. -/
theorem joint_posterior_form : JointPosteriorFormStatement := by
  intro k n J _ τ σ _ _ G hGp _ y B hB
  rw [randJointPosterior_apply τ σ G k n y hB, setLIntegral_jointMixWeight,
    setLIntegral_jointMixWeight, div_eq_mul_inv, mul_comm]

/-- The non-crossing set contains the product of unit boxes with ordered coordinates. -/
private lemma volume_orderSet_pos (J n : ℕ) :
    0 < (volume : Measure (Fin J → Fin n → ℝ)) (orderSet J n) := by
  let box (j : Fin J) : Set (Fin n → ℝ) :=
    Set.univ.pi fun _ : Fin n => Set.Ioo (j.val : ℝ) ((j.val : ℝ) + 1)
  have hsub : Set.univ.pi box ⊆ orderSet J n := by
    intro Θ hΘ i j₁ j₂ hle
    obtain rfl | hlt := eq_or_lt_of_le hle
    · exact le_rfl
    · have hstep : (j₁.val : ℝ) + 1 ≤ (j₂.val : ℝ) := by exact_mod_cast hlt
      have hleft := (hΘ j₁ (Set.mem_univ j₁) i (Set.mem_univ i)).2
      have hright := (hΘ j₂ (Set.mem_univ j₂) i (Set.mem_univ i)).1
      exact hleft.le.trans (hstep.trans hright.le)
  have hbox : ∀ j, volume (box j) = 1 := by
    intro j
    change volume (Set.univ.pi fun _ : Fin n => Set.Ioo (j.val : ℝ) ((j.val : ℝ) + 1)) = 1
    rw [volume_pi_pi]
    simp [Real.volume_Ioo]
  have hvol : volume (Set.univ.pi box) = 1 := by
    rw [volume_pi_pi]
    simp [hbox]
  exact zero_lt_one.trans_le (hvol ▸ measure_mono hsub)

/-- The restricted normalizer is positive and finite, giving a probability measure. -/
theorem joint_posterior_proper : JointPosteriorProperStatement := by
  intro k n J hn τ σ hτ hσ G hGp hG y
  have hmeas : Measurable (jointMixWeight τ σ G k n y) :=
    Finset.measurable_prod _ fun j _ =>
      (measurable_mixWeight (τ j) (σ j) G k n y).comp (measurable_pi_apply j)
  have hsupp : Function.support (jointMixWeight τ σ G k n y) = Set.univ := by
    ext Θ
    simp only [Function.mem_support, Set.mem_univ, iff_true, jointMixWeight]
    exact Finset.prod_ne_zero_iff.mpr fun j _ => (mixWeight_pos (τ j) (σ j) G hG k n y (Θ j)).ne'
  have hpos : 0 < ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ := by
    rw [lintegral_pos_iff_support hmeas, hsupp, Measure.restrict_apply MeasurableSet.univ,
      Set.univ_inter]
    exact volume_orderSet_pos J n
  have hfin : ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ < ∞ := by
    refine (setLIntegral_le_lintegral _ _).trans_lt ?_
    change (∫⁻ Θ : Fin J → Fin n → ℝ, ∏ j, mixWeight (τ j) (σ j) G k n y (Θ j)
      ∂(Measure.pi fun _ => volume)) < ∞
    rw [lintegral_fin_prod_measure _ _ (fun j => measurable_mixWeight (τ j) (σ j) G k n y)]
    exact (ENNReal.prod_ne_top fun j _ =>
      (lintegral_mixWeight_lt_top k n hn (τ j) (σ j) (hτ j).1 (hτ j).2 (hσ j) G hG y).ne).lt_top
  refine ⟨hpos, hfin, ⟨?_⟩⟩
  rw [randJointPosterior_apply τ σ G k n y MeasurableSet.univ, Set.univ_inter]
  exact ENNReal.inv_mul_cancel hpos.ne' hfin.ne

end BQTF.RandLamJoint
