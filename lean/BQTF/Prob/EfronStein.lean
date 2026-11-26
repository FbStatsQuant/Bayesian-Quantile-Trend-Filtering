import Mathlib

/-!
# The Efron–Stein inequality for product measures on `Fin n → ℝ`

We prove the Efron–Stein inequality (Boucheron–Lugosi–Massart, *Concentration Inequalities*,
Theorem 3.1) for product probability measures `Measure.pi μ` on `Fin n → ℝ`, in the form

* `efronStein_two` : `2 * Var f ≤ ∑ i, E_y E_z (f y - f (update y i z))²`,
* `efronStein`     : `Var f ≤ 2⁻¹ * ∑ i, E_y E_z (f y - f (update y i z))²`,
* `efronStein_oneSided` : `Var f ≤ ∑ i, E_y E_z ((f y - f (update y i z))₊)²`.

All statements use `evariance` and lower Lebesgue integrals of `ENNReal.ofReal` of squares,
so no integrability side conditions appear on the right-hand side.

The proof is by induction on `n`, splitting off the coordinate `0` with
`MeasurableEquiv.piFinSuccAbove` and using the law of total variance. The key one-dimensional
facts are proved for arbitrary (a.e.-strongly measurable) functions, using the convention that
`∫⁻ ofReal (h²) = ∞` and `evariance h = ∞` when `h ∉ L²`, so no a.e. bookkeeping is needed.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace BQTF.Prob

section OneDim

variable {α : Type*} [MeasurableSpace α] {ν : Measure α} [IsProbabilityMeasure ν]

omit [IsProbabilityMeasure ν] in
/-- If `h ∉ L²(ν)`, then `∫⁻ ofReal (h²) = ∞`. -/
lemma lintegral_ofReal_sq_eq_top {h : α → ℝ} (hm : AEStronglyMeasurable h ν)
    (hh : ¬ MemLp h 2 ν) : ∫⁻ x, ENNReal.ofReal (h x ^ 2) ∂ν = ∞ := by
  by_contra hne
  apply hh
  rw [memLp_two_iff_integrable_sq hm]
  refine ⟨hm.pow 2, ?_⟩
  rw [hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall fun x => sq_nonneg (h x))]
  exact lt_top_iff_ne_top.2 hne

/-- `E (h - c)² = Var h + (E h - c)²` for `h ∈ L²`. -/
lemma lintegral_sq_sub_const_of_memLp {h : α → ℝ} (hh : MemLp h 2 ν) (c : ℝ) :
    ∫⁻ x, ENNReal.ofReal ((h x - c) ^ 2) ∂ν =
      evariance h ν + ENNReal.ofReal ((∫ x, h x ∂ν - c) ^ 2) := by
  have hi : Integrable (fun x => (h x - c) ^ 2) ν :=
    (hh.sub (memLp_const c)).integrable_sq
  have h1 : Integrable h ν := hh.integrable one_le_two
  rw [← ofReal_integral_eq_lintegral_ofReal hi (Filter.Eventually.of_forall fun x => sq_nonneg _),
    ← hh.ofReal_variance_eq, ← ENNReal.ofReal_add (variance_nonneg _ _) (sq_nonneg _),
    variance_eq_integral hh.aestronglyMeasurable.aemeasurable]
  congr 1
  set m := ∫ y, h y ∂ν with hm
  have h2 : Integrable (fun x => (h x - m) ^ 2) ν :=
    (hh.sub (memLp_const m)).integrable_sq
  have i3 : Integrable (fun x => (2 * (m - c)) * (h x - m)) ν :=
    (h1.sub (integrable_const m)).const_mul _
  have e1 : ∫ x, (h x - c) ^ 2 ∂ν =
      ∫ x, ((h x - m) ^ 2 + (2 * (m - c)) * (h x - m) + (m - c) ^ 2) ∂ν := by
    congr 1; ext x; ring
  have i23 : Integrable (fun x => (h x - m) ^ 2 + (2 * (m - c)) * (h x - m)) ν := h2.add i3
  rw [e1, integral_add i23 (integrable_const _), integral_add h2 i3,
    integral_const_mul, integral_sub h1 (integrable_const m), integral_const, integral_const]
  simp [← hm]

