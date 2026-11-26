import BQTF.Basic

open MeasureTheory Set Finset
open scoped ENNReal

noncomputable section

namespace BQTF

theorem continuous_laplacePDF (lam : ℝ) : Continuous (laplacePDF lam) := by
  unfold laplacePDF
  fun_prop

theorem laplacePDF_nonneg {lam : ℝ} (hlam : 0 ≤ lam) (x : ℝ) :
    0 ≤ laplacePDF lam x := by unfold laplacePDF; positivity

theorem integrable_laplacePDF {lam : ℝ} (hlam : 0 < lam) :
    Integrable (laplacePDF lam) := by
  have hp : IntegrableOn (laplacePDF lam) (Ioi 0) := by
    refine ((integrableOn_exp_mul_Ioi (a := -lam) (neg_neg_of_pos hlam) 0).const_mul
      (lam / 2)).congr ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    simp [laplacePDF, abs_of_pos (show 0 < x from hx), neg_mul]
  have hn : IntegrableOn (laplacePDF lam) (Iic 0) := by
    refine ((integrableOn_exp_mul_Iic hlam 0).const_mul (lam / 2)).congr ?_
    filter_upwards [ae_restrict_mem measurableSet_Iic] with x hx
    simp [laplacePDF, abs_of_nonpos (show x ≤ 0 from hx)]
  have h := hn.union hp
  simpa only [Iic_union_Ioi, integrableOn_univ] using h

theorem laplace_probability {lam : ℝ} (hlam : 0 < lam) :
    IsProbabilityMeasure (laplace lam) := by
  constructor
  rw [laplace, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ,
    ← ofReal_integral_eq_lintegral_ofReal (integrable_laplacePDF hlam)
      (Filter.Eventually.of_forall (laplacePDF_nonneg hlam.le))]
  suffices (∫ x, laplacePDF lam x) = 1 by rw [this, ENNReal.ofReal_one]
  simp only [laplacePDF, ← neg_mul]
  change (∫ x : ℝ, (fun z => lam / 2 * Real.exp (-lam * z)) |x|) = 1
  rw [integral_comp_abs (f := fun z => lam / 2 * Real.exp (-lam * z)),
    integral_const_mul, integral_exp_mul_Ioi (neg_neg_of_pos hlam)]
  simp
  field_simp

theorem Qlam_probability (d : ℕ) {lam : ℝ} (hlam : 0 < lam) :
    IsProbabilityMeasure (Qlam d lam) := by
  let : IsProbabilityMeasure (laplace lam) := laplace_probability hlam
  unfold Qlam
  infer_instance

/-- Product Laplace density with respect to Lebesgue measure. -/
def laplaceWeight {d : ℕ} (lam : ℝ) (x : Fin d → ℝ) : ℝ :=
  (lam / 2) ^ d * Real.exp (-(lam * l1norm x))

theorem continuous_laplaceWeight {d : ℕ} (lam : ℝ) :
    Continuous (laplaceWeight (d := d) lam) := by
  unfold laplaceWeight l1norm
  fun_prop

theorem laplaceWeight_nonneg {d : ℕ} {lam : ℝ} (hlam : 0 ≤ lam) (x : Fin d → ℝ) :
    0 ≤ laplaceWeight lam x := by unfold laplaceWeight; positivity

private theorem laplaceWeight_eq_prod {d : ℕ} (lam : ℝ) (x : Fin d → ℝ) :
    laplaceWeight lam x = ∏ i, laplacePDF lam (x i) := by
  simp only [laplaceWeight, laplacePDF, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.card_univ, Fintype.card_fin, ← Real.exp_sum, l1norm, Finset.mul_sum,
    ← Finset.sum_neg_distrib]

