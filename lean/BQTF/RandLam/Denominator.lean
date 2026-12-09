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

The private lemmas `evidence_set_data`, `evidence_average_bounds` and `evidence_ell_abs` of
`BQTF/Denominator.lean` are used directly through `open private` (that file is not edited, rule
L1). Only what depends on the random penalty is proved here.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF
open private evidence_set_data evidence_ell_abs evidence_average_bounds from BQTF.Denominator

private theorem rl_measurable_lossHat_pair {n : ℕ} (τ : ℝ) (θs : Fin n → ℝ) :
    Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) => lossHat τ (p.1 - θs) (p.2 - θs)) := by
  change Measurable (fun p : (Fin n → ℝ) × (Fin n → ℝ) =>
    ∑ i, BQTF.ell τ (p.2 i - θs i) (p.1 i - θs i))
  exact Finset.measurable_sum _ fun i _ => (measurable_ell_pair τ).comp
    (show Measurable fun p : (Fin n → ℝ) × (Fin n → ℝ) => (p.2 i - θs i, p.1 i - θs i) by
      fun_prop)

/-- Jensen's inequality for the normalized restriction `v = ρ(S)⁻¹ ρ|_S` of an arbitrary measure
`ρ` on `θ` (the fixed-penalty `evidence_jensen` has `ρ = ν_λ`). -/
private theorem rl_jensen {n : ℕ} {τ B : ℝ} {S : Set (Fin n → ℝ)}
    (hτ : 0 < τ ∧ τ < 1) (ρ : Measure (Fin n → ℝ))
    (hm : ρ S ≠ 0) (hmt : ρ S ≠ ∞) [IsProbabilityMeasure ((ρ S)⁻¹ • ρ.restrict S)]
    (y θs : Fin n → ℝ) (hFm : Measurable (fun θ => lossHat τ (y - θs) (θ - θs)))
    (hball : ∀ᵐ θ ∂((ρ S)⁻¹ • ρ.restrict S), l2sq (θ - θs) ≤ B) :
    ρ S * ENNReal.ofReal (Real.exp (-(∫ θ, lossHat τ (y - θs) (θ - θs)
        ∂((ρ S)⁻¹ • ρ.restrict S)))) ≤
      ∫⁻ θ in S, ENNReal.ofReal (Real.exp (-lossHat τ (y - θs) (θ - θs))) ∂ρ := by
  let v := (ρ S)⁻¹ • ρ.restrict S
  let F (θ : Fin n → ℝ) := lossHat τ (y - θs) (θ - θs)
  let C := (n : ℝ) * Real.sqrt B
  have hb : ∀ᵐ θ ∂v, |F θ| ≤ C := hball.mono fun θ hθ => by
    change |∑ i, BQTF.ell τ (θ i - θs i) (y i - θs i)| ≤ C
    calc _ ≤ ∑ i, |BQTF.ell τ (θ i - θs i) (y i - θs i)| := Finset.abs_sum_le_sum_abs ..
      _ ≤ ∑ _i : Fin n, Real.sqrt B := Finset.sum_le_sum fun i _ =>
          (evidence_ell_abs τ hτ _ _).trans <| by
            rw [← Real.sqrt_sq_eq_abs]
            exact Real.sqrt_le_sqrt <| (Finset.single_le_sum (fun j _ => sq_nonneg ((θ - θs) j))
              (Finset.mem_univ i)).trans hθ
      _ = C := by simp [C]
  have hFi : Integrable F v := (integrable_const C).mono' hFm.aestronglyMeasurable
    (by simpa only [Real.norm_eq_abs] using hb)
  have hEi : Integrable (fun θ => Real.exp (-F θ)) v :=
    (integrable_const (Real.exp C)).mono' (Real.measurable_exp.comp hFm.neg).aestronglyMeasurable
      (hb.mono fun θ hθ => by
        rw [Real.norm_eq_abs, abs_of_nonneg (Real.exp_nonneg _)]
        exact Real.exp_le_exp.mpr ((neg_le_abs _).trans hθ))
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
  · refine ⟨Set.univ, .univ, by simp, fun _ _ => ?_⟩
    change G W * _ ≤ _
    simp [hGW]
  obtain ⟨u₀, hu₀, hprob⟩ := hprior n hn θs (by rw [TVr_eq_TV]; exact hdata.signal)
  -- The set `S` of `evidence_set_data` does not depend on `λ`.
  have hset (lam : ℝ) (hlam : 0 < lam) := evidence_set_data hn' hlam θs u₀ hu₀
  let M := Vr r * ENNReal.ofReal (R ^ r)
  obtain ⟨S, hS, hball, hmass⟩ : ∃ S, MeasurableSet S ∧
      (∀ θ ∈ S, l2sq (θ - θs) ≤ 5 / 4 * n * epsSq r n) ∧
      ∀ lam, 0 < lam → nu r n lam S = M * Qlam (n - r) lam {u | u - u₀ ∈ Bsb r n (ε / 2)} :=
    ⟨_, (hset 1 one_pos).1, (hset 1 one_pos).2.1, fun lam hlam => (hset lam hlam).2.2⟩
  -- The kernel `λ ↦ ν_λ` and the mixed prior `ρ = ∫_{W} G(dλ) ν_λ`.
  have hK : Measurable (nu r n) := rl_measurable_nu r n (by omega) hn'
  let ρ := (G.restrict W).bind (nu r n)
  have hρS : ρ S = ∫⁻ lam in W, nu r n lam S ∂G := Measure.bind_apply hS hK.aemeasurable
  have hρlow : G W * (M * ENNReal.ofReal (Real.exp (-(Cpr * x)))) ≤ ρ S := by
    rw [hρS, mul_comm, ← setLIntegral_const]
    refine setLIntegral_mono' hW fun lam hl => ?_
    rw [hmass lam (hWpos lam hl)]
    exact mul_le_mul_right (hprob lam hl.1 hl.2) M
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
    have hM : 0 < M := ENNReal.mul_pos hVol.ne' (ENNReal.ofReal_pos.mpr (pow_pos hR _)).ne'
    have hp := ENNReal.mul_pos hGW
      (ENNReal.mul_pos hM.ne' (ENNReal.ofReal_pos.mpr (Real.exp_pos (-(Cpr * x)))).ne').ne'
    exact (hp.trans_le hρlow).ne'
  have hρStop : ρ S ≠ ∞ :=
    ne_top_of_le_ne_top (ENNReal.mul_ne_top measure_ball_ne_top ENNReal.ofReal_ne_top) hρup
  -- The data-free probability measure `v̄ = ρ(S)⁻¹ ρ|_S`.
  let v := (ρ S)⁻¹ • ρ.restrict S
  have : IsProbabilityMeasure v := ⟨by
    simp only [v, Measure.smul_apply, Measure.restrict_apply_univ, smul_eq_mul,
      ENNReal.inv_mul_cancel hρS0 hρStop]⟩
  let X := fun y => ∫ θ, lossHat τ (y - θs) (θ - θs) ∂v
  have hball_ae : ∀ᵐ θ ∂v, l2sq (θ - θs) ≤ (5 / 4) * x :=
    Measure.ae_smul_measure ((ae_restrict_mem hS).mono fun θ hθ =>
      (hball θ hθ).trans_eq (mul_assoc _ _ _)) _
  obtain ⟨hX, hmean, hvar⟩ := evidence_average_bounds (by linarith) hL hfl hτ hdata v hball_ae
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
      _ ≤ ρ S * ENNReal.ofReal (Real.exp (-(X y))) := by
          gcongr
          exact hy
      _ ≤ ∫⁻ θ in S, e θ ∂ρ := rl_jensen hτ ρ hρS0 hρStop y θs hFm hball_ae
      _ ≤ ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G := by
          rw [← lintegral_indicator hS,
            Measure.lintegral_bind hK.aemeasurable (he.indicator hS).aemeasurable]
          refine (setLIntegral_mono' hW fun lam _ => ?_).trans (setLIntegral_le_lintegral _ _)
          simpa only [lintegral_indicator hS, Nmass, Measure.restrict_univ] using
            (setLIntegral_le_lintegral (μ := nu r n lam) S e)

end BQTF.RandLam
