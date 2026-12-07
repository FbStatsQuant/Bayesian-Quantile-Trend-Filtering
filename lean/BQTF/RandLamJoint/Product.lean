import BQTF.RandLamJoint.Interfaces
import BQTF.RandLam.Mixture
import BQTF.Joint.Product

/-!
# Joint levels, random penalties: the joint posterior as a conditioned product

Owner: Opus CP-1.

Appendix A.12: Lemma `pf:lem:tp`, Proposition `pf:prop:proper`(b), Lemma `pf:lem:cond`.

The key identity: `jointMixWeight = ∏_j mixWeight_j(θ_j)` and each `randPosterior_j` has density
`Z_j⁻¹ mixWeight_j` with `Z_j ∈ (0, ∞)` (`RandLam.posterior_proper`), so
`Π^⊗ = (∏_j Z_j)⁻¹ • volume.withDensity jointMixWeight` (`rj_prodPosterior_eq_withDensity`) and
`Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y) / Π^⊗(𝒞 ∣ y)`, the factor `(∏_j Z_j)⁻¹` cancelling.

Main result: `product_interface : ProductInterface`. The fixed-penalty templates are
`BQTF/Joint/Product.lean` and `BQTF/Joint/Conditioning.lean`; their private helpers
`lintegral_fin_prod_vec` and `prod_inv_eq_inv_prod` are copied here with the prefix `rj_`.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-! ## Copied helpers (from `BQTF/Joint/Product.lean`, private there) -/

