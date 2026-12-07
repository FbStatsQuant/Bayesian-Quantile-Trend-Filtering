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

/-- The small-ball bound of `small_ball` at radius `ε_n/d`, for every `λ ≥ c n^{r−1/2}`. -/
private theorem rl_smallBall_rate_bound (r n : ℕ) (hr : 2 ≤ r) (hn : r < n)
    {c Csb d lam : ℝ} (hc : 0 < c) (hCsb : 0 < Csb) (hd : 0 < d)
    (hlam : c * (n : ℝ) ^ ((r : ℝ) - 1 / 2) ≤ lam)
    (hsb : ∀ n : ℕ, r < n → ∀ lam ϱ : ℝ, 0 < lam → 0 < ϱ →
      ENNReal.ofReal (Real.exp (-(Csb * (1 + ((n : ℝ) ^ ((r : ℝ) - 1 / 2) / (lam * ϱ)) ^
        smoothingPower r)))) ≤ Qlam (n - r) lam (Bsb r n ϱ)) :
    ENNReal.ofReal (Real.exp (-(Csb * (1 + (d / c) ^ smoothingPower r) * priorBudget r n))) ≤
      Qlam (n - r) lam (Bsb r n (Real.sqrt (epsSq r n) / d)) := by
  set ε := Real.sqrt (epsSq r n)
  have hn₀ : 0 < n := by omega
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn₀
  have hε : 0 < ε := by unfold ε epsSq; positivity
  have hpa : 0 < (n : ℝ) ^ ((r : ℝ) - 1 / 2) := by positivity
  have hlam0 : 0 < lam := lt_of_lt_of_le (by positivity) hlam
  have hp : 0 ≤ smoothingPower r := by
    have hr' : (2 : ℝ) ≤ r := by exact_mod_cast hr
    unfold smoothingPower
    apply div_nonneg (by norm_num)
    linarith
  have hratio : (n : ℝ) ^ ((r : ℝ) - 1 / 2) / (lam * (ε / d)) ≤ (d / c) / ε := by
    rw [div_le_div_iff₀ (by positivity) hε]
    have h1 : (n : ℝ) ^ ((r : ℝ) - 1 / 2) * ε * c ≤ lam * ε := by
      nlinarith [mul_le_mul_of_nonneg_right hlam hε.le]
    have h2 : d / c * (lam * (ε / d)) = lam * ε / c := by field_simp
    rw [h2, le_div_iff₀ hc]
    linarith
  have hpow : ((n : ℝ) ^ ((r : ℝ) - 1 / 2) / (lam * (ε / d))) ^ smoothingPower r ≤
      (d / c) ^ smoothingPower r * priorBudget r n := by
    calc
      _ ≤ ((d / c) / ε) ^ smoothingPower r :=
        Real.rpow_le_rpow (by positivity) hratio hp
      _ = _ := by
        rw [Real.div_rpow (div_nonneg hd.le hc.le) hε.le,
          show ε ^ smoothingPower r = (priorBudget r n)⁻¹ from eps_smoothingPower r n hr,
          div_inv_eq_mul]
  refine le_trans (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (neg_le_neg ?_)))
    (hsb n hn lam (ε / d) hlam0 (div_pos hε hd))
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ hCsb.le
  rw [add_mul, one_mul]
  exact add_le_add (priorBudget_ge_one r n hn₀) hpow

