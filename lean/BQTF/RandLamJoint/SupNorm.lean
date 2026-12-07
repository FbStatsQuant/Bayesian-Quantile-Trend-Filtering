import BQTF.RandLamJoint.Interfaces
import BQTF.RandLam.Mixture
import BQTF.RandLam.Denominator
import BQTF.RandLam.Localization
import BQTF.Joint.SupNorm
import BQTF.Asym.LocalRates

/-!
# Joint levels, random penalties: supremum-norm concentration at `σ₀ = 1` (Lemma `pf:lem:sup`)

Owner: Opus CP-2. Proves `SupNormUnitInterface`.

One level, `σ = 1`, penalty prior `G_n` with (Λ0), (Λ1) and the support condition. With
`s_n = supRad C_I k κ n = C_I{ρ_n + (ρ_n^{2r−2} T_n)^{1/(2r−1)}}` (`T_n = Tn r n ℓ_n`, `C_I` from
`interp`) and `η_n = etaSeq k f̲ n = r!{e^{−f̲ n ρ_n²/16} + e^{−n/8}}` (the fixed-penalty sequences
of `BQTF/Joint/SupNorm.lean`, with `c = κ`), on the event `Ω = Ω_E ∩ Ω_G`
(`DenominatorInterface` with `G = G_n`, and `LocalizationInterface`):

* `Π(θ − θ* ∉ K_n ∣ y) = ∫ N_λ(K_nᶜ) G(dλ) / ∫ N_λ(ℝⁿ) G(dλ) ≤ η_n`, since `G`-a.e. `λ ≥ ℓ_n`
  (support condition), the localization bound holds for every `λ ≥ ℓ_n`, and the denominator is
  at least `G(W_n) · denomBound C_D ≥ denomBound (C_D + B₁)` by (Λ1); the radial factors are
  absorbed as in `RandLam/Main.lean` (`local_ratio_bound`);
* `{‖θ − θ*‖_∞ > s_n} ⊆ {θ − θ* ∉ K_n}` by `interp`;
* `P(Ωᶜ) ≤ C_Ω/x + 64/(f̲² n ρ_n²) ≤ (C_Ω + 64/f̲²) n^{−1/(2k+2)}`, with `x = n ε_n² ≤ n ρ_n²`.

Both events are measurable (the interfaces give measurable events), so no hull is needed.
The helpers `ae_ge_ell`, `denomBound_le_window`, `local_ratio_bound`, `measurableSet_Aout` are
copied from `RandLam/Main.lean` (private there), and `Tn_lamSeq_eq` from `Joint/SupNorm.lean`.
-/

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal Topology

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

