import BQTF.RandLam.Spec

/-! The truncated Gamma prior satisfies the prior conditions of the random-penalty theorem. -/

open Filter MeasureTheory ProbabilityTheory Set
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

/-- The paper's truncated Gamma prior has the stated window mass and satisfies the prior
conditions with `B₁ = 1`. -/
theorem trunc_gamma : TruncGammaStatement := by
  intro k _ a b κ κ' ha hb hκ hκ'
  have hκ'₀ : 0 < κ' := hκ.trans hκ'
  have hconst : 0 < gammaWindowConst a b κ κ' := by
    have : 0 < (κ' / κ) ^ a - 1 := sub_pos.mpr (Real.one_lt_rpow ((one_lt_div hκ).mpr hκ') ha)
    unfold gammaWindowConst
    positivity
  have hn₀ n (hn : k + 1 < n) : 0 < (n : ℝ) := Nat.cast_pos.mpr (by omega)
  have hprob n (hn : k + 1 < n) :
      IsProbabilityMeasure (gammaMeasure a (b * (n : ℝ) ^ (-(k + 1 : ℝ)))) :=
    isProbabilityMeasure_gammaMeasure ha (mul_pos hb (Real.rpow_pos_of_pos (hn₀ n hn) _))
  have hbase n (hn : k + 1 < n) :
      ENNReal.ofReal (gammaWindowConst a b κ κ' * (n : ℝ) ^ (-(a / 2))) ≤
        gammaMeasure a (b * (n : ℝ) ^ (-(k + 1 : ℝ))) (Icc (ell κ k n) (lamSeq κ' k n)) := by
    have hn₁ : (1 : ℝ) ≤ n := Nat.one_le_cast.mpr (by omega)
    let r := b * (n : ℝ) ^ (-(k + 1 : ℝ))
    let lo := ell κ k n
    let hi := lamSeq κ' k n
    let C := r ^ a / Real.Gamma a * Real.exp (-(b * κ'))
    have hr : 0 < r := mul_pos hb (Real.rpow_pos_of_pos (hn₀ n hn) _)
    have hlo : 0 < lo := mul_pos hκ (Real.rpow_pos_of_pos (hn₀ n hn) _)
    have hwin : lo ≤ hi := mul_le_mul_of_nonneg_right hκ'.le (by positivity)
    have hend (c : ℝ) : r * lamSeq c k n = (b * c) * (n : ℝ) ^ (-(1 / 2 : ℝ)) := by
      unfold r lamSeq
      rw [mul_mul_mul_comm, ← Real.rpow_add (hn₀ n hn)]
      ring_nf
    have hbound : r * hi ≤ b * κ' := (hend κ').trans_le (mul_le_of_le_one_right (by positivity)
      (Real.rpow_le_one_of_one_le_of_nonpos hn₁ (by norm_num)))
    have hintegral : (∫ x in Icc lo hi, C * x ^ (a - 1)) =
        gammaWindowConst a b κ κ' * (n : ℝ) ^ (-(a / 2)) := by
      have hhi : hi = lo * (κ' / κ) := by
        unfold hi lo ell lamSeq
        field_simp
      have hrl : r ^ a * lo ^ a = (b * κ) ^ a * (n : ℝ) ^ (-(a / 2)) := by
        rw [← Real.mul_rpow hr.le hlo.le, show r * lo = _ from hend κ,
          Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul (hn₀ n hn).le]
        ring_nf
      dsimp only [C, gammaWindowConst]
      rw [integral_const_mul, integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hwin,
        integral_rpow (Or.inl (by linarith)), sub_add_cancel, hhi,
        Real.mul_rpow hlo.le (by positivity), Real.Gamma_add_one ha.ne']
      linear_combination Real.exp (-(b * κ')) * ((κ' / κ) ^ a - 1) / (a * Real.Gamma a) * hrl
    rw [← hintegral, ofReal_integral_eq_lintegral_ofReal (f := fun x => C * x ^ (a - 1))
      ((continuousOn_const.mul (continuousOn_id.rpow_const fun x hx =>
        Or.inl (hlo.trans_le hx.1).ne')).integrableOn_compact isCompact_Icc)
      ((ae_restrict_mem measurableSet_Icc).mono fun x hx =>
        mul_nonneg (by positivity) (Real.rpow_nonneg (hlo.le.trans hx.1) _)),
      gammaMeasure, withDensity_apply _ measurableSet_Icc]
    refine lintegral_mono_ae ((ae_restrict_mem measurableSet_Icc).mono fun x hx => ?_)
    have hx0 : 0 ≤ x := hlo.le.trans hx.1
    rw [gammaPDF_of_nonneg hx0]
    exact ENNReal.ofReal_le_ofReal ((mul_right_comm _ _ _).trans_le (mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr (neg_le_neg ((mul_le_mul_of_nonneg_left hx.2 hr.le).trans hbound)))
      (by positivity)))
  have hwindow n (hn : k + 1 < n) :
      ENNReal.ofReal (gammaWindowConst a b κ κ' * (n : ℝ) ^ (-(a / 2))) ≤
        truncGamma a b κ k n (Icc (ell κ k n) (lamSeq κ' k n)) := by
    have := hprob n hn
    rw [truncGamma, cond_apply measurableSet_Ici, inter_eq_right.mpr Icc_subset_Ici_self]
    exact (hbase n hn).trans (le_mul_of_one_le_left' (ENNReal.one_le_inv.mpr prob_le_one))
  have hnull n {s : Set ℝ} (hdisj : Disjoint (Ici (ell κ k n)) s) :
      truncGamma a b κ k n s = 0 := by
    rw [truncGamma, cond_apply measurableSet_Ici, hdisj.inter_eq, measure_empty, mul_zero]
  let d : ℝ := (2 * k + 2 : ℝ)⁻¹
  have hd : 0 < d := by positivity
  obtain ⟨n₁, hn₁⟩ := eventually_atTop.mp
    (((tendsto_rpow_atTop hd).comp tendsto_natCast_atTop_atTop).eventually
      ((isLittleO_exp_neg_mul_rpow_atTop one_pos (-(a / 2) / d)).def hconst))
  refine ⟨hconst, hwindow, n₁, ⟨?_, ?_, ?_, ?_⟩⟩
  · intro n hn
    have := hprob n hn
    exact cond_isProbabilityMeasure ((ENNReal.ofReal_pos.mpr
      (mul_pos hconst (Real.rpow_pos_of_pos (hn₀ n hn) _))).trans_le
      ((hbase n hn).trans (measure_mono Icc_subset_Ici_self))).ne'
  · exact fun n hn => hnull n (disjoint_left.mpr fun _ hx hx₀ =>
      ((mul_pos hκ (Real.rpow_pos_of_pos (hn₀ n hn) _)).trans_le hx).not_ge hx₀)
  · intro n hn₁n hn
    refine (ENNReal.ofReal_le_ofReal ?_).trans (hwindow n hn)
    simpa [← Real.rpow_mul (Nat.cast_nonneg n), mul_div_cancel₀ _ hd.ne',
      abs_of_nonneg (Real.rpow_nonneg (Nat.cast_nonneg n) _)] using hn₁ n hn₁n
  · exact fun n _ => hnull n (disjoint_left.mpr fun _ hx hy => hy.2.not_ge hx)

/-- Specialize the random-penalty theorem to the paper's truncated Gamma prior. -/
theorem rand_main_gamma_of : RandMainStatement → TruncGammaStatement → RandMainGammaStatement := by
  intro hmain hgamma k hk σ₀ κ κ' L fl fu Vb hσ₀ hκ hκ' hL hfl
  obtain ⟨M, C, hM, hC, hthr⟩ :=
    hmain k hk σ₀ κ κ' 1 L fl fu Vb hσ₀ hκ hκ'.le zero_le_one hL hfl
  refine ⟨M, C, hM, hC, fun a b ha hb => ?_⟩
  obtain ⟨n₁, hprior⟩ := (hgamma k hk a b κ κ' ha hb hκ hκ').2.2
  exact (hthr n₁).imp fun _ h => h _ hprior

end BQTF.RandLam
