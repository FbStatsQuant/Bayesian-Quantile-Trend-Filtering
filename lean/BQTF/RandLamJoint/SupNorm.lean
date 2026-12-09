import BQTF.RandLamJoint.Interfaces
import BQTF.RandLam.Mixture
import BQTF.RandLam.Denominator
import BQTF.RandLam.Localization
import BQTF.RandLam.Main
import BQTF.Joint.SupNorm

/-!
# Joint levels, random penalties: supremum-norm concentration at `σ₀ = 1` (Lemma `pf:lem:sup`)

Proves `sup_norm_unit : SupNormAt 1`.

One level, `σ = 1`, penalty prior `G_n` with (Λ0), (Λ1) and the support condition. With
`s_n = supRad C_I k κ n = C_I{ρ_n + (ρ_n^{2r−2} T_n)^{1/(2r−1)}}` (`T_n = Tn r n ℓ_n`, `C_I` from
`interp`) and `η_n = etaSeq k f̲ n = r!{e^{−f̲ n ρ_n²/16} + e^{−n/8}}` (the fixed-penalty sequences
of `BQTF/Joint/SupNorm.lean`, with `c = κ`), on the event `Ω = Ω_E ∩ Ω_G`:

* `Π(θ − θ* ∉ K_n ∣ y) ≤ η_n` and `P(Ωᶜ) ≤ (C_Ω + 64/f̲²) n^{−1/(2k+2)}`: this is the step "mass
  outside `K_n`" of the proof of Theorem 1 (eqs. `pf:eq:den` and `pf:eq:out`), the lemma
  `RandLam.outKn_posterior_bound` of `RandLam/Main.lean`, which the paper's proof of Lemma
  `pf:lem:sup` cites in the same way;
* `{‖θ − θ*‖_∞ > s_n} ⊆ {θ − θ* ∉ K_n}` by `interp`.
-/

open MeasureTheory Filter

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- **Lemma `pf:lem:sup` at `σ₀ = 1`, random penalty**: `SupNormAt 1`, with
`c = C_Ω + 64/f̲²`, `s_n = supRad C_I k κ n`, `η_n = etaSeq k f̲ n`, and `Ω = Ω_E ∩ Ω_G`. -/
theorem sup_norm_unit : SupNormAt 1 := by
  intro k hk κ κ' B₁ L fl fu Vb hκ hκ' hB₁ hL hfl
  obtain ⟨_, c, _, hc, hout⟩ := outKn_posterior_bound mixture_interface denominator_interface
    localization_interface k hk κ κ' B₁ L fl fu Vb hκ hκ' hB₁ hL hfl
  obtain ⟨CI, hCI, hInterp⟩ := interp (k + 1) (by omega)
  refine ⟨c, hc, fun n₁ => ?_⟩
  obtain ⟨N, hN⟩ := hout n₁
  refine ⟨supRad CI k κ, etaSeq k fl, N, supRad_tendsto k hk CI κ hκ, etaSeq_tendsto k fl hfl, ?_⟩
  intro G hG n hn₀ τ hτ₀ hτ₁ μ θs hdata
  obtain ⟨hkn, _, Ω, hΩm, hΩP, hΩ⟩ := hN G hG n hn₀ τ hτ₀ hτ₁ μ θs hdata
  have hn : 0 < n := by omega
  have hsub : supFarSet θs (supRad CI k κ n) ⊆ {θ | θ - θs ∉ Kn k n κ} := by
    rintro θ ⟨i, hi⟩ ⟨h1, h2⟩
    have := empNorm_nonneg (θ - θs)
    have := TVr_nonneg (r := k + 1) (θ - θs)
    refine not_lt_of_ge ((hInterp n hkn (θ - θs) i).trans ?_) hi
    unfold supRad
    rw [Real.mul_rpow (by positivity) (le_trans (by positivity) (Asym.Tn_eq k n hn κ hκ).ge),
      ← Real.rpow_natCast (Real.sqrt _), ← Real.rpow_mul (Real.sqrt_nonneg _), mul_one_div]
    push_cast
    rw [show 2 * ((k : ℝ) + 1) - 2 = 2 * k by ring,
      show 2 * ((k : ℝ) + 1) - 1 = 2 * k + 1 by ring]
    gcongr
  exact ⟨Ω, hΩm, by rwa [Asym.massRate_eq_inv k n hn],
    fun y hy => (measure_mono hsub).trans (hΩ y hy).2⟩

end BQTF.RandLamJoint
