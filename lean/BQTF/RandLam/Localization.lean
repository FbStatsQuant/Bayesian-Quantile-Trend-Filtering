import BQTF.RandLam.Interfaces

/-!
# Random penalty: uniform localization (Lemma `pf:lem:local`)

Owner: Opus CP. Proves `LocalizationInterface`.

Part (a) and the bound `P(Ω_Gᶜ) ≤ 64/(f̲² n ρ_n²)` are the fixed-penalty `localization` with
`c = κ` (its `K_n` has `T_n = 4n^r/ℓ_n`). The new part: on `Ω_G`, for **every** `λ ≥ ℓ_n`,
the unnormalized mass `N_λ(θ − θ* ∉ K_n)` is bounded, using the base helpers `local_ray_bound`,
`local_mass_emp` and `local_mass_tv` of `BQTF/Localization.lean` via `open private`. The only
change from the fixed-penalty argument is in `A₂`: `TV(θ)/T_n = ℓ_n ‖Dθ‖₁/(4n) ≤ λ ‖Dθ‖₁/(4n)`
for `λ ≥ ℓ_n`.
The event is `Ω = (toMeasurable P Ω_Gᶜ)ᶜ ⊆ Ω_G`: measurable, with `P(Ωᶜ) = P(Ω_Gᶜ)`.
-/

open Filter MeasureTheory ProbabilityTheory

noncomputable section

namespace BQTF.RandLam

open BQTF
open private local_ray_bound local_mass_emp local_mass_tv from BQTF.Localization

/-- **Uniform localization** (Lemma `pf:lem:local`), interface `LocalizationInterface`.
On `Ω ⊆ Ω_G`, for **every** `λ ≥ ℓ_n = lamSeq κ k n`,
`N_λ(θ − θ* ∉ K_n) ≤ V_r r! {(2√n ρ_n/α)^r e^{−α/2} + (√n ρ_n)^r e^{−n/4}}`. -/
theorem localization_interface : LocalizationInterface := by
  intro k hk κ L fl fu Vb hκ hL hfl
  obtain ⟨n₂, hn₂, hloc⟩ := localization k hk κ L fl fu Vb hκ hL hfl 0
  obtain ⟨N, hN⟩ := eventually_atTop.mp (Asym.eventually_radial_bounds k hk κ fl Vb 0 hκ hfl)
  refine ⟨max n₂ N, hn₂.trans_le (le_max_left _ _), ?_⟩
  intro n hn τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hlocal, hprob, -⟩ := hloc n ((le_max_left _ _).trans hn) τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hρ, -, hV, hαn, -⟩ := hN n ((le_max_right _ _).trans hn)
  have hnr : k + 1 < n := hn₂.trans_le ((le_max_left _ _).trans hn)
  let P := Measure.pi μ
  let OG := OmegaG k n κ τ fl μ θs
  refine ⟨hlocal, (toMeasurable P OGᶜ)ᶜ, (measurableSet_toMeasurable _ _).compl, ?_, ?_⟩
  · rwa [compl_compl, measure_toMeasurable]
  · intro y hy lam hlamge
    have hy' : y ∈ OG := not_not.mp fun h => hy (subset_toMeasurable P OGᶜ h)
    let r := k + 1
    let ρ := Real.sqrt (rhoSq r n)
    let α := fl / 4 * n * rhoSq r n
    let T := Tn r n (ell κ k n)
    let A := {θ | θ - θs ∉ Kn k n κ}
    let u := diffOp r n
    have hn₀ : 0 < n := by omega
    have hlam₀ : 0 < ell κ k n := mul_pos hκ (Real.rpow_pos_of_pos (Nat.cast_pos.mpr hn₀) _)
    have hlam : 0 < lam := hlam₀.trans_le hlamge
    have hT : 0 < T := div_pos (by positivity) hlam₀
    have hα : 0 < α := mul_pos (by positivity) (Real.sqrt_pos.mp hρ)
    have hA := ((isClosed_Kset r n ρ T).measurableSet.preimage (measurable_id.sub_const θs)).compl
    have hE_m := ((continuous_empNorm n).measurable.comp (measurable_id.sub_const θs)).div_const ρ
    have hT_m := ((continuous_TVr r n).measurable.comp (measurable_id.sub_const θs)).div_const T
    have hRay (θ : Fin n → ℝ) (hθ : θ ∈ A) :=
      local_ray_bound hn₀ hL hfl ⟨hτ₀, hτ₁⟩ hdata hρ hT hlocal hy' (θ - θs) hθ
    have h₁ := local_mass_emp (τ := τ) hnr hlam hρ hα y θs
      (hA.inter (measurableSet_le hT_m hE_m)) fun θ hθ =>
        let ⟨htt, _, hLoss⟩ := hRay θ hθ.1
        ⟨(one_le_div hρ).mp (htt.trans_eq (max_eq_left (hθ.2 : _ ≤ _))).le, hLoss hθ.2⟩
    have hTruth : TVr r n θs / T ≤ 1 / 2 := by
      refine (div_le_div_of_nonneg_right
        (by simpa [r, TVr_eq_TV] using hdata.signal) hT.le).trans (le_trans ?_ hV)
      rw [show T = 4 / κ * Real.sqrt n from Asym.Tn_eq k n hn₀ κ hκ]
      exact le_of_eq (by field_simp)
    have h₂ := local_mass_tv (τ := τ) hnr hlam hρ hα.le hαn y θs
      (hA.inter (measurableSet_lt hE_m hT_m)) fun θ hθ => by
        obtain ⟨htt, hLoss, _⟩ := hRay θ hθ.1
        rw [max_eq_right hθ.2.le] at htt hLoss
        have hTri : TVr r n (θ - θs) ≤ TVr r n θ + TVr r n θs := by
          unfold TVr l1norm
          rw [← mul_add, diffOp_sub, ← Finset.sum_add_distrib]
          gcongr with i
          exact abs_sub (u θ i) (u θs i)
        have htheta : TVr r n θ / T ≤ lam * l1norm (u θ) / (4 * n) := by
          rw [show TVr r n θ / T = ell κ k n * l1norm (u θ) / (4 * n) by
            dsimp [T, Tn, TVr, r, u]
            rw [pow_succ]
            field_simp]
          unfold l1norm
          gcongr
        have htq : TVr r n (θ - θs) / T ≤ lam * l1norm (u θ) / (4 * n) + 1 / 2 :=
          (div_le_div_of_nonneg_right hTri hT.le).trans
            ((add_div _ _ _).trans_le (add_le_add htheta hTruth))
        have h1 : (1 / 2 : ℝ) < lam * l1norm (u θ) / (4 * n) := by linarith [htt.trans_le htq]
        exact ⟨(by ring : 2 * (n : ℝ) = 1 / 2 * (4 * n)).trans_lt
            ((lt_div_iff₀ (by positivity)).mp h1),
          (div_le_iff₀' hρ).mp (hθ.2.le.trans htq),
          (mul_le_mul_of_nonpos_left htq (neg_nonpos.2 hα.le)).trans hLoss⟩
    refine ((lintegral_mono_set fun θ hθ =>
        (le_or_gt (TVr r n (θ - θs) / T) (empNorm (θ - θs) / ρ)).imp (And.intro hθ)
          (And.intro hθ)).trans (lintegral_union_le _ _ _)).trans ((add_le_add h₁ h₂).trans_eq ?_)
    rw [← mul_add, ← ENNReal.ofReal_add (by positivity) (by positivity)]
    congr 2
    dsimp [α, ρ, r]
    ring

end BQTF.RandLam
