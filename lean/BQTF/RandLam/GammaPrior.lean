import BQTF.RandLam.Spec

/-! The truncated Gamma prior satisfies the prior conditions of the random-penalty theorem. -/

open Filter MeasureTheory ProbabilityTheory Set
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

private theorem gammaMeasure_window_ge {a r lo hi bound : ℝ}
    (ha : 0 < a) (hr : 0 < r) (hlo : 0 < lo) (hwindow : lo ≤ hi)
    (hbound : r * hi ≤ bound) :
    ENNReal.ofReal
        (Real.exp (-bound) * ((r * hi) ^ a - (r * lo) ^ a) / Real.Gamma (a + 1)) ≤
      gammaMeasure a r (Icc lo hi) := by
  let C := r ^ a / Real.Gamma a * Real.exp (-bound)
  have hC : 0 ≤ C := by
    dsimp [C]
    positivity
  have hpow : ContinuousOn (fun x : ℝ => x ^ (a - 1)) (Icc lo hi) :=
    continuousOn_id.rpow_const fun x hx => Or.inl (hlo.trans_le hx.1).ne'
  have hint : IntegrableOn (fun x : ℝ => C * x ^ (a - 1)) (Icc lo hi) :=
    (continuousOn_const.mul hpow).integrableOn_compact isCompact_Icc
  have hnonneg : 0 ≤ᵐ[volume.restrict (Icc lo hi)] (fun x : ℝ => C * x ^ (a - 1)) := by
    rw [EventuallyLE, ae_restrict_iff' measurableSet_Icc]
    exact ae_of_all _ fun x hx => mul_nonneg hC (Real.rpow_nonneg (hlo.le.trans hx.1) _)
  have hintegral : (∫ x in Icc lo hi, C * x ^ (a - 1)) =
      Real.exp (-bound) * ((r * hi) ^ a - (r * lo) ^ a) / Real.Gamma (a + 1) := by
    rw [integral_const_mul, integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hwindow,
      integral_rpow (Or.inl (by linarith)), sub_add_cancel,
      Real.mul_rpow hr.le (hlo.le.trans hwindow), Real.mul_rpow hr.le hlo.le,
      Real.Gamma_add_one ha.ne']
    dsimp only [C]
    ring
  rw [← hintegral, ofReal_integral_eq_lintegral_ofReal hint hnonneg,
    gammaMeasure, withDensity_apply _ measurableSet_Icc]
  apply lintegral_mono_ae
  rw [ae_restrict_iff' measurableSet_Icc]
  refine ae_of_all _ fun x hx => ?_
  have hx0 : 0 ≤ x := hlo.le.trans hx.1
  have hexp : Real.exp (-bound) ≤ Real.exp (-(r * x)) :=
    Real.exp_le_exp.mpr (neg_le_neg ((mul_le_mul_of_nonneg_left hx.2 hr.le).trans hbound))
  rw [gammaPDF_of_nonneg hx0]
  apply ENNReal.ofReal_le_ofReal
  calc
    C * x ^ (a - 1) = r ^ a / Real.Gamma a * x ^ (a - 1) * Real.exp (-bound) := by
      dsimp only [C]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hexp (by positivity)

private theorem gammaWindowConst_pos {a b κ κ' : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hκ : 0 < κ) (hκ' : κ < κ') :
    0 < gammaWindowConst a b κ κ' := by
  have hratio : 1 < κ' / κ := (lt_div_iff₀ hκ).mpr (by simpa using hκ')
  have hdiff : 0 < (κ' / κ) ^ a - 1 := by
    rw [sub_pos, ← Real.one_rpow a]
    exact Real.rpow_lt_rpow zero_le_one hratio ha
  unfold gammaWindowConst
  positivity

private theorem gammaMeasure_lamSeq_window_ge
    {a b κ κ' : ℝ} (ha : 0 < a) (hb : 0 < b) (hκ : 0 < κ) (hκ' : κ < κ')
    (k n : ℕ) (hn : 1 ≤ n) :
    ENNReal.ofReal (gammaWindowConst a b κ κ' * (n : ℝ) ^ (-(a / 2))) ≤
      gammaMeasure a (b * (n : ℝ) ^ (-(k + 1 : ℝ))) (Icc (ell κ k n) (lamSeq κ' k n)) := by
  have hn₁ : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hn₀ : 0 < (n : ℝ) := zero_lt_one.trans_le hn₁
  have hκ'₀ : 0 < κ' := hκ.trans hκ'
  let r := b * (n : ℝ) ^ (-(k + 1 : ℝ))
  have hr : 0 < r := by
    dsimp [r]
    positivity
  have hlo : 0 < ell κ k n := by
    unfold ell lamSeq
    positivity
  have hwindow : ell κ k n ≤ lamSeq κ' k n := by
    unfold ell lamSeq
    exact mul_le_mul_of_nonneg_right hκ'.le (by positivity)
  have hend (c : ℝ) : r * lamSeq c k n = (b * c) * (n : ℝ) ^ (-(1 / 2 : ℝ)) := by
    calc
      r * lamSeq c k n = (b * c) * ((n : ℝ) ^ (-(k + 1 : ℝ)) *
          (n : ℝ) ^ ((2 * k + 1 : ℝ) / 2)) := by unfold r lamSeq; ring
      _ = _ := by
        rw [← Real.rpow_add hn₀]
        ring_nf
  have hbound : r * lamSeq κ' k n ≤ b * κ' := by
    rw [hend]
    exact mul_le_of_le_one_right (by positivity)
      (Real.rpow_le_one_of_one_le_of_nonpos hn₁ (by norm_num))
  have hendpow (c : ℝ) (hc : 0 ≤ c) :
      (r * lamSeq c k n) ^ a = (b * c) ^ a * (n : ℝ) ^ (-(a / 2)) := by
    rw [hend, Real.mul_rpow (mul_nonneg hb.le hc) (by positivity), ← Real.rpow_mul hn₀.le]
    ring_nf
  have hfactor : (b * κ') ^ a = (b * κ) ^ a * (κ' / κ) ^ a := by
    rw [← Real.mul_rpow (by positivity) (by positivity)]
    congr 1
    field_simp
  have heq :
      Real.exp (-(b * κ')) * ((r * lamSeq κ' k n) ^ a - (r * ell κ k n) ^ a) /
          Real.Gamma (a + 1) =
        gammaWindowConst a b κ κ' * (n : ℝ) ^ (-(a / 2)) := by
    rw [ell, hendpow κ' hκ'₀.le, hendpow κ hκ.le, hfactor, gammaWindowConst]
    ring
  rw [← heq]
  exact gammaMeasure_window_ge ha hr hlo hwindow hbound

private theorem eventually_exp_neg_rpow_le {a c : ℝ} (hc : 0 < c) (k : ℕ) :
    ∀ᶠ n : ℕ in atTop,
      Real.exp (-((n : ℝ) ^ (1 / (2 * k + 2 : ℝ)))) ≤ c * (n : ℝ) ^ (-(a / 2)) := by
  let d : ℝ := 1 / (2 * k + 2 : ℝ)
  have hd : 0 < d := by
    dsimp [d]
    positivity
  have hsmall := (isLittleO_exp_neg_mul_rpow_atTop one_pos (-(a / 2) / d)).def hc
  have htop : Tendsto (fun n : ℕ => (n : ℝ) ^ d) atTop atTop :=
    (tendsto_rpow_atTop hd).comp tendsto_natCast_atTop_atTop
  filter_upwards [htop.eventually hsmall] with n hn
  have hcast : 0 ≤ (n : ℝ) := Nat.cast_nonneg n
  have he : d * (-(a / 2) / d) = -(a / 2) := by field_simp
  simpa only [d, Real.norm_eq_abs, neg_one_mul, abs_of_pos (Real.exp_pos _),
    abs_of_nonneg (Real.rpow_nonneg (Real.rpow_nonneg hcast _) _),
    ← Real.rpow_mul hcast, he, abs_of_nonneg (Real.rpow_nonneg hcast _)] using hn

/-- The paper's truncated Gamma prior has the stated window mass and satisfies the prior
conditions with `B₁ = 1`. -/
theorem trunc_gamma : TruncGammaStatement := by
  intro k _ a b κ κ' ha hb hκ hκ'
  have hconst := gammaWindowConst_pos ha hb hκ hκ'
  have hbase n (hn : k + 1 < n) :
      ENNReal.ofReal (gammaWindowConst a b κ κ' * (n : ℝ) ^ (-(a / 2))) ≤
        gammaMeasure a (b * (n : ℝ) ^ (-(k + 1 : ℝ)))
          (Icc (ell κ k n) (lamSeq κ' k n)) :=
    gammaMeasure_lamSeq_window_ge ha hb hκ hκ' k n (by omega)
  have hpositive n (hn : k + 1 < n) :
      0 < gammaMeasure a (b * (n : ℝ) ^ (-(k + 1 : ℝ))) (Ici (ell κ k n)) := by
    have hn₀ : 0 < (n : ℝ) := Nat.cast_pos.mpr (by omega)
    exact (ENNReal.ofReal_pos.mpr (mul_pos hconst (Real.rpow_pos_of_pos hn₀ _))).trans_le
      ((hbase n hn).trans (measure_mono Icc_subset_Ici_self))
  have hwindow n (hn : k + 1 < n) :
      ENNReal.ofReal (gammaWindowConst a b κ κ' * (n : ℝ) ^ (-(a / 2))) ≤
        truncGamma a b κ k n (Icc (ell κ k n) (lamSeq κ' k n)) := by
    let μ := gammaMeasure a (b * (n : ℝ) ^ (-(k + 1 : ℝ)))
    have hn₀ : 0 < (n : ℝ) := Nat.cast_pos.mpr (by omega)
    let : IsProbabilityMeasure μ := isProbabilityMeasure_gammaMeasure ha (by positivity)
    have hinv : 1 ≤ (μ (Ici (ell κ k n)))⁻¹ := by
      simpa using (ENNReal.inv_le_inv.mpr (prob_le_one (μ := μ) (s := Ici (ell κ k n))))
    unfold truncGamma
    rw [cond_apply measurableSet_Ici, inter_eq_right.mpr Icc_subset_Ici_self]
    exact (hbase n hn).trans (le_mul_of_one_le_left' hinv)
  have hnull n {s : Set ℝ} (hdisj : Disjoint (Ici (ell κ k n)) s) :
      truncGamma a b κ k n s = 0 := by
    rw [truncGamma, cond_apply measurableSet_Ici, hdisj.inter_eq, measure_empty, mul_zero]
  obtain ⟨n₁, hn₁⟩ := eventually_atTop.mp (eventually_exp_neg_rpow_le (a := a) hconst k)
  refine ⟨hconst, hwindow, n₁, ?_⟩
  exact {
    prob := fun n hn => by
      have hn₀ : 0 < (n : ℝ) := Nat.cast_pos.mpr (by omega)
      let := isProbabilityMeasure_gammaMeasure ha
        (show 0 < b * (n : ℝ) ^ (-(k + 1 : ℝ)) by positivity)
      exact cond_isProbabilityMeasure (hpositive n hn).ne'
    pos := fun n hn => by
      have hn₀ : 0 < (n : ℝ) := Nat.cast_pos.mpr (by omega)
      have hell : 0 < ell κ k n := by
        unfold ell lamSeq
        positivity
      exact hnull n (disjoint_left.mpr fun x hx hx₀ => (hell.trans_le hx).not_ge hx₀)
    window := fun n hn₁n hn => by
      rw [one_mul]
      exact (ENNReal.ofReal_le_ofReal (hn₁ n hn₁n)).trans (hwindow n hn)
    support := fun n _ => hnull n (disjoint_left.mpr fun _ hx hy => hy.2.not_ge hx)
  }

/-- Specialize the random-penalty theorem to the paper's truncated Gamma prior. -/
theorem rand_main_gamma_of : RandMainStatement → TruncGammaStatement → RandMainGammaStatement := by
  intro hmain hgamma k hk σ₀ κ κ' L fl fu Vb hσ₀ hκ hκ' hL hfl
  obtain ⟨M, C, hM, hC, hthreshold⟩ :=
    hmain k hk σ₀ κ κ' 1 L fl fu Vb hσ₀ hκ hκ'.le zero_le_one hL hfl
  refine ⟨M, C, hM, hC, fun a b ha hb => ?_⟩
  obtain ⟨n₁, hprior⟩ := (hgamma k hk a b κ κ' ha hb hκ hκ').2.2
  obtain ⟨n₀, h⟩ := hthreshold n₁
  exact ⟨n₀, h _ hprior⟩

end BQTF.RandLam
