import BQTF.RandLam.Basic
import BQTF.RandLam.Interfaces
import BQTF.RandLam.PriorWindow

/-!
# Random penalty: the denominator over the window

Owner: Opus CT. Proves `DenominatorInterface` (Lemmas `pf:lem:jc` and `pf:lem:den`, at the
scale `x = n ε_n²`).

The set `S` of the fixed-penalty proof (`BQTF/Denominator.lean`) is built from the centre `u₀`
of `prior_mass_window`, which does not depend on `λ`, so `S` does not depend on `λ` either. Let
`ρ = ∫_{W_n} G(dλ) ν_λ` (a measure on `θ`) and `v̄ = ρ(S)⁻¹ ρ|_S`; `v̄` does not depend on the
data. Jensen's inequality for `v̄` gives
`∫ G(dλ) N_λ(ℝⁿ) ≥ ∫_{W_n} G(dλ) ∫_S e^{−L̂} dν_λ = ρ(S) ∫ e^{−L̂} dv̄ ≥ ρ(S) e^{−∫ L̂ dv̄}`,
and `ρ(S) ≥ G(W_n) V_r (√x/2)^r e^{−C_pr x}`. The mean and variance of `y ↦ ∫ L̂ dv̄` are bounded
as in the fixed-penalty proof, and Chebyshev's inequality bounds the exceptional event.

The private lemmas of `BQTF/Denominator.lean` used here are copied with the prefix `rl_`
(rule L1).
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF

private theorem rl_empNorm_sub {n : ℕ} (v w : Fin n → ℝ) :
    empNorm (v - w) ≤ empNorm v + empNorm w := by
  have h (x : Fin n → ℝ) : empNorm x = ‖toE n x‖ / Real.sqrt n := by
    rw [norm_toE_eq_l2norm, empNorm, l2norm, Real.sqrt_div (l2sq_nonneg _)]
  rw [h, h, h, map_sub, ← add_div]
  exact div_le_div_of_nonneg_right (norm_sub_le _ _) (Real.sqrt_nonneg _)

