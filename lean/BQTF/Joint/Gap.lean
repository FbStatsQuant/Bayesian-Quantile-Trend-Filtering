import BQTF.CheckLoss

/-!
# Separation of the true curves (appendix, Lemma `pf:lem:gap`)

Owner: TBD (assigned at the Theorem 2 trigger).

Under Assumption B at neighbouring levels, the true curves are at least
`g₀ = min{L, gmin/f̄}` apart at every index, where `gmin` is a lower bound on the spacing
(docs D6; the paper uses the smallest spacing itself, which gives a larger `g₀`).

Spec does not assume `0 < f̄`. Following PLAN §5.5 note (a), `f̄ ≥ f̲ > 0` is derived from
Assumptions A and B (`fl_le_fu_of_dataHyp`), not added as a hypothesis. The one-coordinate core
`quantile_gap` needs no sign condition on `f̄` at all (if `f̄ ≤ 0`, B forces `F` to be flat near
`q₁`, so `q₂ − q₁ > L`).

Nonvacuity: all `μ_i` uniform on `[0,1]`, `θ*_{ij} = τ_j` (constant curves, `TV = 0 ≤ V̄ = 0`),
`τ = (1/4, 3/4)`, `gmin = 1/2`, `f̲ = f̄ = 1`, `L = 1/4`: `DataHyp` holds at both levels for every
`n`, and the conclusion `τ_1 + min{1/4, 1/2} ≤ τ_2` is true.
-/

open MeasureTheory ProbabilityTheory

noncomputable section

namespace BQTF

/-- The separation `g₀ = min{L, gmin/f̄}` (Lemma `pf:lem:gap`, with `gmin` in place of
`min_j(τ_{j+1} − τ_j)`). -/
def gapConst (L gmin fu : ℝ) : ℝ := min L (gmin / fu)

/-- `g₀ > 0` when `L, gmin, f̄ > 0`. -/
theorem gapConst_pos {L gmin fu : ℝ} (hL : 0 < L) (hg : 0 < gmin) (hfu : 0 < fu) :
    0 < gapConst L gmin fu :=
  lt_min hL (div_pos hg hfu)

/-- PLAN §5.5 note (a): under `DataHyp` with `L > 0` and `n ≥ 1`, `f̲ ≤ f̄` (apply A and B at
`t = L` at one coordinate). With `0 < f̲` this gives `0 < f̄`. -/
theorem fl_le_fu_of_dataHyp {k n : ℕ} (hn : 1 ≤ n) {τ : ℝ} {μ : Fin n → Measure ℝ}
    {θs : Fin n → ℝ} {L fl fu Vb : ℝ} (hL : 0 < L) (h : DataHyp k n τ μ θs L fl fu Vb) :
    fl ≤ fu := by
  sorry

/-- Lemma `pf:lem:gap`, one coordinate: if `q₁` is a `τ₁`-quantile and `q₂` a `τ₂`-quantile of
the probability law `ν`, `τ₁ < τ₂`, and Assumption B holds at `q₁` with `(L, f̄)`, then
`q₂ − q₁ ≥ min{L, (τ₂ − τ₁)/f̄}`. -/
theorem quantile_gap {ν : Measure ℝ} [IsProbabilityMeasure ν] {τ₁ τ₂ q₁ q₂ L fu : ℝ}
    (hL : 0 < L) (hτ : τ₁ < τ₂) (h₁ : IsQuantile ν τ₁ q₁) (h₂ : IsQuantile ν τ₂ q₂)
    (hB : AssB1 ν q₁ L fu) :
    q₁ + min L ((τ₂ - τ₁) / fu) ≤ q₂ := by
  sorry

/-- Lemma `pf:lem:gap`: under `DataHyp` at every level of a grid with spacing `≥ gmin`,
`θ*_{i,j+1} − θ*_{ij} ≥ g₀ = min{L, gmin/f̄}` for all `n`, all `i` and all consecutive levels. -/
theorem level_gap {k n J : ℕ} {τ : Fin J → ℝ} {gmin : ℝ} (hτ : LevelGrid J τ gmin)
    {μ : Fin n → Measure ℝ} {θs : Fin J → Fin n → ℝ} {L fl fu Vb : ℝ} (hL : 0 < L)
    (hfl : 0 < fl) (h : ∀ j, DataHyp k n (τ j) μ (θs j) L fl fu Vb)
    (i : Fin n) (j : ℕ) (hj : j + 1 < J) :
    θs ⟨j, by omega⟩ i + gapConst L gmin fu ≤ θs ⟨j + 1, hj⟩ i := by
  sorry

end BQTF