/-- Product-space Tonelli identity for `ℝ≥0∞`-valued measurable functions on `Fin J → Fin n → ℝ`. -/
private lemma rj_lintegral_fin_prod_vec {J n : ℕ} (f : Fin J → (Fin n → ℝ) → ℝ≥0∞)
    (hf : ∀ j, Measurable (f j)) :
    ∫⁻ Θ : Fin J → Fin n → ℝ, (∏ j : Fin J, f j (Θ j)) ∂volume =
      ∏ j : Fin J, ∫⁻ θ : Fin n → ℝ, f j θ ∂volume := by
  induction J with
  | zero =>
    change ∫⁻ Θ : Fin 0 → Fin n → ℝ, (1 : ℝ≥0∞) ∂(Measure.pi fun _ => volume) = 1
    simp [Measure.pi_empty_univ]
  | succ J ih =>
    have hmp := (measurePreserving_piFinSuccAbove
      (fun _ : Fin (J + 1) => (volume : Measure (Fin n → ℝ))) 0).symm
    change ∫⁻ Θ : Fin (J + 1) → Fin n → ℝ, (∏ j : Fin (J + 1), f j (Θ j))
        ∂(Measure.pi fun _ => volume) = _
    rw [← hmp.lintegral_comp_emb (MeasurableEquiv.measurableEmbedding _)
      (fun Θ : Fin (J + 1) → Fin n → ℝ => ∏ j : Fin (J + 1), f j (Θ j))]
    have hfun : (fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) =>
        ∏ j : Fin (J + 1),
          f j ((MeasurableEquiv.piFinSuccAbove (fun _ => Fin n → ℝ) 0).symm p j)) =
        fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) => f 0 p.1 * ∏ j : Fin J, f j.succ (p.2 j) := by
      ext p
      rw [Fin.prod_univ_succ]
      simp [MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
    rw [hfun]
    have hmeas_tail : Measurable (fun y : Fin J → Fin n → ℝ => ∏ j : Fin J, f j.succ (y j)) :=
      Finset.measurable_prod _ fun j _ => (hf j.succ).comp (measurable_pi_apply j)
    rw [lintegral_prod_mul (hf 0).aemeasurable hmeas_tail.aemeasurable]
    change (∫⁻ x : Fin n → ℝ, f 0 x ∂volume) *
        (∫⁻ y : Fin J → Fin n → ℝ, (∏ j : Fin J, f j.succ (y j)) ∂volume) = _
    rw [ih (fun j => f j.succ) (fun j => hf j.succ), Fin.prod_univ_succ]

/-- Product of inverses equals inverse of the product when each factor is in `(0, ∞)`. -/
private lemma rj_prod_inv_eq_inv_prod {J : ℕ} (z : Fin J → ℝ≥0∞)
    (hz0 : ∀ j, z j ≠ 0) (hztop : ∀ j, z j ≠ ∞) :
    (∏ j : Fin J, (z j)⁻¹) = (∏ j : Fin J, z j)⁻¹ := by
  induction J with
  | zero => simp
  | succ J ih =>
    rw [Fin.prod_univ_succ, Fin.prod_univ_succ,
      ih (fun j => z j.succ) (fun j => hz0 j.succ) (fun j => hztop j.succ)]
    rw [ENNReal.mul_inv (Or.inl (hz0 0)) (Or.inl (hztop 0))]

/-! ## The level normalizers and the density of `Π^⊗` -/

/-- Each level normalizer `Z_j = ∫ mixWeight_j` is in `(0, ∞)` (`RandLam.posterior_proper`). -/
lemma rj_normalizer_pos_lt_top (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ) (j : Fin J) :
    0 < ∫⁻ θ, mixWeight (τ j) (σ j) G k n y θ ∧ ∫⁻ θ, mixWeight (τ j) (σ j) G k n y θ < ∞ := by
  obtain ⟨h1, h2, -⟩ :=
    posterior_proper k n hn (τ j) (σ j) (hτ j).1 (hτ j).2 (hσ j) G inferInstance hG y
  exact ⟨h1, h2⟩

/-- Each `Π_j(· ∣ y)` is a probability measure. -/
lemma rj_randPosterior_isProbability (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ) (j : Fin J) :
    IsProbabilityMeasure (randPosterior (τ j) (σ j) G k n y) :=
  (posterior_proper k n hn (τ j) (σ j) (hτ j).1 (hτ j).2 (hσ j) G inferInstance hG y).2.2

/-- Density representation (Lemma `pf:lem:tp`):
`Π^⊗(· ∣ y) = (∏_j Z_j)⁻¹ • volume.withDensity (jointMixWeight …)`. -/
lemma rj_prodPosterior_eq_withDensity (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ) :
    prodPosterior τ σ G k n y =
      (∏ j : Fin J, ∫⁻ θ, mixWeight (τ j) (σ j) G k n y θ)⁻¹ •
        volume.withDensity (jointMixWeight τ σ G k n y) := by
  have hZ := rj_normalizer_pos_lt_top k n hn τ σ hτ hσ G hG y
  have hprob := rj_randPosterior_isProbability k n hn τ σ hτ hσ G hG y
  unfold prodPosterior
  refine Measure.pi_eq (μ := fun j => randPosterior (τ j) (σ j) G k n y) fun s hs => ?_
  rw [Measure.smul_apply, withDensity_apply _ (MeasurableSet.univ_pi hs), smul_eq_mul]
  have hind : ∫⁻ Θ in Set.univ.pi s, jointMixWeight τ σ G k n y Θ ∂volume =
      ∫⁻ Θ : Fin J → Fin n → ℝ,
        (∏ j : Fin J, (s j).indicator (mixWeight (τ j) (σ j) G k n y) (Θ j)) ∂volume := by
    rw [← lintegral_indicator (MeasurableSet.univ_pi hs)]
    congr 1
    ext Θ
    by_cases hΘ : Θ ∈ Set.univ.pi s
    · rw [Set.indicator_of_mem hΘ]
      unfold jointMixWeight
      refine Finset.prod_congr rfl fun j _ => ?_
      rw [Set.indicator_of_mem (hΘ j (Set.mem_univ j))]
    · rw [Set.indicator_of_notMem hΘ]
      simp only [Set.mem_univ_pi, not_forall] at hΘ
      rcases hΘ with ⟨j₀, hj₀⟩
      symm
      exact Finset.prod_eq_zero (Finset.mem_univ j₀) (Set.indicator_of_notMem hj₀ _)
  rw [hind, rj_lintegral_fin_prod_vec _ fun j =>
    (measurable_mixWeight (τ j) (σ j) G k n y).indicator (hs j)]
  have hfac : ∀ j : Fin J,
      ∫⁻ θ : Fin n → ℝ, (s j).indicator (mixWeight (τ j) (σ j) G k n y) θ ∂volume =
        ∫⁻ θ in s j, mixWeight (τ j) (σ j) G k n y θ ∂volume :=
    fun j => lintegral_indicator (hs j) _
  simp_rw [hfac]
  rw [← rj_prod_inv_eq_inv_prod (fun j => ∫⁻ θ, mixWeight (τ j) (σ j) G k n y θ)
    (fun j => (hZ j).1.ne') (fun j => (hZ j).2.ne), ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [randPosterior_apply _ _ _ _ _ _ (hs j)]

/-- `randJointPosterior` applied to a measurable set. -/
lemma rj_randJointPosterior_apply {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) (k n : ℕ)
    (y : Fin n → ℝ) {B : Set (Fin J → Fin n → ℝ)} (hB : MeasurableSet B) :
    randJointPosterior τ σ G k n y B =
      (∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ)⁻¹ *
        ∫⁻ Θ in B ∩ orderSet J n, jointMixWeight τ σ G k n y Θ := by
  rw [randJointPosterior, Measure.smul_apply, withDensity_apply _ hB,
    Measure.restrict_restrict hB, smul_eq_mul]

/-! ## The five parts of `ProductInterface` -/

private lemma rj_measurable_pair_level {J n : ℕ} (j : Fin J) :
    Measurable (fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) =>
      ((p.1, p.2 j) : (Fin n → ℝ) × (Fin n → ℝ))) :=
  measurable_fst.prodMk ((measurable_pi_apply j).comp measurable_snd)

private lemma rj_measurable_mixWeight_level_comp {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ)
    [SFinite G] (k n : ℕ) (j : Fin J) :
    Measurable ((fun q : (Fin n → ℝ) × (Fin n → ℝ) => mixWeight (τ j) (σ j) G k n q.1 q.2) ∘
      (fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) =>
        ((p.1, p.2 j) : (Fin n → ℝ) × (Fin n → ℝ)))) :=
  (measurable_mixWeight_pair (τ j) (σ j) G k n).comp (rj_measurable_pair_level j)

private lemma rj_measurable_mixWeight_level {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ)
    [SFinite G] (k n : ℕ) (j : Fin J) :
    Measurable (fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) =>
      mixWeight (τ j) (σ j) G k n p.1 (p.2 j)) := by
  have h := rj_measurable_mixWeight_level_comp τ σ G k n j
  exact h