private theorem rl_evidence_set_data {k n : ℕ} (hn : k + 1 < n)
    (θs : Fin n → ℝ) (u₀ : Fin (n - (k + 1)) → ℝ)
    (hu : empNorm (Pperp (k + 1) n (Smul (k + 1) n (ustar (k + 1) n θs - u₀))) ≤
      Real.sqrt (epsSq (k + 1) n) / 2) :
    let r := k + 1
    let ε := Real.sqrt (epsSq r n)
    let R := Real.sqrt n * ε / 2
    let U := {u | u - u₀ ∈ Bsb r n (ε / 2)}
    let S := {θ | l2norm (NT r n (θ - θs)) ≤ R} ∩ (diffOp r n) ⁻¹' U
    MeasurableSet S ∧ (∀ θ ∈ S, l2sq (θ - θs) ≤ 5 / 4 * (n * epsSq r n)) ∧
      ∀ lam, 0 < lam → nu r n lam S = Vr r * ENNReal.ofReal (R ^ r) * Qlam (n - r) lam U := by
  let r := k + 1
  let ε := Real.sqrt (epsSq r n)
  let R := Real.sqrt n * ε / 2
  let U := {u | u - u₀ ∈ Bsb r n (ε / 2)}
  let B := {θ | l2norm (NT r n (θ - θs)) ≤ R}
  let S := B ∩ (diffOp r n) ⁻¹' U
  change MeasurableSet S ∧ (∀ θ ∈ S, l2sq (θ - θs) ≤ 5 / 4 * (n * epsSq r n)) ∧
    ∀ lam, 0 < lam → nu r n lam S = Vr r * ENNReal.ofReal (R ^ r) * Qlam (n - r) lam U
  have hn₀ : 0 < n := by omega
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn₀
  have heps : 0 < epsSq r n := Real.rpow_pos_of_pos hn' _
  have hB : MeasurableSet B := measurableSet_le
    ((continuous_l2norm.comp (continuous_NT r n)).comp
      (continuous_id.sub continuous_const)).measurable measurable_const
  have hAsb : Continuous (Asb r n) :=
    ((Pperp r n).comp (SmulLinear r n)).continuous_of_finiteDimensional.const_smul
      ((n : ℝ) ^ (-(1 / 2 : ℝ)))
  have hU : MeasurableSet U :=
    (measurableSet_le (continuous_l2norm.comp hAsb).measurable measurable_const).preimage
      (measurable_id.sub_const _)
  have hS : MeasurableSet S := hB.inter (hU.preimage (continuous_diffOp r n).measurable)
  refine ⟨hS, ?_, fun lam hlam => ?_⟩
  · intro θ hθ
    obtain ⟨⟨z, u⟩, rfl⟩ := (coordMap_bijective r n (by omega) hn).1.2 θ
    have hdu := (coordMap_bijective r n (by omega) hn).2 (z, u)
    have htail : empNorm (Pperp r n (Smul r n (u - u₀))) ≤ ε / 2 := by
      have hh : l2norm (Asb r n (u - u₀)) ≤ ε / 2 := by
        have := hθ.2
        rwa [Set.mem_preimage, hdu] at this
      rwa [Asb, l2norm_smul_real, Real.rpow_neg hn'.le, ← Real.sqrt_eq_rpow,
        abs_of_nonneg (by positivity), l2norm, ← div_eq_inv_mul,
        ← Real.sqrt_div (l2sq_nonneg _)] at hh
    have htv : empNorm (Pperp r n (Smul r n (u - ustar r n θs))) ≤ ε := by
      rw [show u - ustar r n θs = (u - u₀) - (ustar r n θs - u₀) by abel, Smul_sub, map_sub]
      exact (rl_empNorm_sub _ _).trans (by linarith)
    have htvSq : l2sq (Pperp r n (Smul r n (u - ustar r n θs))) ≤ n * epsSq r n := by
      simpa [ε, Real.sq_sqrt heps.le] using l2sq_le_of_empNorm_le hn₀ htv
    have hzSq : l2sq (z - cbar r n θs u) ≤ n * epsSq r n / 4 := by
      have h1 := pow_le_pow_left₀ (Real.sqrt_nonneg _)
        (by rw [sub_cbar_eq r n (by omega) hn]; exact hθ.1 : l2norm (z - cbar r n θs u) ≤ R) 2
      rw [Real.sq_sqrt (l2sq_nonneg _)] at h1
      refine h1.trans_eq ?_
      dsimp [R, ε]
      rw [div_pow, mul_pow, Real.sq_sqrt hn'.le, Real.sq_sqrt heps.le]
      ring
    rw [pythagoras r n (by omega) hn]
    linarith
  · rw [← lintegral_indicator_one hS]
    have hvol := vol_formula r n (by omega) hn lam hlam θs (U.indicator 1)
      (measurable_one.indicator hU) (fun _ => R) measurable_const
      (fun _ => by dsimp [R]; positivity)
    rw [lintegral_const_mul _ (measurable_one.indicator hU), lintegral_indicator_one hU,
      ← mul_assoc] at hvol
    rw [← hvol]
    refine lintegral_congr fun θ => ?_
    by_cases hθ : θ ∈ B <;> by_cases hθ' : diffOp r n θ ∈ U <;> simp_all [S, B]

private theorem rl_evidence_ell_abs (τ : ℝ) (hτ : 0 < τ ∧ τ < 1) (t z : ℝ) :
    |BQTF.ell τ t z| ≤ |t| := by
  simpa [(ell_props τ z hτ).2.1] using (ell_props τ z hτ).2.2.1 t 0

private theorem rl_abs_sub_le_sqrt {n : ℕ} {B : ℝ} {θ θs : Fin n → ℝ}
    (h : l2sq (θ - θs) ≤ B) (i : Fin n) : |θ i - θs i| ≤ Real.sqrt B := by
  rw [← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt <|
    (Finset.single_le_sum (fun j _ => sq_nonneg ((θ - θs) j)) (Finset.mem_univ i)).trans h

private theorem rl_measurable_lossHat_pair {n : ℕ} (τ : ℝ) (θs : Fin n → ℝ) :
    Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) => lossHat τ (p.1 - θs) (p.2 - θs)) := by
  change Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) =>
    ∑ i, BQTF.ell τ (p.2 i - θs i) (p.1 i - θs i))
  exact Finset.measurable_sum _ fun i _ => (measurable_ell_pair τ).comp
    (show Measurable fun p : (Fin n → ℝ) × (Fin n → ℝ) => (p.2 i - θs i, p.1 i - θs i) by
      fun_prop)