private theorem rj_measurableSet_Aout (k n : ℕ) (κ : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet {θ : Fin n → ℝ | θ - θs ∉ Kn k n κ} := by
  unfold Kn
  exact ((isClosed_Kset (k + 1) n _ _).measurableSet.preimage
    (measurable_id.sub_const θs)).compl

private theorem rj_ae_ge_ell {G : Measure ℝ} {ℓ : ℝ}
    (hpos : G (Set.Iic 0) = 0) (hsupp : G (Set.Ioo 0 ℓ) = 0) :
    ∀ᵐ lam ∂G, ℓ ≤ lam := by
  rw [ae_iff]
  have hsub : {lam : ℝ | ¬ ℓ ≤ lam} ⊆ Set.Iic 0 ∪ Set.Ioo 0 ℓ := by
    intro lam hlam
    simp only [Set.mem_ofPred_eq, not_le] at hlam
    rcases le_or_gt lam 0 with hle | hgt
    · exact Or.inl hle
    · exact Or.inr ⟨hgt, hlam⟩
  exact measure_mono_null hsub (measure_union_null hpos hsupp)

private theorem rj_denomBound_le_window {k n : ℕ} {κ κ' B₁ CD : ℝ} {G : Measure ℝ}
    (hn : 0 < n)
    (hwin : ENNReal.ofReal (Real.exp (-(B₁ * (n : ℝ) ^ (1 / (2 * k + 2 : ℝ))))) ≤
      G (window κ κ' k n)) :
    denomBound k n (CD + B₁) ≤ G (window κ κ' k n) * denomBound k n CD := by
  have hx : (n : ℝ) * epsSq (k + 1) n = (n : ℝ) ^ (1 / (2 * k + 2 : ℝ)) := by
    rw [Asym.mul_epsSq_eq (k + 1) n (by omega) hn]
    congr 2
    push_cast
    ring
  have hwin' : ENNReal.ofReal (Real.exp (-(B₁ * n * epsSq (k + 1) n))) ≤
      G (window κ κ' k n) := by
    simpa only [mul_assoc B₁, hx] using hwin
  calc
    denomBound k n (CD + B₁)
      = ENNReal.ofReal (Real.exp (-(B₁ * n * epsSq (k + 1) n))) * denomBound k n CD := by
        unfold denomBound
        rw [show -((CD + B₁) * (n : ℝ) * epsSq (k + 1) n) =
              -(B₁ * (n : ℝ) * epsSq (k + 1) n) + -(CD * (n : ℝ) * epsSq (k + 1) n) by ring,
          Real.exp_add, ENNReal.ofReal_mul (Real.exp_nonneg _)]
        ac_rfl
    _ ≤ G (window κ κ' k n) * denomBound k n CD :=
        mul_le_mul' hwin' le_rfl

/-- Absorb the radial factors from `LocalizationInterface` into `denomBound k n CE`
(copied from `RandLam/Main.lean`). -/
private theorem rj_local_ratio_bound {k n : ℕ} {fl CE : ℝ}
    (hn : 0 < n) (hfl : 0 < fl)
    (hρ : 0 < Real.sqrt (rhoSq (k + 1) n))
    (hR₁ : 2 * Real.sqrt n * Real.sqrt (rhoSq (k + 1) n) /
        (fl / 4 * n * rhoSq (k + 1) n) ≤
      Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2)
    (hCE : CE * ((n : ℝ) * epsSq (k + 1) n) ≤ (fl / 4 * n * rhoSq (k + 1) n) / 4)
    (hR₂ : (Real.sqrt n * Real.sqrt (rhoSq (k + 1) n)) ^ (k + 1) *
        Real.exp (CE * ((n : ℝ) * epsSq (k + 1) n)) ≤
      (Real.sqrt n * Real.sqrt (epsSq (k + 1) n) / 2) ^ (k + 1) * Real.exp (n / 8)) :
    Vr (k + 1) * ENNReal.ofReal (((k + 1).factorial : ℝ) *
      ((2 * Real.sqrt n * Real.sqrt (rhoSq (k + 1) n) /
          (fl / 4 * n * rhoSq (k + 1) n)) ^ (k + 1) *
          Real.exp (-(fl / 4 * n * rhoSq (k + 1) n) / 2) +
        (Real.sqrt n * Real.sqrt (rhoSq (k + 1) n)) ^ (k + 1) *
          Real.exp (-(n / 4 : ℝ))))
      ≤ denomBound k n CE *
          ENNReal.ofReal (((k + 1).factorial : ℝ) *
            (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ)))) := by
  let r := k + 1
  let ρ := Real.sqrt (rhoSq r n)
  let ε := Real.sqrt (epsSq r n)
  let α := fl / 4 * n * rhoSq r n
  let x := (n : ℝ) * epsSq r n
  let R₀ := Real.sqrt n * ε / 2
  let F := R₀ ^ r * Real.exp (-(CE * x))
  let E₁ := Real.exp (-α / 4)
  let E₂ := Real.exp (-(n / 8 : ℝ))
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  have hρSq : 0 < rhoSq r n := Real.sqrt_pos.mp hρ
  have hα : 0 < α := by dsimp [α]; positivity
  have hR₀ : 0 ≤ R₀ := by dsimp [R₀]; positivity
  have hF : 0 ≤ F := by dsimp [F]; positivity
  have hRad₁ : (2 * Real.sqrt n * ρ / α) ^ r * Real.exp (-α / 2) ≤ F * E₁ := by
    dsimp [F, E₁]
    rw [mul_assoc (R₀ ^ r), ← Real.exp_add]
    have hCE' : CE * x ≤ α / 4 := hCE
    exact mul_le_mul (pow_le_pow_left₀ (by positivity) hR₁ _)
      (Real.exp_le_exp.mpr (by linarith only [hCE']))
      (Real.exp_nonneg _) (by positivity)
  have hRad₂ : (Real.sqrt n * ρ) ^ r * Real.exp (-(n / 4 : ℝ)) ≤ F * E₂ := by
    have h := mul_le_mul_of_nonneg_right hR₂ (Real.exp_nonneg (-(n / 4 : ℝ) - CE * x))
    have hleft : (Real.sqrt n * ρ) ^ r * Real.exp (-(n / 4 : ℝ)) =
        ((Real.sqrt n * ρ) ^ r * Real.exp (CE * x)) * Real.exp (-(n / 4 : ℝ) - CE * x) := by
      rw [mul_assoc, ← Real.exp_add]
      congr 2
      ring
    have hright : F * E₂ =
        (R₀ ^ r * Real.exp (n / 8)) * Real.exp (-(n / 4 : ℝ) - CE * x) := by
      dsimp [F, E₂]
      rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
      congr 2
      ring
    rw [hleft, hright]
    exact h
  have hD : denomBound k n CE = Vr r * ENNReal.ofReal F := by
    unfold denomBound
    rw [mul_assoc, ← ENNReal.ofReal_mul (pow_nonneg hR₀ r)]
    congr 2
    dsimp [F, R₀, x, r, ε]
    congr 2
    ring
  have he : -α / 4 = -(fl * n * rhoSq r n / 16) := by dsimp [α]; ring
  rw [hD, mul_assoc (Vr r), ← ENNReal.ofReal_mul hF]
  apply mul_le_mul' le_rfl
  apply ENNReal.ofReal_le_ofReal
  calc
    (r.factorial : ℝ) *
        ((2 * Real.sqrt n * ρ / α) ^ r * Real.exp (-α / 2) +
          (Real.sqrt n * ρ) ^ r * Real.exp (-(n / 4 : ℝ)))
      ≤ (r.factorial : ℝ) * (F * E₁ + F * E₂) :=
        mul_le_mul_of_nonneg_left (add_le_add hRad₁ hRad₂) (by positivity)
    _ = F * ((r.factorial : ℝ) * (Real.exp (-(fl * n * rhoSq r n / 16)) + Real.exp (-(n / 8 : ℝ)))) := by
        dsimp [E₁, E₂]
        rw [he]
        ring

private lemma rj_Tn_lamSeq_eq (k n : ℕ) (hn : 0 < n) (c : ℝ) :
    Tn (k + 1) n (lamSeq c k n) = (4 / c) * (n : ℝ) ^ ((1 : ℝ) / 2) := by
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  unfold Tn lamSeq
  rw [← Real.rpow_natCast]
  have he : (((k + 1 : ℕ) : ℝ) - (2 * k + 1 : ℝ) / 2) = 1 / 2 := by push_cast; ring
  rw [← he, Real.rpow_sub hn']
  ring

/-- Lemma `interp`: `{‖θ − θ*‖_∞ > s_n} ⊆ {θ − θ* ∉ K_n}` (as in `Joint/SupNorm.lean`). -/
private theorem rj_supFarSet_subset {k n : ℕ} {CI c : ℝ} (hCI : 0 < CI) (hc : 0 < c)
    (hnr : k + 1 < n)
    (hInterp : ∀ n : ℕ, k + 1 < n → ∀ (δ : Fin n → ℝ) (i : Fin n),
      |δ i| ≤ CI * (empNorm δ + empNorm δ ^ ((2 * ((k + 1 : ℕ) : ℝ) - 2 : ℝ) /
        (2 * ((k + 1 : ℕ) : ℝ) - 1)) * TVr (k + 1) n δ ^ ((1 : ℝ) / (2 * ((k + 1 : ℕ) : ℝ) - 1))))
    (θs : Fin n → ℝ) :
    supFarSet θs (supRad CI k c n) ⊆ {θ : Fin n → ℝ | θ - θs ∉ Kn k n c} := by
  have hn0 : 0 < n := by omega
  intro θ hθ hmem
  rcases hθ with ⟨i, hi⟩
  have hδ : empNorm (θ - θs) ≤ Real.sqrt (rhoSq (k + 1) n) ∧
      TVr (k + 1) n (θ - θs) ≤ Tn (k + 1) n (lamSeq c k n) := hmem
  have hemp_nn : 0 ≤ empNorm (θ - θs) := Real.sqrt_nonneg _
  have hTV_nn : 0 ≤ TVr (k + 1) n (θ - θs) := by
    unfold TVr l1norm
    exact mul_nonneg (pow_nonneg (Nat.cast_nonneg n) _)
      (Finset.sum_nonneg fun j _ => abs_nonneg _)
  have hrho_nn : 0 ≤ Real.sqrt (rhoSq (k + 1) n) := Real.sqrt_nonneg _
  have hTn_nn : 0 ≤ Tn (k + 1) n (lamSeq c k n) := by
    rw [rj_Tn_lamSeq_eq k n hn0 c]
    exact mul_nonneg (div_nonneg (by norm_num) hc.le) (Real.rpow_nonneg (Nat.cast_nonneg n) _)
  have hq_nn : (0 : ℝ) ≤ (1 : ℝ) / (2 * (k : ℝ) + 1) := by positivity
  have hp_nn : (0 : ℝ) ≤ (2 * (k : ℝ)) / (2 * (k : ℝ) + 1) := by positivity
  have hexp1 : (2 * ((k + 1 : ℕ) : ℝ) - 2) / (2 * ((k + 1 : ℕ) : ℝ) - 1) =
      (2 * (k : ℝ)) / (2 * (k : ℝ) + 1) := by push_cast; ring
  have hexp2 : (1 : ℝ) / (2 * ((k + 1 : ℕ) : ℝ) - 1) = (1 : ℝ) / (2 * (k : ℝ) + 1) := by
    push_cast; ring
  have hcoord : |(θ - θs) i| ≤ supRad CI k c n := by
    have hI := hInterp n hnr (θ - θs) i
    rw [hexp1, hexp2] at hI
    refine hI.trans ?_
    unfold supRad
    refine mul_le_mul_of_nonneg_left ?_ hCI.le
    refine add_le_add hδ.1 ?_
    have h1 : empNorm (θ - θs) ^ ((2 * (k : ℝ)) / (2 * (k : ℝ) + 1)) ≤
        Real.sqrt (rhoSq (k + 1) n) ^ ((2 * (k : ℝ)) / (2 * (k : ℝ) + 1)) :=
      Real.rpow_le_rpow hemp_nn hδ.1 hp_nn
    have h2 : TVr (k + 1) n (θ - θs) ^ ((1 : ℝ) / (2 * (k : ℝ) + 1)) ≤
        Tn (k + 1) n (lamSeq c k n) ^ ((1 : ℝ) / (2 * (k : ℝ) + 1)) :=
      Real.rpow_le_rpow hTV_nn hδ.2 hq_nn
    have hmul : empNorm (θ - θs) ^ ((2 * (k : ℝ)) / (2 * (k : ℝ) + 1)) *
          TVr (k + 1) n (θ - θs) ^ ((1 : ℝ) / (2 * (k : ℝ) + 1)) ≤
        Real.sqrt (rhoSq (k + 1) n) ^ ((2 * (k : ℝ)) / (2 * (k : ℝ) + 1)) *
          Tn (k + 1) n (lamSeq c k n) ^ ((1 : ℝ) / (2 * (k : ℝ) + 1)) :=
      mul_le_mul h1 h2 (Real.rpow_nonneg hTV_nn _) (Real.rpow_nonneg hrho_nn _)
    refine hmul.trans_eq ?_
    have hrhs_eq : Real.sqrt (rhoSq (k + 1) n) ^ ((2 * (k : ℝ)) / (2 * (k : ℝ) + 1)) =
        (Real.sqrt (rhoSq (k + 1) n) ^ (2 * k)) ^ ((1 : ℝ) / (2 * (k : ℝ) + 1)) := by
      rw [← Real.rpow_natCast (Real.sqrt (rhoSq (k + 1) n)) (2 * k),
        ← Real.rpow_mul hrho_nn]
      congr 1
      push_cast
      ring
    rw [hrhs_eq, ← Real.mul_rpow (pow_nonneg hrho_nn _) hTn_nn]
  exact not_lt_of_ge hcoord hi

/-- **Lemma `pf:lem:sup` at `σ₀ = 1`, random penalty**: `SupNormUnitInterface`, with
`c = C_Ω + 64/f̲²`, `s_n = supRad C_I k κ n`, `η_n = etaSeq k f̲ n`, and `Ω = Ω_E ∩ Ω_G`. -/
theorem sup_norm_unit_interface : SupNormUnitInterface := by
  intro k hk κ κ' B₁ L fl fu Vb hκ hκ' hB₁ hL hfl
  obtain ⟨CD, CΩ, nD, hCD, hCΩ, hnD, hdenom⟩ :=
    denominator_interface k hk κ κ' L fl fu Vb hκ hκ' hL hfl
  obtain ⟨nL, _, hloc⟩ := localization_interface k hk κ L fl fu Vb hκ hL hfl
  obtain ⟨CI, hCI, hInterp⟩ := interp (k + 1) (by omega)
  refine ⟨CΩ + 64 / fl ^ 2, by positivity, fun n₁ => ?_⟩
  let r := k + 1
  let CE := CD + B₁
  obtain ⟨nRad, hrad⟩ := Filter.eventually_atTop.mp
    (Asym.eventually_radial_bounds k hk κ fl Vb CE hκ hfl)
  obtain ⟨nLog, hlog⟩ := Asym.eventually_log_ge_one
  refine ⟨supRad CI k κ, etaSeq k fl, max n₁ (max (max nD nL) (max nRad nLog)),
    supRad_tendsto k hk CI κ hκ, etaSeq_tendsto k fl hfl, ?_⟩
  intro G hGprior n hn₀ τ hτ₀ hτ₁ μ θs hdata
  have hn₁' : n₁ ≤ n := (le_max_left _ _).trans hn₀
  have hrest := (le_max_right _ _).trans hn₀
  have hnD' : nD ≤ n := (le_max_left _ _).trans ((le_max_left _ _).trans hrest)
  have hnL' : nL ≤ n := (le_max_right _ _).trans ((le_max_left _ _).trans hrest)
  have hnRad' : nRad ≤ n := (le_max_left _ _).trans ((le_max_right _ _).trans hrest)
  have hnLog' : nLog ≤ n := (le_max_right _ _).trans ((le_max_right _ _).trans hrest)
  have hkn : k + 1 < n := hnD.trans_le hnD'
  have hn : 0 < n := by omega
  have hn' : 0 < (n : ℝ) := by exact_mod_cast hn
  let x := (n : ℝ) * epsSq r n
  have hx : 0 < x := mul_pos hn' (Real.rpow_pos_of_pos hn' _)
  have hxr : x ≤ (n : ℝ) * rhoSq r n :=
    Asym.mul_epsSq_le_mul_rhoSq r n (by dsimp [r]; omega) (by omega) (hlog n hnLog')
  have (i : Fin n) : IsProbabilityMeasure (μ i) := hdata.prob i
  let Gn := G n
  have hGprob : IsProbabilityMeasure Gn := hGprior.prob n hkn
  have hGpos : Gn (Set.Iic 0) = 0 := hGprior.pos n hkn
  have hGwin : ENNReal.ofReal (Real.exp (-(B₁ * (n : ℝ) ^ (1 / (2 * k + 2 : ℝ))))) ≤
      Gn (window κ κ' k n) := hGprior.window n hn₁' hkn
  have hGsupp : Gn (Set.Ioo 0 (RandLam.ell κ k n)) = 0 := hGprior.support n hkn
  have hGae : ∀ᵐ lam ∂Gn, RandLam.ell κ k n ≤ lam := rj_ae_ge_ell hGpos hGsupp
  let P := Measure.pi μ
  obtain ⟨ΩE, hΩE_meas, hΩE_prob, hΩE_bound⟩ := hdenom n hnD' τ hτ₀ hτ₁ μ θs hdata Gn hGprob
  obtain ⟨_, ΩG, hΩG_meas, hΩG_prob, hΩG_bound⟩ := hloc n hnL' τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hρ, _, _, _, hR₁, hCE_rad, hR₂⟩ := hrad n hnRad'
  refine ⟨ΩE ∩ ΩG, hΩE_meas.inter hΩG_meas, ?_, ?_⟩
  · -- `P(Ωᶜ) ≤ C_Ω/x + 64/(f̲² n ρ_n²) ≤ (C_Ω + 64/f̲²) x⁻¹`
    have hEbound : P ΩEᶜ ≤ ENNReal.ofReal (CΩ * x⁻¹) := by
      simpa [P, x, r, div_eq_mul_inv] using hΩE_prob
    have hGbound : P ΩGᶜ ≤ ENNReal.ofReal (64 / fl ^ 2 * x⁻¹) := by
      apply hΩG_prob.trans
      apply ENNReal.ofReal_le_ofReal
      rw [← div_eq_mul_inv, div_div]
      apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
      simpa [mul_assoc] using mul_le_mul_of_nonneg_left hxr (sq_nonneg fl)
    rw [Asym.massRate_eq_inv k n hn]
    calc
      P (ΩE ∩ ΩG)ᶜ = P (ΩEᶜ ∪ ΩGᶜ) := by rw [Set.compl_inter]
      _ ≤ P ΩEᶜ + P ΩGᶜ := measure_union_le _ _
      _ ≤ ENNReal.ofReal (CΩ * x⁻¹) + ENNReal.ofReal (64 / fl ^ 2 * x⁻¹) :=
        add_le_add hEbound hGbound
      _ = ENNReal.ofReal ((CΩ + 64 / fl ^ 2) * ((n : ℝ) * epsSq (k + 1) n)⁻¹) := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity), add_mul]
  · -- the posterior bound on `Ω_E ∩ Ω_G`
    intro y hy
    let Aout : Set (Fin n → ℝ) := {θ | θ - θs ∉ Kn k n κ}
    have hD_le : denomBound k n CE ≤ ∫⁻ lam, Nmass r τ lam y θs Set.univ ∂Gn :=
      (rj_denomBound_le_window hn hGwin).trans (hΩE_bound y hy.1)
    have hD0 : denomBound k n CE ≠ 0 := by
      unfold denomBound
      have hp : 0 < (Real.sqrt n * Real.sqrt (epsSq r n) / 2) ^ r := by
        have heps : 0 < epsSq r n := Real.rpow_pos_of_pos hn' _
        positivity
      exact mul_ne_zero
        (mul_ne_zero (Metric.measure_ball_pos _ _ one_pos).ne' (ENNReal.ofReal_pos.mpr hp).ne')
        (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).ne'
    have hDtop : denomBound k n CE ≠ ∞ := by
      unfold denomBound
      exact ENNReal.mul_ne_top (ENNReal.mul_ne_top measure_ball_ne_top ENNReal.ofReal_ne_top)
        ENNReal.ofReal_ne_top
    obtain ⟨_, _, hAout_mix⟩ :=
      mixture_interface k n hkn τ hτ₀ hτ₁ Gn hGprob hGpos θs Aout (rj_measurableSet_Aout k n κ θs)
    let Q := ENNReal.ofReal (etaSeq k fl n)
    have hnum_out : ∫⁻ lam, Nmass r τ lam y θs Aout ∂Gn ≤ denomBound k n CE * Q := by
      let Lbound := Vr r * ENNReal.ofReal ((r.factorial : ℝ) *
        ((2 * Real.sqrt n * Real.sqrt (rhoSq r n) /
            (fl / 4 * n * rhoSq r n)) ^ r *
            Real.exp (-(fl / 4 * n * rhoSq r n) / 2) +
          (Real.sqrt n * Real.sqrt (rhoSq r n)) ^ r *
            Real.exp (-(n / 4 : ℝ))))
      calc
        ∫⁻ lam, Nmass r τ lam y θs Aout ∂Gn
          ≤ ∫⁻ _lam, Lbound ∂Gn := by
            apply lintegral_mono_ae
            filter_upwards [hGae] with lam hlam
            exact hΩG_bound y hy.2 lam hlam
        _ = Lbound := by rw [lintegral_const, measure_univ, mul_one]
        _ ≤ denomBound k n CE * Q := rj_local_ratio_bound hn hfl hρ hR₁ hCE_rad hR₂
    have hpost_Q : randPosterior τ 1 Gn k n y Aout ≤ Q := by
      rw [(hAout_mix y).2.2, div_eq_mul_inv]
      calc
        _ ≤ (denomBound k n CE * Q) * (denomBound k n CE)⁻¹ :=
          mul_le_mul' hnum_out (ENNReal.inv_le_inv.mpr hD_le)
        _ = Q := by
          rw [mul_comm _ (denomBound k n CE)⁻¹, ENNReal.inv_mul_cancel_left hD0 hDtop]
    exact (measure_mono (rj_supFarSet_subset hCI hκ hkn hInterp θs)).trans hpost_Q

end BQTF.RandLamJoint