/-- Joint measurability of `(y, Θ) ↦ jointMixWeight τ σ G k n y Θ`. -/
lemma rj_measurable_jointMixWeight_uncurry {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) [SFinite G]
    (k n : ℕ) :
    Measurable (fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) =>
      jointMixWeight τ σ G k n p.1 p.2) := by
  have h : Measurable (fun p : (Fin n → ℝ) × (Fin J → Fin n → ℝ) =>
      ∏ j, mixWeight (τ j) (σ j) G k n p.1 (p.2 j)) :=
    Finset.measurable_prod _ fun j _ => rj_measurable_mixWeight_level τ σ G k n j
  exact h

/-- Measurability of `y ↦ Π_𝒞(B ∣ y)` for measurable `B`. -/
theorem measurable_randJointPosterior_apply {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) [SFinite G]
    (k n : ℕ) {B : Set (Fin J → Fin n → ℝ)} (hB : MeasurableSet B) :
    Measurable (fun y => randJointPosterior τ σ G k n y B) := by
  have hw := rj_measurable_jointMixWeight_uncurry τ σ G k n
  have hden : Measurable (fun y => ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ) :=
    Measurable.lintegral_prod_right (ν := volume.restrict (orderSet J n)) hw
  have hnum : Measurable (fun y => ∫⁻ Θ in B ∩ orderSet J n, jointMixWeight τ σ G k n y Θ) :=
    Measurable.lintegral_prod_right (ν := volume.restrict (B ∩ orderSet J n)) hw
  have heq : (fun y => randJointPosterior τ σ G k n y B) = fun y =>
      (∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ)⁻¹ *
        ∫⁻ Θ in B ∩ orderSet J n, jointMixWeight τ σ G k n y Θ :=
    funext fun y => rj_randJointPosterior_apply τ σ G k n y hB
  rw [heq]
  exact hden.inv.mul hnum

/-- `Π^⊗(· ∣ y)` is a probability measure. -/
theorem prodPosterior_isProbability (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ) :
    IsProbabilityMeasure (prodPosterior τ σ G k n y) := by
  have := rj_randPosterior_isProbability k n hn τ σ hτ hσ G hG y
  unfold prodPosterior
  infer_instance