/-- `E (h - c)² = Var h + (E h - c)²` for every a.e.-strongly measurable `h`
(both sides are `∞` when `h ∉ L²`). -/
lemma lintegral_sq_sub_const {h : α → ℝ} (hm : AEStronglyMeasurable h ν) (c : ℝ) :
    ∫⁻ x, ENNReal.ofReal ((h x - c) ^ 2) ∂ν =
      evariance h ν + ENNReal.ofReal ((∫ x, h x ∂ν - c) ^ 2) := by
  by_cases hh : MemLp h 2 ν
  · exact lintegral_sq_sub_const_of_memLp hh c
  have h1 : ¬ MemLp (fun x => h x - c) 2 ν := fun h' =>
    hh (MemLp.ae_eq (Filter.Eventually.of_forall fun x => by simp) (h'.add (memLp_const c)))
  rw [lintegral_ofReal_sq_eq_top (h := fun x => h x - c) (hm.sub aestronglyMeasurable_const) h1,
    evariance_eq_top hm hh, top_add]

/-- Jensen: `(E h)² ≤ E h²`. -/
lemma ofReal_sq_integral_le {h : α → ℝ} (hm : AEStronglyMeasurable h ν) :
    ENNReal.ofReal ((∫ x, h x ∂ν) ^ 2) ≤ ∫⁻ x, ENNReal.ofReal (h x ^ 2) ∂ν := by
  have := lintegral_sq_sub_const hm 0
  simp only [sub_zero] at this
  rw [this]
  exact le_add_self

/-- Jensen for differences: `(E a - E b)² ≤ E (a - b)²`, for all a.e.-strongly measurable `a, b`
(with the Bochner-integral junk convention). -/
lemma ofReal_sq_integral_sub_le {a b : α → ℝ} (ha : AEStronglyMeasurable a ν)
    (hb : AEStronglyMeasurable b ν) :
    ENNReal.ofReal ((∫ x, a x ∂ν - ∫ x, b x ∂ν) ^ 2) ≤
      ∫⁻ x, ENNReal.ofReal ((a x - b x) ^ 2) ∂ν := by
  by_cases ia : Integrable a ν <;> by_cases ib : Integrable b ν
  · rw [← integral_sub ia ib]
    exact ofReal_sq_integral_le (h := fun x => a x - b x) (ha.sub hb)
  · rw [lintegral_ofReal_sq_eq_top (h := fun x => a x - b x) (ha.sub hb)]
    · exact le_top
    · intro h'
      exact ib ((ia.sub (h'.integrable one_le_two)).congr
        (Filter.Eventually.of_forall fun x => by simp))
  · rw [lintegral_ofReal_sq_eq_top (h := fun x => a x - b x) (ha.sub hb)]
    · exact le_top
    · intro h'
      exact ia (((h'.integrable one_le_two).add ib).congr
        (Filter.Eventually.of_forall fun x => by simp))
  · rw [integral_undef ia, integral_undef ib]; simp

/-- `E_{x,x'} (h x - h x')² = 2 Var h` for every measurable `h`. -/
lemma lintegral_lintegral_sq_sub {h : α → ℝ} (hm : Measurable h) :
    ∫⁻ x, ∫⁻ x', ENNReal.ofReal ((h x - h x') ^ 2) ∂ν ∂ν = 2 * evariance h ν := by
  have inner : ∀ x, ∫⁻ x', ENNReal.ofReal ((h x - h x') ^ 2) ∂ν =
      evariance h ν + ENNReal.ofReal ((h x - ∫ y, h y ∂ν) ^ 2) := by
    intro x
    have := lintegral_sq_sub_const hm.aestronglyMeasurable (h x) (ν := ν)
    rw [show (∫ y, h y ∂ν - h x) ^ 2 = (h x - ∫ y, h y ∂ν) ^ 2 by ring] at this
    rw [← this]
    congr 1; ext x'; congr 1; ring
  simp_rw [inner]
  rw [lintegral_add_left measurable_const, lintegral_const, measure_univ, mul_one,
    ← evariance_eq_lintegral_ofReal h ν, two_mul]

end OneDim

/-- **Efron–Stein inequality** (two-sided, doubled form) for product probability measures on
`Fin n → ℝ`: `2 Var f ≤ ∑ᵢ E_y E_z (f y - f (update y i z))²`. -/
theorem efronStein_two {n : ℕ} (μ : Fin n → Measure ℝ) [∀ i, IsProbabilityMeasure (μ i)]
    {f : (Fin n → ℝ) → ℝ} (hfm : Measurable f) (hfi : Integrable f (Measure.pi μ)) :
    2 * evariance f (Measure.pi μ) ≤
      ∑ i, ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2)
        ∂(μ i) ∂(Measure.pi μ) := by
  induction n with
  | zero =>
    obtain ⟨c, hc⟩ : ∃ c, ∀ y, f y = c :=
      ⟨f default, fun y => congrArg f (Subsingleton.elim _ _)⟩
    have : evariance f (Measure.pi μ) = 0 := by
      rw [evariance_eq_lintegral_ofReal]
      simp [hc]
    simp [this]
  | succ n ih =>
    classical
    set P : Measure (Fin n → ℝ) := Measure.pi (fun j => μ (Fin.succAbove 0 j)) with hP
    let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0
    have hmp : MeasurePreserving e.symm ((μ 0).prod P) (Measure.pi μ) :=
      (measurePreserving_piFinSuccAbove μ 0).symm e
    have hsymm : ∀ x u, e.symm (x, u) = Fin.insertNth 0 x u := fun _ _ => rfl
    have hemb : MeasurableEmbedding e.symm := e.symm.measurableEmbedding
    set F : ℝ × (Fin n → ℝ) → ℝ := fun p => f (e.symm p) with hFdef
    have hF : Measurable F := hfm.comp e.symm.measurable
    have hFi : Integrable F ((μ 0).prod P) := (hmp.integrable_comp_emb hemb).2 hfi
    have hFx : ∀ u, Measurable fun x => F (x, u) := fun u =>
      hF.comp (measurable_id.prodMk measurable_const)
    set g : (Fin n → ℝ) → ℝ := fun u => ∫ x, F (x, u) ∂(μ 0) with hgdef
    have hg : Measurable g :=
      (hF.stronglyMeasurable.integral_prod_left' (μ := μ 0)).measurable
    have hgi : Integrable g P := hFi.integral_prod_right
    -- measurability of the integrands on the right-hand side
    have hmeasT : ∀ i : Fin (n + 1), Measurable (fun q : (Fin (n + 1) → ℝ) × ℝ =>
        ENNReal.ofReal ((f q.1 - f (Function.update q.1 i q.2)) ^ 2)) := fun i =>
      (((hfm.comp measurable_fst).sub (hfm.comp measurable_update')).pow_const 2).ennreal_ofReal
    have hΦ : ∀ i : Fin (n + 1), Measurable (fun y =>
        ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2) ∂(μ i)) := fun i =>
      (hmeasT i).lintegral_prod_right'
    -- transport of a right-hand-side term to the product `(μ 0) ⊗ P`
    have htrans : ∀ i : Fin (n + 1),
        ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2) ∂(μ i)
          ∂(Measure.pi μ) =
        ∫⁻ u, ∫⁻ x, ∫⁻ z, ENNReal.ofReal
          ((f (Fin.insertNth 0 x u) - f (Function.update (Fin.insertNth 0 x u) i z)) ^ 2)
          ∂(μ i) ∂(μ 0) ∂P := by
      intro i
      rw [← hmp.lintegral_comp_emb hemb
        (fun y => ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2) ∂(μ i)),
        lintegral_prod_symm' (fun p => ∫⁻ z, ENNReal.ofReal
          ((f (e.symm p) - f (Function.update (e.symm p) i z)) ^ 2) ∂(μ i))
          ((hΦ i).comp e.symm.measurable)]
      rfl
    -- step 1: law of total variance
    have hmean : ∫ y, f y ∂(Measure.pi μ) = ∫ u, g u ∂P := by
      rw [← hmp.integral_comp' f]
      exact integral_prod_symm F hFi
    have hstep1 : evariance f (Measure.pi μ) =
        ∫⁻ u, evariance (fun x => F (x, u)) (μ 0) ∂P + evariance g P := by
      set m := ∫ u, g u ∂P with hm
      have h1 : evariance f (Measure.pi μ) =
          ∫⁻ y, ENNReal.ofReal ((f y - m) ^ 2) ∂(Measure.pi μ) := by
        rw [evariance_eq_lintegral_ofReal f (Measure.pi μ), hmean]
      have h2 : ∫⁻ y, ENNReal.ofReal ((f y - m) ^ 2) ∂(Measure.pi μ) =
          ∫⁻ p, ENNReal.ofReal ((F p - m) ^ 2) ∂((μ 0).prod P) :=
        (hmp.lintegral_comp_emb hemb (fun y => ENNReal.ofReal ((f y - m) ^ 2))).symm
      have h3 : ∫⁻ p, ENNReal.ofReal ((F p - m) ^ 2) ∂((μ 0).prod P) =
          ∫⁻ u, ∫⁻ x, ENNReal.ofReal ((F (x, u) - m) ^ 2) ∂(μ 0) ∂P :=
        lintegral_prod_symm' _ (((hF.sub_const m).pow_const 2).ennreal_ofReal)
      have h4 : ∀ u, ∫⁻ x, ENNReal.ofReal ((F (x, u) - m) ^ 2) ∂(μ 0) =
          evariance (fun x => F (x, u)) (μ 0) + ENNReal.ofReal ((g u - m) ^ 2) :=
        fun u => lintegral_sq_sub_const (hFx u).aestronglyMeasurable m
      have h5 : ∫⁻ u, ENNReal.ofReal ((g u - m) ^ 2) ∂P = evariance g P := by
        rw [evariance_eq_lintegral_ofReal g P]
      rw [h1, h2, h3]
      simp_rw [h4]
      rw [lintegral_add_right _ (((hg.sub_const m).pow_const 2).ennreal_ofReal), h5]
    -- step 2: the coordinate `0`
    have hT0 : ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y 0 z)) ^ 2) ∂(μ 0)
          ∂(Measure.pi μ) = 2 * ∫⁻ u, evariance (fun x => F (x, u)) (μ 0) ∂P := by
      rw [htrans 0, ← lintegral_const_mul' _ _ (by simp)]
      refine lintegral_congr fun u => ?_
      rw [← lintegral_lintegral_sq_sub (hFx u)]
      refine lintegral_congr fun x => lintegral_congr fun z => ?_
      simp only [Fin.update_insertNth, hFdef, hsymm]
    -- step 3: the other coordinates, via pointwise Jensen
    have hTj : ∀ j : Fin n,
        ∫⁻ u, ∫⁻ z, ENNReal.ofReal ((g u - g (Function.update u j z)) ^ 2)
          ∂(μ (Fin.succAbove 0 j)) ∂P ≤
        ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y (Fin.succAbove 0 j) z)) ^ 2)
          ∂(μ (Fin.succAbove 0 j)) ∂(Measure.pi μ) := by
      intro j
      rw [htrans]
      refine lintegral_mono fun u => ?_
      have hsw : ∫⁻ x, ∫⁻ z, ENNReal.ofReal ((f (Fin.insertNth 0 x u) -
            f (Function.update (Fin.insertNth 0 x u) (Fin.succAbove 0 j) z)) ^ 2)
            ∂(μ (Fin.succAbove 0 j)) ∂(μ 0) =
          ∫⁻ z, ∫⁻ x, ENNReal.ofReal ((F (x, u) - F (x, Function.update u j z)) ^ 2)
            ∂(μ 0) ∂(μ (Fin.succAbove 0 j)) := by
        rw [lintegral_lintegral_swap]
        · refine lintegral_congr fun z => lintegral_congr fun x => ?_
          simp only [← Fin.insertNth_update, hFdef, hsymm]
        · have : Measurable fun q : ℝ × ℝ => ENNReal.ofReal ((f (Fin.insertNth 0 q.1 u) -
              f (Function.update (Fin.insertNth 0 q.1 u) (Fin.succAbove 0 j) q.2)) ^ 2) := by
            simp only [← Fin.insertNth_update]
            exact (((hF.comp (measurable_fst.prodMk measurable_const)).sub
              (hF.comp (measurable_fst.prodMk ((measurable_update u).comp measurable_snd)))).pow_const
                2).ennreal_ofReal
          exact this.aemeasurable
      rw [hsw]
      refine lintegral_mono fun z => ?_
      exact ofReal_sq_integral_sub_le (hFx u).aestronglyMeasurable
        (hFx _).aestronglyMeasurable
    -- assemble
    have ih' := ih (fun j => μ (Fin.succAbove 0 j)) hg hgi
    calc 2 * evariance f (Measure.pi μ)
        = 2 * ∫⁻ u, evariance (fun x => F (x, u)) (μ 0) ∂P + 2 * evariance g P := by
          rw [hstep1, mul_add]
      _ ≤ ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y 0 z)) ^ 2) ∂(μ 0)
            ∂(Measure.pi μ) +
          ∑ j : Fin n, ∫⁻ y, ∫⁻ z, ENNReal.ofReal
            ((f y - f (Function.update y (Fin.succAbove 0 j) z)) ^ 2)
            ∂(μ (Fin.succAbove 0 j)) ∂(Measure.pi μ) :=
          add_le_add (le_of_eq hT0.symm) (ih'.trans (Finset.sum_le_sum fun j _ => hTj j))
      _ = _ := (Fin.sum_univ_succAbove (fun i => ∫⁻ y, ∫⁻ z,
            ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2) ∂(μ i) ∂(Measure.pi μ)) 0).symm

