import BQTF.Localization

/-!
# Supremum-norm concentration (appendix, Lemma `pf:lem:sup`)

Owner: TBD (assigned at the Theorem 2 trigger).

One level, `σ = 1`, in the setting of Theorem `thm:main`:
`s_n = C_I{ρ_n + (ρ_n^{2r−2} T_n)^{1/(2r−1)}}` and `η_n = r!{e^{−f̲ n ρ_n²/16} + e^{−n/8}}`, with
`r = k + 1`, `ρ_n = √(rhoSq r n)`, `T_n = Tn r n λ`, `λ = c n^{(2k+1)/2}`, and `C_I` the constant of
`interp` (depending on `r` only). Then `s_n → 0`, `η_n → 0`, and for `n ≥ n₂` there is an event
`Ω` (the paper's `Ω_E ∩ Ω_G`) with `Π_λ(‖θ − θ*‖_∞ > s_n ∣ y) ≤ η_n` on `Ω` and
`P(Ωᶜ) ≤ (5/4 + 64/f̲²) n^{−1/(2r)}`.

`s_n` is not monotone in `n` (Theory, PLAN §5.5 item 5), so thresholds on it are stated as
eventual conditions (`∀ᶠ n in atTop`), never as checks at one `n`.

`Ω` is existential and not asserted measurable: the paper never uses measurability of
`Ω_E ∩ Ω_G`, and the assembly (`Joint/Transfer`) uses a measurable hull, as `Main` does.

Nonvacuity: `k = 1`, `c = 1`, `L = 1/4`, `f̲ = f̄ = 1`, `V̄ = 0`, `τ = 1/2`, all `μ_i` uniform on
`[0,1]` and `θ* ≡ 1/2` satisfy `DataHyp` for every `n`.
-/

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal Topology

noncomputable section

namespace BQTF

/-- The sup-norm radius `s_n = C_I{ρ_n + (ρ_n^{2r−2} T_n)^{1/(2r−1)}}` with `r = k + 1`
(so `2r − 2 = 2k`, `2r − 1 = 2k + 1`), `ρ_n = √(rhoSq r n)`, `T_n = Tn r n (lamSeq c k n)`.
Depends only on `(C_I, c, k)`, hence on `(c, r)` once `C_I = C_I(r)` is fixed. -/
def supRad (CI : ℝ) (k : ℕ) (c : ℝ) (n : ℕ) : ℝ :=
  CI * (Real.sqrt (rhoSq (k + 1) n) +
    (Real.sqrt (rhoSq (k + 1) n) ^ (2 * k) * Tn (k + 1) n (lamSeq c k n)) ^
      ((1 : ℝ) / (2 * k + 1)))

/-- `η_n = r!{e^{−f̲ n ρ_n²/16} + e^{−n/8}}` with `r = k + 1` (the bound of `localization`(b)).
Depends only on `(f̲, r)`. -/
def etaSeq (k : ℕ) (fl : ℝ) (n : ℕ) : ℝ :=
  Nat.factorial (k + 1) *
    (Real.exp (-(fl * n * rhoSq (k + 1) n / 16)) + Real.exp (-(n / 8 : ℝ)))

/-- Lemma `pf:lem:sup`: `s_n → 0` (for `r ≥ 2`, i.e. `k ≥ 1`; any fixed `C_I`). -/
theorem supRad_tendsto (k : ℕ) (hk : 1 ≤ k) (CI c : ℝ) (hc : 0 < c) :
    Tendsto (fun n => supRad CI k c n) atTop (𝓝 0) := by
  sorry

/-- Lemma `pf:lem:sup`: `η_n → 0`. -/
theorem etaSeq_tendsto (k : ℕ) (fl : ℝ) (hfl : 0 < fl) :
    Tendsto (fun n => etaSeq k fl n) atTop (𝓝 0) := by
  sorry

/-- Eventual form of `s_n → 0`: `s_n ≤ g` for all large `n` (PLAN §5.5 item 5). -/
theorem eventually_supRad_le (k : ℕ) (hk : 1 ≤ k) (CI c : ℝ) (hc : 0 < c) (g : ℝ)
    (hg : 0 < g) : ∀ᶠ n in atTop, supRad CI k c n ≤ g := by
  sorry

/-- Eventual form of `η_n → 0`: `η_n ≤ e` for all large `n`. -/
theorem eventually_etaSeq_le (k : ℕ) (fl : ℝ) (hfl : 0 < fl) (e : ℝ) (he : 0 < e) :
    ∀ᶠ n in atTop, etaSeq k fl n ≤ e := by
  sorry

/-- Lemma `pf:lem:sup` (`σ = 1`). There is `C_I > 0` depending only on `k` (from `interp`) such
that for all constants `c, L, f̲ > 0`, `f̄`, `V̄` there is `n₂ > k + 1` with: for every `n ≥ n₂`,
every `τ ∈ (0,1)` and every law and target satisfying `DataHyp`, some event `Ω` (in the proof,
`Ω_E ∩ Ω_G`) satisfies
* `Π_λ(θ : ‖θ − θ*‖_∞ > s_n ∣ y) ≤ η_n` for every `y ∈ Ω`, and
* `P(Ωᶜ) ≤ (5/4 + 64/f̲²) n^{−1/(2r)}`.
`‖·‖_∞ > s` is written coordinatewise as `∃ i, s < |θ_i − θ*_i|`.

This is the existential consequence of Lemma `pf:lem:sup`. The proof can exhibit
`Ω_E ∩ Ω_G`. Callers receive an existential witness. (So neither the bound on the paper's
particular event nor the identity of `C_I` with a separately chosen `interp` witness can be
recovered from this statement alone; J5–J7 need only the existential version.) -/
theorem supNorm_concentration (k : ℕ) (hk : 1 ≤ k) :
    ∃ CI : ℝ, 0 < CI ∧ ∀ (c L fl fu Vb : ℝ), 0 < c → 0 < L → 0 < fl →
      ∃ n₂ : ℕ, k + 1 < n₂ ∧ ∀ n, n₂ ≤ n → ∀ τ : ℝ, 0 < τ → τ < 1 →
        ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
          ∃ Ω : Set (Fin n → ℝ),
            (∀ y ∈ Ω, posterior τ 1 (lamSeq c k n) k n y
                {θ | ∃ i, supRad CI k c n < |θ i - θs i|} ≤ ENNReal.ofReal (etaSeq k fl n)) ∧
            Measure.pi μ Ωᶜ ≤ ENNReal.ofReal ((5 / 4 + 64 / fl ^ 2) * massRate k n) := by
  sorry

end BQTF