/-- The `j`-th marginal of `Π^⊗` is `Π_j`. -/
theorem prodPosterior_level (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ) (j : Fin J)
    {A : Set (Fin n → ℝ)} (hA : MeasurableSet A) :
    prodPosterior τ σ G k n y {Θ | Θ j ∈ A} = randPosterior (τ j) (σ j) G k n y A := by
  have := rj_randPosterior_isProbability k n hn τ σ hτ hσ G hG y
  exact (measurePreserving_eval (fun l => randPosterior (τ l) (σ l) G k n y) j).measure_preimage
    hA.nullMeasurableSet

/-- Proposition `pf:prop:proper`(b) / Lemma `pf:lem:cond`: `Π^⊗(𝒞 ∣ y) > 0`. -/
theorem prodPosterior_orderSet_pos (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ) :
    0 < prodPosterior τ σ G k n y (orderSet J n) := by
  have := rj_randPosterior_isProbability k n hn τ σ hτ hσ G hG y
  -- An explicit unit-volume open product box `Bord ⊆ 𝒞`.
  let Bj : Fin J → Set (Fin n → ℝ) :=
    fun j => Set.univ.pi fun _ : Fin n => Set.Ioo (j.val : ℝ) ((j.val : ℝ) + 1)
  let Bord : Set (Fin J → Fin n → ℝ) := Set.univ.pi Bj
  have hsub : Bord ⊆ orderSet J n := by
    intro Θ hΘ i j₁ j₂ hle
    by_cases heq : j₁ = j₂
    · subst heq; exact le_rfl
    · have hlt : j₁.val < j₂.val := lt_of_le_of_ne hle (fun h => heq (Fin.ext h))
      have h1 : Θ j₁ i < (j₁.val : ℝ) + 1 := (hΘ j₁ (Set.mem_univ j₁) i (Set.mem_univ i)).2
      have h2 : (j₂.val : ℝ) < Θ j₂ i := (hΘ j₂ (Set.mem_univ j₂) i (Set.mem_univ i)).1
      have hstep : (j₁.val : ℝ) + 1 ≤ (j₂.val : ℝ) := by exact_mod_cast hlt
      linarith
  have hBj_meas : ∀ j, MeasurableSet (Bj j) :=
    fun _ => MeasurableSet.univ_pi fun _ => measurableSet_Ioo
  have hfac_pos : ∀ j : Fin J, 0 < randPosterior (τ j) (σ j) G k n y (Bj j) := by
    intro j
    have hZ := rj_normalizer_pos_lt_top k n hn τ σ hτ hσ G hG y j
    rw [randPosterior_apply _ _ _ _ _ _ (hBj_meas j)]
    have hinv_pos : 0 < (∫⁻ θ, mixWeight (τ j) (σ j) G k n y θ)⁻¹ :=
      ENNReal.inv_pos.mpr hZ.2.ne
    have hvol : volume (Bj j) = 1 := by
      change (Measure.pi fun _ : Fin n => (volume : Measure ℝ))
        (Set.univ.pi fun _ : Fin n => Set.Ioo (j.val : ℝ) ((j.val : ℝ) + 1)) = 1
      rw [Measure.pi_pi]
      simp [Real.volume_Ioo]
    have hsupp : Function.support (mixWeight (τ j) (σ j) G k n y) = Set.univ := by
      ext θ
      simp only [Function.mem_support, Set.mem_univ, iff_true]
      exact (mixWeight_pos (τ j) (σ j) G hG k n y θ).ne'
    have hlint_pos : 0 < ∫⁻ θ in Bj j, mixWeight (τ j) (σ j) G k n y θ ∂volume := by
      rw [lintegral_pos_iff_support (measurable_mixWeight (τ j) (σ j) G k n y)]
      rw [hsupp, Measure.restrict_apply MeasurableSet.univ, Set.univ_inter, hvol]
      exact zero_lt_one
    exact ENNReal.mul_pos hinv_pos.ne' hlint_pos.ne'
  have hBord_pos : 0 < prodPosterior τ σ G k n y Bord := by
    unfold prodPosterior
    rw [Measure.pi_pi]
    exact pos_iff_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr fun j _ => (hfac_pos j).ne')
  exact lt_of_lt_of_le hBord_pos (measure_mono hsub)

