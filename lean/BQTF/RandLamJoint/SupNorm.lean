import BQTF.RandLamJoint.Interfaces
import BQTF.RandLam.Denominator
import BQTF.RandLam.Localization
import BQTF.RandLam.Main
import BQTF.RandLam.Reduction
import BQTF.Joint.SupNorm

/-!
# Joint levels, random penalties: supremum-norm concentration at each level

Proves `sup_norm`, in two steps: Lemma `pf:lem:sup` at `σ₀ = 1`, applied to the rescaled problem
of level `l`, then the reduction of Appendix A.3 back to the scale `σ` (Appendix A.12, "The
rescaled problems" and "The supremum norm at each level", eq. `pf:eq:sup-l`).

**Step 1: Lemma `pf:lem:sup` at `σ₀ = 1`.** One level, `σ = 1`, penalty prior `G_n` with (Λ0),
(Λ1) and the support condition. With
`s_n = supRad C_I k κ n = C_I{ρ_n + (ρ_n^{2r−2} T_n)^{1/(2r−1)}}` (`T_n = Tn r n ℓ_n`, `C_I` from
`interp`) and `η_n = etaSeq k f̲ n = r!{e^{−f̲ n ρ_n²/16} + e^{−n/8}}` (the fixed-penalty
sequences of `BQTF/Joint/SupNorm.lean`, with `c = κ`), on the event `Ω = Ω_E ∩ Ω_G`:

* `Π(θ − θ* ∉ K_n ∣ y) ≤ η_n` and `P(Ωᶜ) ≤ (C_Ω + 64/f̲²) n^{−1/(2k+2)}`: this is the step "mass
  outside `K_n`" of the proof of Theorem 1 (eqs. `pf:eq:den` and `pf:eq:out`), the lemma
  `RandLam.outKn_posterior_bound` of `RandLam/Main.lean`, which the paper's proof of Lemma
  `pf:lem:sup` cites in the same way;
* `{‖θ − θ*‖_∞ > s_n} ⊆ {θ − θ* ∉ K_n}` by `interp`.

Step 1 is applied with the rescaled constants `(σ * κ, σ * κ', B₁, L / σ, σ * fl, σ * fu, Vb / σ)`.

**Step 2: the rescaled problem.**

* By `BQTF.RandLam.randPosterior_map_inv_smul`, the law of `θ/σ` under the `σ`-posterior with
  penalty prior `G` is the unit-scale posterior at data `y/σ` with penalty prior `G.map (σ * ·)`.
* By `BQTF.RandLam.PriorConditions.scale`, the rescaled priors satisfy `PriorConditions` with
  constants `(σ * κ, σ * κ', B₁, n₁)`.
* By `BQTF.DataHyp.scale` and `BQTF.pi_scaleData`, the rescaled data `y/σ` satisfy `DataHyp` with
  constants `(L / σ, σ * fl, σ * fu, Vb / σ)` at target `σ⁻¹ • θs`.
* Since `‖θ - θs‖_∞ > σ * s` iff `‖θ/σ - θs/σ‖_∞ > s`, we take `s_σ n = σ * s_unit n → 0`,
  keeping `η` and `c`.
-/

open MeasureTheory Filter Topology

noncomputable section

namespace BQTF.RandLamJoint

open RandLam

/-- **Supremum-norm concentration at the scale `σ > 0`** (Lemma `pf:lem:sup` at `σ = 1`; the
rescaled problem of level `l`, eq. `pf:eq:sup-l`, at `σ = σ_{0l}`): there is `c > 0` such that for
every `n₁` there are sequences `s_n → 0`, `η_n → 0` and a threshold `N` such that, for every prior
sequence with `PriorConditions … n₁`, every `n ≥ N`, level `τ`, law and target with `DataHyp`, there
is a measurable event `Ω` with `P(Ωᶜ) ≤ c n^{−1/(2k+2)}` on which `Π(‖θ − θ*‖_∞ > s_n ∣ y) ≤ η_n`,
for the posterior at the scale `σ`. The sequences may depend on `σ` and on the constants, and not
on the level, the law or the prior.

Here `c = C_Ω + 64/(σ f̲)²`, `s_n = σ · supRad C_I k (σ κ) n`, `η_n = etaSeq k (σ f̲) n` and
`Ω = {y : y/σ ∈ Ω_E ∩ Ω_G}`, with `Ω_E ∩ Ω_G` the event of Step 1 for the rescaled problem. -/
theorem sup_norm {σ : ℝ} (hσ : 0 < σ) (k : ℕ) (hk : 1 ≤ k) (κ κ' B₁ L fl fu Vb : ℝ)
    (hκ : 0 < κ) (hκκ' : κ ≤ κ') (hB₁ : 0 ≤ B₁) (hL : 0 < L) (hfl : 0 < fl) :
    ∃ c : ℝ, 0 < c ∧ ∀ n₁ : ℕ, ∃ (s η : ℕ → ℝ) (N : ℕ),
      Tendsto s atTop (𝓝 0) ∧ Tendsto η atTop (𝓝 0) ∧
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, N ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
              Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (c * massRate k n) ∧
              ∀ y ∈ Ω, randPosterior τ σ (G n) k n y (supFarSet θs (s n)) ≤
                ENNReal.ofReal (η n) := by
  have hσκ : 0 < σ * κ := mul_pos hσ hκ
  -- Step 1 (Lemma `pf:lem:sup` at `σ₀ = 1`) for the rescaled constants: mass outside `K_n`.
  obtain ⟨_, c, _, hc, hout⟩ := outKn_posterior_bound mixture_interface denominator_interface
    localization_interface k hk (σ * κ) (σ * κ') B₁ (L / σ) (σ * fl) (σ * fu) (Vb / σ) hσκ
    (by gcongr) hB₁ (by positivity) (by positivity)
  obtain ⟨CI, _, hInterp⟩ := interp (k + 1) (by omega)
  refine ⟨c, hc, fun n₁ => ?_⟩
  obtain ⟨N, hN⟩ := hout n₁
  refine ⟨fun n => σ * supRad CI k (σ * κ) n, etaSeq k (σ * fl), N,
    by simpa using (supRad_tendsto k hk CI _ hσκ).const_mul σ, etaSeq_tendsto k _ (by positivity),
    ?_⟩
  intro G hG n hn₀ τ hτ₀ hτ₁ μ θs hdata
  -- Step 2: the rescaled prior and data satisfy the hypotheses of Step 1.
  obtain ⟨hkn, _, Ω, hΩm, hΩP, hΩ⟩ := hN _ (hG.scale hσ) n hn₀ τ hτ₀ hτ₁ _ _ (hdata.scale hσ)
  have hn : 0 < n := by omega
  -- Step 1, interpolation: `{‖θ − t‖_∞ > s_n} ⊆ {θ − t ∉ K_n}`.
  have hsub (t : Fin n → ℝ) :
      supFarSet t (supRad CI k (σ * κ) n) ⊆ {θ | θ - t ∉ Kn k n (σ * κ)} := by
    rintro θ ⟨i, hi⟩ ⟨h1, h2⟩
    have := empNorm_nonneg (θ - t)
    have := TVr_nonneg (r := k + 1) (θ - t)
    refine not_lt_of_ge ((hInterp n hkn (θ - t) i).trans ?_) hi
    unfold supRad
    rw [Real.mul_rpow (by positivity) (le_trans (by positivity) (Asym.Tn_eq k n hn _ hσκ).ge),
      ← Real.rpow_natCast (Real.sqrt _), ← Real.rpow_mul (Real.sqrt_nonneg _), mul_one_div]
    push_cast
    rw [show 2 * ((k : ℝ) + 1) - 2 = 2 * k by ring,
      show 2 * ((k : ℝ) + 1) - 1 = 2 * k + 1 by ring]
    gcongr
  -- Step 2: `‖θ - θs‖_∞ > σ * s` iff `‖θ/σ - θs/σ‖_∞ > s`, and the pull-back along `θ ↦ θ/σ`.
  have htail (s : ℝ) : (σ⁻¹ • ·) ⁻¹' supFarSet (σ⁻¹ • θs) s = supFarSet θs (σ * s) := by
    ext θ
    simp [supFarSet, ← mul_sub, abs_mul, abs_of_pos hσ, lt_inv_mul_iff₀ hσ]
  have he := measurableEmbedding_const_smul₀ (α := Fin n → ℝ) (inv_ne_zero hσ.ne')
  refine ⟨(σ⁻¹ • ·) ⁻¹' Ω, he.measurable hΩm, ?_, fun y hy => ?_⟩
  · rwa [← Set.preimage_compl, ← he.map_apply, pi_scaleData σ hdata.prob,
      Asym.massRate_eq_inv k n hn]
  rw [← htail, ← he.map_apply, randPosterior_map_inv_smul τ hσ (G n) k n y]
  exact (measure_mono (hsub _)).trans (hΩ _ hy).2

end BQTF.RandLamJoint
