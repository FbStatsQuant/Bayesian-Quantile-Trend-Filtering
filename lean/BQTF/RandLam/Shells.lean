import BQTF.RandLam.Interfaces

/-!
# Uniform shell bound for the random penalty

The proof is the proof of `BQTF.shells` (Lemma pf:lem:shell(b)), and it calls the private
lemmas of BQTF.Shells through `open private`. The bounds on the squared score ratios are
taken at the lower endpoint ℓₙ and hold for all penalties λ ≥ ℓₙ, since they decrease in λ.
The threshold and constants are uniform in λ.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open private shell_size shell_score_integral shell_score_sizes shell_average from BQTF.Shells

/-- The shell bound of Lemma pf:lem:shell(b), uniform over λ ≥ ℓₙ. -/
theorem shell_interface : ShellInterface := by
  intro k hk κ L fl fu Vb hκ hL hfl M hM
  let r := k + 1
  let p := 2 * r - 1
  let K := 2 ^ p * cF r ^ 2 / (fl ^ 2 / 256 * M) ^ p
  let d := 1 / (8 * (1 + K / κ ^ 2 + K * Vb ^ 2))
  have hd : 0 < d := by dsimp [d]; positivity
  have hd8 : 8 * (1 + K / κ ^ 2 + K * Vb ^ 2) * d = 1 := mul_one_div_cancel (by positivity)
  have hKd₁ : 0 ≤ K / κ ^ 2 * d := by positivity
  have hKd₂ : 0 ≤ K * Vb ^ 2 * d := by positivity
  obtain ⟨N, hN, hsizes⟩ := shell_size k hk fl M d hfl hM hd
  refine ⟨N, hN, fun n hn => ?_⟩
  have hn' : k + 1 < n := hN.trans_le hn
  obtain ⟨hJ, hJm, hJlow, hJhigh, hlog⟩ := hsizes n hn
  refine ⟨hJ, hJm, hJlow, fun a ha τ hτ₀ hτ₁ μ θs hdata lam hlam_ge => ?_⟩
  have hell : 0 < ell κ k n := mul_pos hκ (Real.rpow_pos_of_pos (Nat.cast_pos.mpr (by omega)) _)
  have hlam : 0 < lam := hell.trans_le hlam_ge
  let C := Cfine r fl / (κ ^ 2 * M ^ p)
  rw [show -(fl / 8 * a * n * epsSq r n) + (1 + C) * n * epsSq r n =
    (fl / 4 * a * n * epsSq r n + 2 * (1 + C) * (n * epsSq r n) - fl / 2 * a * n * epsSq r n) / 2
    by ring]
  refine shell_average hn' hL hfl (hM.trans_le ha) hlam ⟨hτ₀, hτ₁⟩ hdata fun y hy => ?_
  obtain ⟨ht, hl2, hshift⟩ := shell_score_sizes hk hn' hJ hJm hκ hfl hM hy hdata.signal
    hJlow hlog hd.le (show 4 * (K / κ ^ 2) * d ≤ 1 / 2 by linarith)
    (show K * Vb ^ 2 * d ≤ 1 by linarith)
  have hle (z : ℝ) (hz : 0 ≤ z) : z / lam ^ 2 ≤ z / ell κ k n ^ 2 :=
    div_le_div_of_nonneg_left hz (pow_pos hell 2) (pow_le_pow_left₀ hell.le hlam_ge 2)
  refine (shell_score_integral hn' hlam (hM.trans_le ha) θs _
    (hy.1.trans ((Nat.cast_add _ _).symm.le.trans (hJhigh.trans (by unfold epsSq; gcongr)))) hfl
    fun j => ?_).trans ?_
  · exact (div_pow ..).trans_le ((hle _ (sq_nonneg _)).trans ((div_pow ..).symm.trans_le (ht j)))
  · gcongr _ * ENNReal.ofReal (Real.exp ?_)
    linarith only [(neg_le_abs _).trans hshift,
      (hle _ (mul_nonneg (by norm_num) (l2sq_nonneg _))).trans hl2]

end BQTF.RandLam