private theorem rl_evidence_average_bounds {k n : ℕ} {τ L fl fu Vb B : ℝ}
    (hL : 0 < L) (hfl : 0 < fl) {μ : Fin n → Measure ℝ} {θs : Fin n → ℝ}
    (hτ : 0 < τ ∧ τ < 1) (hdata : DataHyp k n τ μ θs L fl fu Vb)
    (v : Measure (Fin n → ℝ)) [IsProbabilityMeasure v]
    (hball : ∀ᵐ θ ∂v, l2sq (θ - θs) ≤ B) :
    let X := fun y => ∫ θ, lossHat τ (y - θs) (θ - θs) ∂v
    MemLp X 2 (Measure.pi μ) ∧ (∫ y, X y ∂Measure.pi μ) ≤ C1 L fu * B ∧
      variance X (Measure.pi μ) ≤ B := by
  let X := fun y => ∫ θ, lossHat τ (y - θs) (θ - θs) ∂v
  let P := Measure.pi μ
  let g (i : Fin n) (z : ℝ) (θ : Fin n → ℝ) := BQTF.ell τ (θ i - θs i) (z - θs i)
  let f (i : Fin n) (z : ℝ) := ∫ θ, g i z θ ∂v
  let d (i : Fin n) := ∫ θ, |θ i - θs i| ∂v
  let C := Real.sqrt B
  change MemLp X 2 P ∧ (∫ y, X y ∂P) ≤ C1 L fu * B ∧ variance X P ≤ B
  have hμ (i : Fin n) : IsProbabilityMeasure (μ i) := hdata.prob i
  have hgc (i : Fin n) : Measurable (fun p : ℝ × (Fin n → ℝ) => g i p.1 p.2) :=
    (measurable_ell_pair τ).comp
      (show Measurable fun p : ℝ × (Fin n → ℝ) => (p.2 i - θs i, p.1 - θs i) by fun_prop)
  have hfm (i : Fin n) : Measurable (f i) :=
    (hgc i).stronglyMeasurable.integral_prod_right'.measurable
  have hcoord (i : Fin n) : ∀ᵐ θ ∂v, |θ i - θs i| ≤ C :=
    hball.mono fun _ hθ => rl_abs_sub_le_sqrt hθ i
  have hdi (i : Fin n) : Integrable (fun θ => |θ i - θs i|) v :=
    (integrable_const C).mono' ((measurable_pi_apply i).sub_const _).abs.aestronglyMeasurable
      (by simpa only [Real.norm_eq_abs, abs_abs] using hcoord i)
  have hgi (i : Fin n) (z : ℝ) : Integrable (g i z) v :=
    (hdi i).mono' ((hgc i).comp measurable_prodMk_left).aestronglyMeasurable
      (.of_forall fun θ => by
        simpa only [Real.norm_eq_abs, abs_abs] using rl_evidence_ell_abs τ hτ _ _)
  have hprod (i : Fin n) : Integrable (Function.uncurry (g i)) ((μ i).prod v) := by
    refine (integrable_const C).mono' (hgc i).aestronglyMeasurable ?_
    filter_upwards [(measurePreserving_snd (μ := μ i) (ν := v)).quasiMeasurePreserving.ae
      (hcoord i)] with p hp
    exact (by simpa only [Real.norm_eq_abs] using rl_evidence_ell_abs τ hτ _ _ :
      ‖g i p.1 p.2‖ ≤ _).trans hp
  have hfa (i : Fin n) (z : ℝ) : |f i z| ≤ d i := by
    simpa only [f, d, Real.norm_eq_abs] using norm_integral_le_of_norm_le (f := g i z) (hdi i)
      (.of_forall fun θ => by simpa only [Real.norm_eq_abs] using rl_evidence_ell_abs τ hτ _ _)
  have hf₂ (i : Fin n) : MemLp (f i) 2 (μ i) :=
    memLp_of_bounded (.of_forall fun z => abs_le.mp (hfa i z)) (hfm i).aestronglyMeasurable 2
  have hX : X = ∑ i, fun y : Fin n → ℝ => f i (y i) := by
    funext y
    change (∫ θ, ∑ i, g i (y i) θ ∂v) = _
    rw [integral_finsetSum _ fun i _ => hgi i (y i), Finset.sum_apply]
  have hsqI (i : Fin n) : Integrable (fun θ : Fin n → ℝ => (θ i - θs i) ^ 2) v := by
    refine (integrable_const B).mono'
      (((measurable_pi_apply i).sub_const _).pow_const _).aestronglyMeasurable ?_
    filter_upwards [hball] with θ hθ
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    exact (Finset.single_le_sum (fun j _ => sq_nonneg ((θ - θs) j)) (Finset.mem_univ i)).trans hθ
  have hsI : Integrable (fun θ : Fin n → ℝ => l2sq (θ - θs)) v :=
    integrable_finsetSum _ fun i _ => hsqI i
  have hInt : (∫ θ, l2sq (θ - θs) ∂v) ≤ B := by
    simpa [measureReal_def] using integral_mono_ae hsI (integrable_const B) hball
  refine ⟨hX ▸ memLp_finsetSum' _ fun i _ =>
      (hf₂ i).comp_measurePreserving (measurePreserving_eval _ i), ?_, ?_⟩
  · have hi (i : Fin n) : (∫ y : Fin n → ℝ, f i (y i) ∂P) =
        ∫ θ, mFun τ (μ i) (θs i) (θ i - θs i) ∂v := by
      have hpre := measurePreserving_eval μ i
      exact (integral_map hpre.measurable.aemeasurable (hfm i).aestronglyMeasurable).symm.trans <|
        by rw [hpre.map_eq]; exact integral_integral_swap (hprod i)
    have hmi (i : Fin n) : Integrable (fun θ => mFun τ (μ i) (θs i) (θ i - θs i)) v :=
      (hprod i).integral_prod_right
    have hC : 0 ≤ C1 L fu := (by positivity : 0 ≤ 1 / L).trans (le_max_right _ _)
    rw [hX]
    simp_rw [Finset.sum_apply]
    rw [integral_finsetSum _ fun i _ =>
        show Integrable (fun y : Fin n → ℝ => f i (y i)) P from
          ((hf₂ i).comp_measurePreserving (measurePreserving_eval _ i)).integrable (by norm_num)]
    simp_rw [hi]
    rw [← integral_finsetSum _ fun i _ => hmi i]
    refine (integral_mono (integrable_finsetSum _ fun i _ => hmi i)
      (hsI.const_mul (C1 L fu)) fun θ => ?_).trans ?_
    · change (∑ i, mFun τ (μ i) (θs i) (θ i - θs i)) ≤ C1 L fu * ∑ i, (θ i - θs i) ^ 2
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ =>
        (mFun_props (dataCoordHyp hdata hτ hL hfl i) (θ i - θs i)).2.2.2.2
    · rw [integral_const_mul]
      gcongr
  · rw [hX, variance_sum_pi hf₂]
    refine (Finset.sum_le_sum fun i _ => ?_).trans <| by
      rw [← integral_finsetSum _ fun i _ => hsqI i]
      exact hInt
    have hv := (variance_le_sq_of_bounded (μ := μ i) (.of_forall fun z => abs_le.mp (hfa i z))
      (hfm i).aemeasurable).trans_eq (by ring : ((d i - -d i) / 2) ^ 2 = d i ^ 2)
    refine hv.trans ?_
    simpa only [Function.comp_def, sq_abs] using (even_two.convexOn_pow (𝕜 := ℝ)).map_integral_le
      (by fun_prop) isClosed_univ (.of_forall fun _ => Set.mem_univ _) (hdi i)
      (by simpa only [Function.comp_def, sq_abs] using hsqI i)