/-- Lemma `pf:lem:tp`: for measurable `B`, `Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y) / Π^⊗(𝒞 ∣ y)`. -/
theorem randJointPosterior_eq_cond (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ)
    {B : Set (Fin J → Fin n → ℝ)} (hB : MeasurableSet B) :
    randJointPosterior τ σ G k n y B =
      prodPosterior τ σ G k n y (B ∩ orderSet J n) / prodPosterior τ σ G k n y (orderSet J n) := by
  have hC := rj_prodPosterior_eq_withDensity k n hn τ σ hτ hσ G hG y
  have hZ := rj_normalizer_pos_lt_top k n hn τ σ hτ hσ G hG y
  let Zprod : ℝ≥0∞ := ∏ j : Fin J, ∫⁻ θ, mixWeight (τ j) (σ j) G k n y θ
  have hZ0 : Zprod ≠ 0 := Finset.prod_ne_zero_iff.mpr fun j _ => (hZ j).1.ne'
  have hZtop : Zprod ≠ ∞ := ENNReal.prod_ne_top fun j _ => (hZ j).2.ne
  have hZinv0 : Zprod⁻¹ ≠ 0 := ENNReal.inv_ne_zero.mpr hZtop
  have hZinvtop : Zprod⁻¹ ≠ ∞ := ENNReal.inv_ne_top.mpr hZ0
  have hCmeas : MeasurableSet (orderSet J n) := measurableSet_orderSet J n
  rw [hC, Measure.smul_apply, Measure.smul_apply,
    withDensity_apply _ (hB.inter hCmeas), withDensity_apply _ hCmeas,
    smul_eq_mul, smul_eq_mul]
  change randJointPosterior τ σ G k n y B =
    (Zprod⁻¹ * ∫⁻ Θ in B ∩ orderSet J n, jointMixWeight τ σ G k n y Θ ∂volume) /
      (Zprod⁻¹ * ∫⁻ Θ in orderSet J n, jointMixWeight τ σ G k n y Θ ∂volume)
  rw [ENNReal.mul_div_mul_left _ _ hZinv0 hZinvtop, rj_randJointPosterior_apply τ σ G k n y hB,
    div_eq_mul_inv, mul_comm]

/-- Lemma `pf:lem:cond`, the inequality: `Π_𝒞(θ_j ∈ A ∣ y) ≤ Π_j(A ∣ y) / Π^⊗(𝒞 ∣ y)`. -/
theorem randJointPosterior_level_le (k n : ℕ) (hn : k + 1 < n) {J : ℕ} (τ σ : Fin J → ℝ)
    (hτ : ∀ j, 0 < τ j ∧ τ j < 1) (hσ : ∀ j, 0 < σ j) (G : Measure ℝ)
    [IsProbabilityMeasure G] (hG : G (Set.Iic 0) = 0) (y : Fin n → ℝ) (j : Fin J)
    {A : Set (Fin n → ℝ)} (hA : MeasurableSet A) :
    randJointPosterior τ σ G k n y {Θ | Θ j ∈ A} ≤
      randPosterior (τ j) (σ j) G k n y A / prodPosterior τ σ G k n y (orderSet J n) := by
  have hmeas : MeasurableSet {Θ : Fin J → Fin n → ℝ | Θ j ∈ A} := measurable_pi_apply j hA
  rw [randJointPosterior_eq_cond k n hn τ σ hτ hσ G hG y hmeas,
    ← prodPosterior_level k n hn τ σ hτ hσ G hG y j hA]
  exact ENNReal.div_le_div_right (measure_mono Set.inter_subset_left) _

/-! ## The interface -/

/-- **`ProductInterface`** (Lemma `pf:lem:tp`, Proposition `pf:prop:proper`(b),
Lemma `pf:lem:cond`). -/
theorem product_interface : ProductInterface := by
  intro k n J hn τ σ hτ hσ G hGp hG
  have := hGp
  refine ⟨fun B hB => measurable_randJointPosterior_apply τ σ G k n hB, fun y => ?_⟩
  refine ⟨prodPosterior_isProbability k n hn τ σ hτ hσ G hG y,
    prodPosterior_orderSet_pos k n hn τ σ hτ hσ G hG y,
    fun B hB => randJointPosterior_eq_cond k n hn τ σ hτ hσ G hG y hB,
    fun j A hA => ⟨prodPosterior_level k n hn τ σ hτ hσ G hG y j hA,
      randJointPosterior_level_le k n hn τ σ hτ hσ G hG y j hA⟩⟩

end BQTF.RandLamJoint
