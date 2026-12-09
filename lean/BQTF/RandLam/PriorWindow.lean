import BQTF.PriorMass

/-!
# Random penalty: prior mass uniformly over the window

Owner: Opus CT. Proposition `pf:prop:prior` (fixed penalty, `BQTF/PriorMass.lean`) made uniform
over the window `W_n = [κ n^{r−1/2}, κ' n^{r−1/2}]`: one centre `u₀`, not depending on `λ`, with
`‖P⊥S(u* − u₀)‖_n ≤ ε_n/2` and `Q_λ(u₀ + B_{ε_n/2}) ≥ e^{−C_pr n ε_n²}` for every `λ ∈ W_n`.

* `u₀` is the smoothed truth of `prior_smoothed_window` at the upper end `c = κ'`, so the
  quadratic-shift cost `λ² ‖u₀‖²` is at most its value at `κ' n^{r−1/2}`;
* the small-ball exponent (`small_ball`) decreases in `λ`, so it is worst at `ℓ_n = κ n^{r−1/2}`;
* the quadratic-shift condition `δ_A ≤ λϱ/2` holds for every `λ ≥ ℓ_n`.
-/

open Filter MeasureTheory
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF

/-- **Prior mass, uniformly over the window.** With `0 < κ ≤ κ'` and `V* ≤ V̄`, there are
`C_pr > 0` and `n₁` (depending only on `κ, κ', V̄, k`) such that for `n ≥ n₁` there is `u₀`, not
depending on `λ`, with `‖P⊥S(u* − u₀)‖_n ≤ ε_n/2` and `Q_λ(u₀ + B_{ε_n/2}) ≥ e^{−C_pr n ε_n²}`
for every `λ ∈ [κ n^{r−1/2}, κ' n^{r−1/2}]`. -/
theorem prior_mass_window (k : ℕ) (hk : 1 ≤ k) (κ κ' Vb : ℝ) (hκ : 0 < κ) (hκκ' : κ ≤ κ') :
    ∃ Cpr : ℝ, ∃ n₁ : ℕ, 0 < Cpr ∧ k + 1 < n₁ ∧ ∀ n, n₁ ≤ n → ∀ θs : Fin n → ℝ,
      TVr (k + 1) n θs ≤ Vb →
      ∃ u0 : Fin (n - (k + 1)) → ℝ,
        empNorm (Pperp (k + 1) n (Smul (k + 1) n (ustar (k + 1) n θs - u0)))
          ≤ Real.sqrt (epsSq (k + 1) n) / 2 ∧
        ∀ lam : ℝ, lamSeq κ k n ≤ lam → lam ≤ lamSeq κ' k n →
          ENNReal.ofReal (Real.exp (-(Cpr * (n * epsSq (k + 1) n))))
            ≤ Qlam (n - (k + 1)) lam
                {u | u - u0 ∈ Bsb (k + 1) n (Real.sqrt (epsSq (k + 1) n) / 2)} := by
  let r := k + 1
  have hr : 2 ≤ r := by omega
  obtain ⟨Csb, hCsb, hsb⟩ := small_ball r hr
  obtain ⟨U, NW, hU, hW⟩ := prior_smoothed_window r hr κ' Vb (hκ.trans_le hκκ')
  let C₂ := Csb * (1 + (2 / κ) ^ smoothingPower r)
  let C₈ := Csb * (1 + (8 / κ) ^ smoothingPower r)
  have hC₈ : 0 < C₈ := by dsimp [C₈]; positivity
  let Kmax := 4 * C₈ * (2 / κ)
  let D := 1 - Real.exp (-2)
  have hD : 0 < D := sub_pos.mpr (Real.exp_lt_one_iff.mpr (by norm_num))
  let H := (1 + Kmax / 2) / D
  have hH : 0 < H := by dsimp [H, Kmax]; positivity
  obtain ⟨NK, hNK⟩ := eventually_atTop.mp
    ((priorBudget_tendsto r (by omega)).eventually_ge_atTop (4 / κ))
  refine ⟨C₂ + H * U, max (r + 2) (max NW NK), by dsimp [C₂]; positivity, by omega, ?_⟩
  intro n hn θs hTV
  have hnr : r < n := by omega
  have hn₀ : 0 < n := by omega
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn₀
  obtain ⟨u₀, hu, hu_cost⟩ := hW n (by omega) hnr θs hTV
  refine ⟨u₀, hu, fun lam hlo hhi => ?_⟩
  rw [lamSeq_eq_prior] at hlo hhi
  let s := priorBudget r n
  let ε := Real.sqrt (epsSq r n)
  let ϱ := ε / 2
  let A := priorMatrix r n
  let δ := deltaA A
  have hs : 0 < s := zero_lt_one.trans_le (priorBudget_ge_one r n hn₀)
  have hlam : 0 < lam := lt_of_lt_of_le (by positivity) hlo
  have hε : 0 < ε := by unfold ε epsSq; positivity
  have hϱ : 0 < ϱ := by dsimp [ϱ]; positivity
  have hsb_rate (d : ℝ) (hd : 0 < d) :
      ENNReal.ofReal (Real.exp (-(Csb * (1 + (d / κ) ^ smoothingPower r) * s))) ≤
        Qlam (n - r) lam (BA A (ε / d)) := by
    have hp : 0 ≤ smoothingPower r := by
      have : (2 : ℝ) ≤ r := by exact_mod_cast hr
      unfold smoothingPower
      exact div_nonneg (by norm_num) (by linarith)
    rw [BA_priorMatrix]
    refine le_trans ?_ (hsb n hnr lam (ε / d) hlam (by positivity))
    rw [mul_assoc Csb, add_mul, one_mul]
    gcongr
    · exact priorBudget_ge_one r n hn₀
    · rw [show s = (ε ^ smoothingPower r)⁻¹ from by rw [eps_smoothingPower r n hr, inv_inv],
        ← div_eq_mul_inv, ← Real.div_rpow (by positivity) hε.le]
      refine Real.rpow_le_rpow (by positivity) ?_ hp
      have h1 : (n : ℝ) ^ ((r : ℝ) - 1 / 2) / (lam * (ε / d)) ≤
          (n : ℝ) ^ ((r : ℝ) - 1 / 2) / (κ * (n : ℝ) ^ ((r : ℝ) - 1 / 2) * (ε / d)) := by
        gcongr
      refine h1.trans_eq ?_
      have : (n : ℝ) ^ ((r : ℝ) - 1 / 2) ≠ 0 := by positivity
      field_simp
  have hball : ENNReal.ofReal (Real.exp (-(C₂ * s))) ≤ Qlam (n - r) lam (BA A ϱ) :=
    hsb_rate 2 (by norm_num)
  have hball₈ : ENNReal.ofReal (Real.exp (-(C₈ * s))) ≤ Qlam (n - r) lam (BA A (ϱ / 4)) := by
    rw [show ϱ / 4 = ε / 8 by dsimp [ϱ]; ring]
    exact hsb_rate 8 (by norm_num)
  have ⟨hδ₀, hδn⟩ := deltaA_priorMatrix r n hr (by omega)
  have hδs : δ * s ≤ (2 / κ) * (lam * ϱ) := by
    calc δ * s ≤ (n : ℝ) ^ (r - 2) * s := by gcongr
      _ ≤ (n : ℝ) ^ ((r : ℝ) - 1 / 2) * ε := priorBudget_delta_bound r n hr hn₀
      _ = (2 / κ) * (κ * (n : ℝ) ^ ((r : ℝ) - 1 / 2) * ϱ) := by dsimp [ϱ]; field_simp
      _ ≤ (2 / κ) * (lam * ϱ) := by gcongr
  have hδ : δ ≤ lam * ϱ / 2 := (mul_le_mul_iff_left₀ hs).mp <|
    hδs.trans <| (show (2 / κ) * (lam * ϱ) = (lam * ϱ / 2) * (4 / κ) by ring).trans_le <|
      mul_le_mul_of_nonneg_left (hNK n (by omega)) (by positivity)
  let φ := -Real.log (Qlam (n - r) lam (BA A (ϱ / 4))).toReal
  have hφ : φ ≤ C₈ * s := by
    have := Qlam_isProbabilityMeasure (n - r) lam hlam
    have h1 := ENNReal.toReal_mono (measure_ne_top _ _) hball₈
    rw [ENNReal.toReal_ofReal (Real.exp_nonneg _)] at h1
    linarith [Real.log_exp (-(C₈ * s)), Real.log_le_log (Real.exp_pos _) h1]
  have hK : 4 * δ * φ / (lam * ϱ) ≤ Kmax := (div_le_iff₀ (by positivity)).mpr <| by
    calc 4 * δ * φ ≤ 4 * C₈ * (δ * s) := by nlinarith [hφ, hδ₀]
      _ ≤ Kmax * (lam * ϱ) := by dsimp [Kmax]; nlinarith [hδs, hC₈]
  let cK := (1 + (4 * δ * φ / (lam * ϱ)) / 2) / D
  have hl2 : 0 ≤ l2sq u₀ := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hshift_cost : cK * lam ^ 2 * l2sq u₀ ≤ H * U * s := by
    calc cK * lam ^ 2 * l2sq u₀
        ≤ H * (κ' * (n : ℝ) ^ ((r : ℝ) - 1 / 2)) ^ 2 * l2sq u₀ := by
          dsimp [cK, H]
          gcongr
      _ ≤ H * U * s := by rw [mul_assoc, mul_assoc]; gcongr
  rw [← priorBudget_eq r n (by omega) hn₀, ← BA_priorMatrix]
  refine le_trans ?_ (quad_shift (by omega) A lam ϱ hlam hϱ
    ((ENNReal.ofReal_pos.mpr (Real.exp_pos _)).trans_le hball₈) hδ u₀)
  rw [add_mul, neg_add, Real.exp_add, ENNReal.ofReal_mul (Real.exp_nonneg _)]
  gcongr

end BQTF.RandLam