/-- Jensen's inequality for the normalized restriction `v = ρ(S)⁻¹ ρ|_S` of an arbitrary measure
`ρ` on `θ` (the fixed-penalty `evidence_jensen` has `ρ = ν_λ`). -/
private theorem rl_jensen {n : ℕ} {τ B : ℝ} {S : Set (Fin n → ℝ)}
    (hτ : 0 < τ ∧ τ < 1) (hS : MeasurableSet S) (ρ : Measure (Fin n → ℝ))
    (hm : ρ S ≠ 0) (hmt : ρ S ≠ ∞) [IsProbabilityMeasure ((ρ S)⁻¹ • ρ.restrict S)]
    (y θs : Fin n → ℝ) (hFm : Measurable (fun θ => lossHat τ (y - θs) (θ - θs)))
    (hball : ∀ θ ∈ S, l2sq (θ - θs) ≤ B) :
    ρ S * ENNReal.ofReal (Real.exp (-(∫ θ, lossHat τ (y - θs) (θ - θs)
        ∂((ρ S)⁻¹ • ρ.restrict S)))) ≤
      ∫⁻ θ in S, ENNReal.ofReal (Real.exp (-lossHat τ (y - θs) (θ - θs))) ∂ρ := by
  let v := (ρ S)⁻¹ • ρ.restrict S
  let F (θ : Fin n → ℝ) := lossHat τ (y - θs) (θ - θs)
  let C := (n : ℝ) * Real.sqrt B
  have hb (θ : Fin n → ℝ) (hθ : θ ∈ S) : |F θ| ≤ C := by
    change |∑ i, BQTF.ell τ (θ i - θs i) (y i - θs i)| ≤ C
    calc _ ≤ ∑ i, |BQTF.ell τ (θ i - θs i) (y i - θs i)| := Finset.abs_sum_le_sum_abs ..
      _ ≤ ∑ _i : Fin n, Real.sqrt B := Finset.sum_le_sum fun i _ =>
          (rl_evidence_ell_abs τ hτ _ _).trans (rl_abs_sub_le_sqrt (hball θ hθ) i)
      _ = C := by simp [C]
  have hs : ∀ᵐ θ ∂v, θ ∈ S := Measure.ae_smul_measure (ae_restrict_mem hS) _
  have hFi : Integrable F v := (integrable_const C).mono' hFm.aestronglyMeasurable
    (hs.mono fun θ hθ => by simpa only [Real.norm_eq_abs] using hb θ hθ)
  have hEi : Integrable (fun θ => Real.exp (-F θ)) v :=
    (integrable_const (Real.exp C)).mono' (Real.measurable_exp.comp hFm.neg).aestronglyMeasurable
      (hs.mono fun θ hθ => by
        rw [Real.norm_eq_abs, abs_of_nonneg (Real.exp_nonneg _)]
        exact Real.exp_le_exp.mpr (by linarith [(abs_le.mp (hb θ hθ)).1]))
  have hj : Real.exp (-(∫ θ, F θ ∂v)) ≤ ∫ θ, Real.exp (-F θ) ∂v := by
    rw [← integral_neg]
    exact convexOn_exp.map_integral_le Real.continuous_exp.continuousOn isClosed_univ
      (.of_forall fun _ => Set.mem_univ _) hFi.neg hEi
  refine (mul_le_mul_right (ENNReal.ofReal_le_ofReal hj) _).trans_eq ?_
  rw [ofReal_integral_eq_lintegral_ofReal hEi (.of_forall fun _ => Real.exp_nonneg _)]
  dsimp only [v]
  rw [lintegral_smul_measure, smul_eq_mul, ← mul_assoc, ENNReal.mul_inv_cancel hm hmt, one_mul]