/-- **Efron–Stein inequality** (two-sided form) for product probability measures on
`Fin n → ℝ`: `Var f ≤ ½ ∑ᵢ E_y E_z (f y - f (update y i z))²`. -/
theorem efronStein {n : ℕ} (μ : Fin n → Measure ℝ) [∀ i, IsProbabilityMeasure (μ i)]
    {f : (Fin n → ℝ) → ℝ} (hfm : Measurable f) (hfi : Integrable f (Measure.pi μ)) :
    evariance f (Measure.pi μ) ≤
      2⁻¹ * ∑ i, ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2)
        ∂(μ i) ∂(Measure.pi μ) := by
  calc evariance f (Measure.pi μ) = 2⁻¹ * (2 * evariance f (Measure.pi μ)) :=
        (ENNReal.inv_mul_cancel_left two_ne_zero ENNReal.ofNat_ne_top).symm
    _ ≤ _ := by gcongr; exact efronStein_two μ hfm hfi

/-- Swapping the `i`-th coordinate of `y ~ Measure.pi μ` with an independent `z ~ μ i`
preserves the joint law. -/
lemma lintegral_update_swap {n : ℕ} (μ : Fin n → Measure ℝ) [∀ i, IsProbabilityMeasure (μ i)]
    (i : Fin n) {G : (Fin n → ℝ) → (Fin n → ℝ) → ENNReal}
    (hG : Measurable (Function.uncurry G)) :
    ∫⁻ y, ∫⁻ z, G y (Function.update y i z) ∂(μ i) ∂(Measure.pi μ) =
      ∫⁻ y, ∫⁻ z, G (Function.update y i z) y ∂(μ i) ∂(Measure.pi μ) := by
  classical
  cases n with
  | zero => exact i.elim0
  | succ n =>
    set P : Measure (Fin n → ℝ) := Measure.pi (fun j => μ (Fin.succAbove i j)) with hP
    let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) i
    have hmp : MeasurePreserving e.symm ((μ i).prod P) (Measure.pi μ) :=
      (measurePreserving_piFinSuccAbove μ i).symm e
    have hemb : MeasurableEmbedding e.symm := e.symm.measurableEmbedding
    have key : ∀ H : (Fin (n + 1) → ℝ) → ℝ → ENNReal, Measurable (Function.uncurry H) →
        ∫⁻ y, ∫⁻ z, H y z ∂(μ i) ∂(Measure.pi μ) =
          ∫⁻ u, ∫⁻ a, ∫⁻ z, H (Fin.insertNth i a u) z ∂(μ i) ∂(μ i) ∂P := by
      intro H hH
      have hH' : Measurable fun y => ∫⁻ z, H y z ∂(μ i) := hH.lintegral_prod_right'
      rw [← hmp.lintegral_comp_emb hemb (fun y => ∫⁻ z, H y z ∂(μ i)),
        lintegral_prod_symm' (fun p => ∫⁻ z, H (e.symm p) z ∂(μ i))
          (hH'.comp e.symm.measurable)]
      rfl
    have hm1 : Measurable (Function.uncurry fun y z => G y (Function.update y i z)) :=
      hG.comp (measurable_fst.prodMk measurable_update')
    have hm2 : Measurable (Function.uncurry fun y z => G (Function.update y i z) y) :=
      hG.comp (measurable_update'.prodMk measurable_fst)
    rw [key _ hm1, key _ hm2]
    refine lintegral_congr fun u => ?_
    rw [lintegral_lintegral_swap]
    · simp only [Fin.update_insertNth]
    · exact (hm1.comp ((e.symm.measurable.comp (measurable_fst.prodMk measurable_const)).prodMk
        measurable_snd)).aemeasurable

/-- **One-sided Efron–Stein inequality** for product probability measures on `Fin n → ℝ`:
`Var f ≤ ∑ᵢ E_y E_z ((f y - f (update y i z))₊)²`. -/
theorem efronStein_oneSided {n : ℕ} (μ : Fin n → Measure ℝ) [∀ i, IsProbabilityMeasure (μ i)]
    {f : (Fin n → ℝ) → ℝ} (hfm : Measurable f) (hf : MemLp f 2 (Measure.pi μ)) :
    evariance f (Measure.pi μ) ≤
      ∑ i, ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((max (f y - f (Function.update y i z)) 0) ^ 2)
        ∂(μ i) ∂(Measure.pi μ) := by
  classical
  have hsq : ∀ a : ℝ, ENNReal.ofReal (a ^ 2) =
      ENNReal.ofReal ((max a 0) ^ 2) + ENNReal.ofReal ((max (-a) 0) ^ 2) := by
    intro a
    rcases le_total 0 a with h | h
    · rw [max_eq_left h, max_eq_right (by linarith : -a ≤ 0)]; simp
    · rw [max_eq_right h, max_eq_left (by linarith : 0 ≤ -a)]; simp
  have hpos : ∀ i, Measurable (fun q : (Fin n → ℝ) × ℝ =>
      ENNReal.ofReal ((max (f q.1 - f (Function.update q.1 i q.2)) 0) ^ 2)) := fun i =>
    ((((hfm.comp measurable_fst).sub (hfm.comp measurable_update')).max
      measurable_const).pow_const 2).ennreal_ofReal
  have hneg : ∀ i, Measurable (fun q : (Fin n → ℝ) × ℝ =>
      ENNReal.ofReal ((max (-(f q.1 - f (Function.update q.1 i q.2))) 0) ^ 2)) := fun i =>
    ((((hfm.comp measurable_fst).sub (hfm.comp measurable_update')).neg.max
      measurable_const).pow_const 2).ennreal_ofReal
  have hterm : ∀ i,
      ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2) ∂(μ i)
        ∂(Measure.pi μ) =
      2 * ∫⁻ y, ∫⁻ z, ENNReal.ofReal ((max (f y - f (Function.update y i z)) 0) ^ 2) ∂(μ i)
        ∂(Measure.pi μ) := by
    intro i
    have hsplit : ∀ y, ∫⁻ z, ENNReal.ofReal ((f y - f (Function.update y i z)) ^ 2) ∂(μ i) =
        ∫⁻ z, ENNReal.ofReal ((max (f y - f (Function.update y i z)) 0) ^ 2) ∂(μ i) +
        ∫⁻ z, ENNReal.ofReal ((max (-(f y - f (Function.update y i z))) 0) ^ 2) ∂(μ i) := by
      intro y
      have hmz : Measurable fun z =>
          ENNReal.ofReal ((max (f y - f (Function.update y i z)) 0) ^ 2) :=
        (hpos i).comp (measurable_const.prodMk measurable_id)
      rw [lintegral_congr fun z => hsq (f y - f (Function.update y i z))]
      exact lintegral_add_left hmz _
    have hmy : Measurable fun y =>
        ∫⁻ z, ENNReal.ofReal ((max (f y - f (Function.update y i z)) 0) ^ 2) ∂(μ i) :=
      (hpos i).lintegral_prod_right'
    rw [lintegral_congr fun y => hsplit y, lintegral_add_left hmy, two_mul]
    congr 1
    have := lintegral_update_swap μ i
      (G := fun y w => ENNReal.ofReal ((max (f w - f y) 0) ^ 2))
      ((((hfm.comp measurable_snd).sub (hfm.comp measurable_fst)).max
        measurable_const).pow_const 2).ennreal_ofReal
    beta_reduce at this
    rw [← this]
    refine lintegral_congr fun y => lintegral_congr fun z => ?_
    congr 3; ring
  have h2 := efronStein_two μ hfm (hf.integrable one_le_two)
  simp_rw [hterm, ← Finset.mul_sum] at h2
  calc evariance f (Measure.pi μ) = 2⁻¹ * (2 * evariance f (Measure.pi μ)) :=
        (ENNReal.inv_mul_cancel_left two_ne_zero ENNReal.ofNat_ne_top).symm
    _ ≤ 2⁻¹ * (2 * ∑ i, ∫⁻ y, ∫⁻ z,
          ENNReal.ofReal ((max (f y - f (Function.update y i z)) 0) ^ 2)
          ∂(μ i) ∂(Measure.pi μ)) := by gcongr
    _ = _ := ENNReal.inv_mul_cancel_left two_ne_zero ENNReal.ofNat_ne_top

end BQTF.Prob