private theorem rl_neg_log_toReal_le {a : ℝ} {p : ℝ≥0∞} (ha : 0 ≤ a)
    (hp : ENNReal.ofReal (Real.exp (-a)) ≤ p) : -Real.log p.toReal ≤ a := by
  by_cases ht : p = ∞
  · simpa [ht] using ha
  have hp' := ENNReal.toReal_mono ht hp
  rw [ENNReal.toReal_ofReal (Real.exp_nonneg _)] at hp'
  have hlog := Real.log_le_log (Real.exp_pos _) hp'
  rw [Real.log_exp] at hlog
  linarith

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
          ENNReal.ofReal (Real.exp (-(Cpr * n * epsSq (k + 1) n)))
            ≤ Qlam (n - (k + 1)) lam
                {u | u - u0 ∈ Bsb (k + 1) n (Real.sqrt (epsSq (k + 1) n) / 2)} := by
  let r := k + 1
  have hr : 2 ≤ r := by dsimp [r]; omega
  have hκ' : 0 < κ' := hκ.trans_le hκκ'
  obtain ⟨Csb, hCsb, hsb⟩ := small_ball r hr
  obtain ⟨U, NW, hU, hW⟩ := prior_smoothed_window r hr κ' Vb hκ'
  let C₂ := Csb * (1 + (2 / κ) ^ smoothingPower r)
  let C₈ := Csb * (1 + (8 / κ) ^ smoothingPower r)
  have hC₂ : 0 < C₂ := by dsimp [C₂]; positivity
  have hC₈ : 0 < C₈ := by dsimp [C₈]; positivity
  let Kmax := 4 * C₈ * (2 / κ)
  let D := 1 - Real.exp (-2)
  have hD : 0 < D := by
    dsimp [D]
    rw [sub_pos, ← Real.exp_zero]
    exact Real.exp_lt_exp.mpr (by norm_num)
  let H := (1 + Kmax / 2) / D
  have hH : 0 < H := by dsimp [H, Kmax]; positivity
  obtain ⟨NK, hNK⟩ := eventually_atTop.mp
    ((priorBudget_tendsto r (by omega)).eventually_ge_atTop (4 / κ))
  let n₁ := max (r + 2) (max NW NK)
  have hn₁ : r + 2 ≤ n₁ := le_max_left _ _
  refine ⟨C₂ + H * U, n₁, by positivity, by omega, ?_⟩
  intro n hn θs hTV
  have hnr : r < n := by omega
  have hm : 2 ≤ n - r := by omega
  have hn₀ : 0 < n := by omega
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn₀
  have hnW : NW ≤ n := (le_max_left _ _).trans ((le_max_right _ _).trans hn)
  have hnK : NK ≤ n := (le_max_right _ _).trans ((le_max_right _ _).trans hn)
  obtain ⟨u₀, hu, hu_cost⟩ := hW n hnW hnr θs hTV
  refine ⟨u₀, hu, ?_⟩
  intro lam hlo hhi
  rw [lamSeq_eq_prior] at hlo hhi
  change κ * (n : ℝ) ^ ((r : ℝ) - 1 / 2) ≤ lam at hlo
  change lam ≤ κ' * (n : ℝ) ^ ((r : ℝ) - 1 / 2) at hhi
  let s := priorBudget r n
  let ε := Real.sqrt (epsSq r n)
  let ϱ := ε / 2
  let A := priorMatrix r n
  let δ := deltaA A
  have hs : 0 < s := lt_of_lt_of_le zero_lt_one (priorBudget_ge_one r n hn₀)
  have hpa : 0 < (n : ℝ) ^ ((r : ℝ) - 1 / 2) := by positivity
  have hlam : 0 < lam := lt_of_lt_of_le (by positivity) hlo
  have hε : 0 < ε := by unfold ε epsSq; positivity
  have hϱ : 0 < ϱ := by dsimp [ϱ]; positivity
  have hlamϱ : 0 < lam * ϱ := mul_pos hlam hϱ
  have hball : ENNReal.ofReal (Real.exp (-(C₂ * s))) ≤ Qlam (n - r) lam (BA A ϱ) := by
    rw [BA_priorMatrix]
    exact rl_smallBall_rate_bound r n hr hnr hκ hCsb (by norm_num : (0 : ℝ) < 2) hlo hsb
  have hball₈ : ENNReal.ofReal (Real.exp (-(C₈ * s))) ≤ Qlam (n - r) lam (BA A (ϱ / 4)) := by
    rw [BA_priorMatrix, show ϱ / 4 = ε / 8 by dsimp [ϱ]; ring]
    exact rl_smallBall_rate_bound r n hr hnr hκ hCsb (by norm_num : (0 : ℝ) < 8) hlo hsb
  have hpos : 0 < Qlam (n - r) lam (BA A (ϱ / 4)) :=
    (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).trans_le hball₈
  have ⟨hδ₀, hδn⟩ := deltaA_priorMatrix r n hr hm
  have hδs : δ * s ≤ (2 / κ) * (lam * ϱ) := by
    calc
      _ ≤ (n : ℝ) ^ (r - 2) * s := mul_le_mul_of_nonneg_right hδn hs.le
      _ ≤ (n : ℝ) ^ ((r : ℝ) - 1 / 2) * ε := priorBudget_delta_bound r n hr hn₀
      _ = (2 / κ) * ((κ * (n : ℝ) ^ ((r : ℝ) - 1 / 2)) * ϱ) := by
        dsimp [ϱ]; field_simp
      _ ≤ _ := by gcongr
  have hδ : δ ≤ lam * ϱ / 2 := by
    apply (mul_le_mul_iff_left₀ hs).mp
    calc
      _ ≤ (2 / κ) * (lam * ϱ) := hδs
      _ = (lam * ϱ / 2) * (4 / κ) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (hNK n hnK) (by positivity)
  let φ := -Real.log (Qlam (n - r) lam (BA A (ϱ / 4))).toReal
  have hφ : φ ≤ C₈ * s := rl_neg_log_toReal_le (by positivity) hball₈
  have hK : 4 * δ * φ / (lam * ϱ) ≤ Kmax := by
    apply (div_le_iff₀ hlamϱ).mpr
    calc
      _ ≤ 4 * δ * (C₈ * s) := mul_le_mul_of_nonneg_left hφ (by positivity)
      _ = 4 * C₈ * (δ * s) := by ring
      _ ≤ 4 * C₈ * ((2 / κ) * (lam * ϱ)) := mul_le_mul_of_nonneg_left hδs (by positivity)
      _ = _ := by unfold Kmax; ring
  let cK := (1 + (4 * δ * φ / (lam * ϱ)) / 2) / D
  have hcK : cK ≤ H := by
    dsimp [cK, H]
    gcongr
  have hl2 : 0 ≤ l2sq u₀ := Finset.sum_nonneg fun i _ => sq_nonneg (u₀ i)
  have hlam2 : lam ^ 2 ≤ (κ' * (n : ℝ) ^ ((r : ℝ) - 1 / 2)) ^ 2 :=
    pow_le_pow_left₀ hlam.le hhi 2
  have hshift_cost : cK * lam ^ 2 * l2sq u₀ ≤ H * U * s := by
    calc
      _ ≤ H * lam ^ 2 * l2sq u₀ :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hcK (sq_nonneg _)) hl2
      _ ≤ H * (κ' * (n : ℝ) ^ ((r : ℝ) - 1 / 2)) ^ 2 * l2sq u₀ := by gcongr
      _ ≤ _ := by rw [mul_assoc, mul_assoc]; exact mul_le_mul_of_nonneg_left hu_cost hH.le
  have hshift := quad_shift hm A lam ϱ hlam hϱ hpos hδ u₀
  change Qlam (n - r) lam (BA A ϱ) * ENNReal.ofReal (Real.exp (-(cK * lam ^ 2 * l2sq u₀)))
      ≤ Qlam (n - r) lam {u | u - u₀ ∈ BA A ϱ} at hshift
  change ENNReal.ofReal (Real.exp (-((C₂ + H * U) * (n : ℝ) * epsSq r n))) ≤
    Qlam (n - r) lam {u | u - u₀ ∈ Bsb r n ϱ}
  rw [mul_assoc, ← priorBudget_eq r n (by omega) hn₀, ← BA_priorMatrix]
  calc
    _ = ENNReal.ofReal (Real.exp (-(C₂ * s))) * ENNReal.ofReal (Real.exp (-(H * U * s))) := by
      rw [← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
      congr 2
      dsimp [s]
      ring
    _ ≤ Qlam (n - r) lam (BA A ϱ) * ENNReal.ofReal (Real.exp (-(cK * lam ^ 2 * l2sq u₀))) := by
      exact mul_le_mul' hball
        (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (neg_le_neg hshift_cost)))
    _ ≤ _ := hshift

end BQTF.RandLam