/-- The prior `ν_λ` of `θ` given `λ` (zero for `λ ≤ 0`) as a measurable function of `λ`
(a kernel). For `λ > 0`, `ν_λ(A) = J ∫_A (λ/2)^m e^{−λ‖Dθ‖₁} dθ`. -/
private theorem rl_measurable_nu (r n : ℕ) (hr : 1 ≤ r) (hn : r < n) :
    Measurable (nu r n) := by
  obtain ⟨J, -, -, hnu⟩ := nu_eq_smul_withDensity r n hr hn
  refine Measure.measurable_of_measurable_coe _ fun A hA => ?_
  have heq : (fun lam => nu r n lam A) = (Set.Ioi 0).indicator
      (fun lam => J * ∫⁻ θ in A, priorDens r n lam θ) := by
    funext lam
    by_cases hlam : 0 < lam
    · simp [hlam, hnu lam hlam, Measure.smul_apply, withDensity_apply _ hA]
    · simp [hlam, nu_of_nonpos r n hn (not_lt.mp hlam)]
  rw [heq]
  exact ((measurable_priorDens_pair r n).lintegral_prod_right'.const_mul J).indicator
    measurableSet_Ioi

/-- **Denominator over the window** (Lemmas `pf:lem:jc` and `pf:lem:den`): `DenominatorInterface`,
with `C_Ω = 5/4` and `C_D = (5/4) C_1 + 1 + C_pr`, where `C_pr` is the constant of
`prior_mass_window`. -/
theorem denominator_interface : DenominatorInterface := by
  intro k hk κ κ' L fl fu Vb hκ hκκ' hL hfl
  obtain ⟨Cpr, N, hCpr, hN, hprior⟩ := prior_mass_window k hk κ κ' Vb hκ hκκ'
  let C0 := 5 / 4 * C1 L fu + 1
  let CD := C0 + Cpr
  have hC1 : 0 < C1 L fu := (by positivity : 0 < 1 / L).trans_le (le_max_right _ _)
  refine ⟨CD, 5 / 4, N, by dsimp [CD, C0]; positivity, by norm_num, hN, ?_⟩
  intro n hn τ hτ₀ hτ₁ μ θs hdata G hG
  let r := k + 1
  let ε := Real.sqrt (epsSq r n)
  let R := Real.sqrt n * ε / 2
  let x := (n : ℝ) * epsSq r n
  let P := Measure.pi μ
  let W := window κ κ' k n
  have hτ : 0 < τ ∧ τ < 1 := ⟨hτ₀, hτ₁⟩
  have hn' : k + 1 < n := hN.trans_le hn
  have hn0 : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  have hεsq : 0 < epsSq r n := Real.rpow_pos_of_pos hn0 _
  have hR : 0 < R := by dsimp [R, ε]; positivity
  have hx : 0 < x := mul_pos hn0 hεsq
  have hμ (i : Fin n) : IsProbabilityMeasure (μ i) := hdata.prob i
  have hW : MeasurableSet W := measurableSet_Icc
  have hWpos : ∀ lam ∈ W, 0 < lam := fun _ hl =>
    lt_of_lt_of_le (mul_pos hκ (Real.rpow_pos_of_pos hn0 _)) hl.1
  -- If `G(W_n) = 0` there is nothing to prove.
  by_cases hGW : G W = 0
  · exact ⟨Set.univ, .univ, by simp, fun _ _ => by change G W * _ ≤ _; simp [hGW]⟩
  obtain ⟨u₀, hu₀, hprob⟩ := hprior n hn θs (by rw [TVr_eq_TV]; exact hdata.signal)
  let U := {u | u - u₀ ∈ Bsb r n (ε / 2)}
  let S := {θ | l2norm (NT r n (θ - θs)) ≤ R} ∩ (diffOp r n) ⁻¹' U
  obtain ⟨hS, hball, hmass⟩ := rl_evidence_set_data hn' θs u₀ hu₀
  let M := Vr r * ENNReal.ofReal (R ^ r)
  -- The kernel `λ ↦ ν_λ` and the mixed prior `ρ = ∫_{W} G(dλ) ν_λ`.
  have hK : Measurable (nu r n) := rl_measurable_nu r n (by omega) hn'
  let ρ := (G.restrict W).bind (nu r n)
  have hρS : ρ S = ∫⁻ lam in W, nu r n lam S ∂G := Measure.bind_apply hS hK.aemeasurable
  have hρlow : G W * (M * ENNReal.ofReal (Real.exp (-(Cpr * x)))) ≤ ρ S := by
    rw [hρS, mul_comm, ← setLIntegral_const]
    refine setLIntegral_mono ((Measure.measurable_coe hS).comp hK) fun lam hl => ?_
    rw [hmass lam (hWpos lam hl)]
    gcongr
    exact hprob lam hl.1 hl.2
  have hρup : ρ S ≤ M := by
    rw [hρS]
    refine (setLIntegral_mono' (g := fun _ => M) hW fun lam hl => ?_).trans ?_
    · have := Qlam_isProbabilityMeasure (n - r) lam (hWpos lam hl)
      rw [hmass lam (hWpos lam hl)]
      exact (mul_le_mul_right prob_le_one M).trans_eq (mul_one M)
    · rw [setLIntegral_const]
      exact (mul_le_mul_right prob_le_one M).trans_eq (mul_one M)
  have hρS0 : ρ S ≠ 0 := by
    have hVol : 0 < Vr r := Metric.measure_ball_pos _ _ one_pos
    have hp : G W * (M * ENNReal.ofReal (Real.exp (-(Cpr * x)))) ≠ 0 :=
      mul_ne_zero hGW (mul_ne_zero
        (mul_ne_zero hVol.ne' (ENNReal.ofReal_pos.mpr (by positivity)).ne')
        (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).ne')
    exact ((pos_iff_ne_zero.mpr hp).trans_le hρlow).ne'
  have hρStop : ρ S ≠ ∞ :=
    ne_top_of_le_ne_top (ENNReal.mul_ne_top measure_ball_ne_top ENNReal.ofReal_ne_top) hρup
  -- The data-free probability measure `v̄ = ρ(S)⁻¹ ρ|_S`.
  let v := (ρ S)⁻¹ • ρ.restrict S
  have : IsProbabilityMeasure v := ⟨by
    change ((ρ S)⁻¹ • ρ.restrict S) Set.univ = 1
    rw [Measure.smul_apply, Measure.restrict_apply_univ, smul_eq_mul,
      ENNReal.inv_mul_cancel hρS0 hρStop]⟩
  let X := fun y => ∫ θ, lossHat τ (y - θs) (θ - θs) ∂v
  have hball_ae : ∀ᵐ θ ∂v, l2sq (θ - θs) ≤ (5 / 4) * x :=
    Measure.ae_smul_measure ((ae_restrict_mem hS).mono hball) _
  obtain ⟨hX, hmean, hvar⟩ := rl_evidence_average_bounds hL hfl hτ hdata v hball_ae
  have hmean' : (∫ y, X y ∂P) ≤ (C0 - 1) * x := hmean.trans_eq (by dsimp [C0]; ring)
  have hf := rl_measurable_lossHat_pair τ θs
  have hXm : Measurable X := hf.stronglyMeasurable.integral_prod_right'.measurable
  refine ⟨{y | X y ≤ C0 * x}, measurableSet_le hXm measurable_const, ?_, ?_⟩
  · -- Chebyshev's inequality.
    calc P {y | X y ≤ C0 * x}ᶜ
        ≤ P {y | x ≤ |X y - ∫ z, X z ∂P|} := measure_mono fun y hy =>
          (by linarith [show C0 * x < X y from lt_of_not_ge hy, hmean'] :
            x ≤ X y - ∫ z, X z ∂P).trans (le_abs_self _)
      _ ≤ ENNReal.ofReal (variance X P / x ^ 2) := meas_ge_le_variance_div_sq hX hx
      _ ≤ ENNReal.ofReal (5 / 4 / x) := ENNReal.ofReal_le_ofReal <|
          (div_le_div_of_nonneg_right hvar (sq_nonneg x)).trans_eq (by field_simp)
  · -- Joint Jensen over `(λ, θ)`.
    intro y hy
    let e : (Fin n → ℝ) → ℝ≥0∞ := fun θ =>
      ENNReal.ofReal (Real.exp (-lossHat τ (y - θs) (θ - θs)))
    have hFm : Measurable (fun θ => lossHat τ (y - θs) (θ - θs)) := by
      simpa [Function.comp_def] using hf.comp (measurable_prodMk_left (x := y))
    have he : Measurable e := (Real.measurable_exp.comp hFm.neg).ennreal_ofReal
    calc G (window κ κ' k n) * denomBound k n CD
        = G W * (M * ENNReal.ofReal (Real.exp (-(Cpr * x)))) *
            ENNReal.ofReal (Real.exp (-(C0 * x))) := by
          rw [denomBound,
            show -(CD * n * epsSq r n) = -(Cpr * x) + -(C0 * x) by dsimp [CD, x]; ring,
            Real.exp_add, ENNReal.ofReal_mul (Real.exp_nonneg _)]
          ring
      _ ≤ ρ S * ENNReal.ofReal (Real.exp (-(X y))) := by gcongr; exact hy
      _ ≤ ∫⁻ θ in S, e θ ∂ρ := rl_jensen hτ hS ρ hρS0 hρStop y θs hFm hball
      _ ≤ ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G := by
          rw [← lintegral_indicator hS,
            Measure.lintegral_bind hK.aemeasurable (he.indicator hS).aemeasurable]
          refine (setLIntegral_mono' hW fun lam _ => ?_).trans (setLIntegral_le_lintegral _ _)
          rw [lintegral_indicator hS, Nmass, Measure.restrict_univ]
          exact setLIntegral_le_lintegral S e

end BQTF.RandLam