theorem Qlam_eq_withDensity (d : ℕ) {lam : ℝ} (hlam : 0 < lam) :
    Qlam d lam = volume.withDensity (fun x => ENNReal.ofReal (laplaceWeight lam x)) := by
  let : IsProbabilityMeasure (laplace lam) := laplace_probability hlam
  unfold Qlam
  refine Measure.pi_eq (fun s hs => ?_)
  rw [withDensity_apply _ (MeasurableSet.univ_pi hs), volume_pi, Measure.restrict_pi_pi]
  have hint : Integrable (fun x : Fin d → ℝ => ∏ i, laplacePDF lam (x i))
      (Measure.pi fun i => volume.restrict (s i)) :=
    Integrable.fin_nat_prod (fun _ => (integrable_laplacePDF hlam).restrict)
  simp_rw [laplaceWeight_eq_prod]
  rw [← ofReal_integral_eq_lintegral_ofReal hint (Filter.Eventually.of_forall
    (fun x => Finset.prod_nonneg (fun i _ => laplacePDF_nonneg hlam.le (x i)))),
    integral_fintype_prod_eq_prod (fun _ x => laplacePDF lam x),
    ENNReal.ofReal_prod_of_nonneg (fun i _ => integral_nonneg (laplacePDF_nonneg hlam.le))]
  apply Finset.prod_congr rfl
  intro i _
  rw [laplace, withDensity_apply _ (hs i),
    ofReal_integral_eq_lintegral_ofReal (integrable_laplacePDF hlam).restrict
      (Filter.Eventually.of_forall (laplacePDF_nonneg hlam.le))]

/-- Translating a measurable event translates its argument in the density integral. -/
theorem Qlam_translate {d : ℕ} {lam : ℝ} (hlam : 0 < lam) (h : Fin d → ℝ)
    {S : Set (Fin d → ℝ)} (hS : MeasurableSet S) :
    Qlam d lam {x | x - h ∈ S} =
      ∫⁻ x in S, ENNReal.ofReal (laplaceWeight lam (x + h)) := by
  let T := (fun x : Fin d → ℝ => x - h) ⁻¹' S
  have hT : MeasurableSet T := hS.preimage (by fun_prop)
  have he : (fun x : Fin d → ℝ => x + h) ⁻¹' T = S := by ext x; simp [T]
  change Qlam d lam T = _
  rw [Qlam_eq_withDensity d hlam, withDensity_apply _ hT, ← he]
  have htrans := measurePreserving_add_right (volume : Measure (Fin d → ℝ)) h
  exact (htrans.setLIntegral_comp_preimage hT
    (continuous_laplaceWeight lam).measurable.ennreal_ofReal).symm

theorem Qlam_neg_preimage {d : ℕ} {lam : ℝ} (hlam : 0 < lam)
    {S : Set (Fin d → ℝ)} (hS : MeasurableSet S) :
    Qlam d lam ((fun x => -x) ⁻¹' S) = Qlam d lam S := by
  rw [Qlam_eq_withDensity d hlam, withDensity_apply _ (hS.preimage (by fun_prop)),
    withDensity_apply _ hS]
  simpa [laplaceWeight, l1norm] using
    (Measure.measurePreserving_neg (volume : Measure (Fin d → ℝ))).setLIntegral_comp_preimage
      hS (continuous_laplaceWeight lam).measurable.ennreal_ofReal

/-- Removing any one coordinate gives the Laplace product of the remaining coordinates. -/
theorem Qlam_lintegral_insertNth {d : ℕ} {lam : ℝ} (hlam : 0 < lam) (j : Fin (d + 1))
    {f : (Fin (d + 1) → ℝ) → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ x, f x ∂Qlam (d + 1) lam =
      ∫⁻ t, ∫⁻ x, f (j.insertNth t x) ∂Qlam d lam ∂laplace lam := by
  let : IsProbabilityMeasure (laplace lam) := laplace_probability hlam
  let : IsProbabilityMeasure (Qlam d lam) := Qlam_probability d hlam
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (d + 1) => ℝ) j
  have he : MeasurePreserving e (Qlam (d + 1) lam) ((laplace lam).prod (Qlam d lam)) :=
    measurePreserving_piFinSuccAbove (fun _ => laplace lam) j
  rw [← he.symm.lintegral_comp (f := f) hf]
  rw [lintegral_prod (fun z => f (e.symm z)) (hf.comp e.symm.measurable).aemeasurable]
  rfl

end BQTF
