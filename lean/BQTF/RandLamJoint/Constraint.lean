import BQTF.RandLamJoint.Interfaces
import BQTF.Joint.Transfer

/-!
# The noncrossing constraint for random-penalty posteriors

The gap between adjacent true curves gives containment of the constraint complement in the union
of the levelwise tail events. The product posterior bounds each levelwise event by its
single-level posterior mass.
-/

open MeasureTheory

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- Marginal bound for `prodPosterior`: `Π^⊗(θ_j ∈ A ∣ y) ≤ Π_j(A ∣ y)` for every set `A`. -/
theorem prodPosterior_eval_le {k n J : ℕ} {τ σ : Fin J → ℝ} {G : Measure ℝ} {y : Fin n → ℝ}
    [∀ l, IsProbabilityMeasure (randPosterior (τ l) (σ l) G k n y)]
    (j : Fin J) (A : Set (Fin n → ℝ)) :
    prodPosterior τ σ G k n y {Θ | Θ j ∈ A} ≤ randPosterior (τ j) (σ j) G k n y A := by
  have hmp := measurePreserving_eval (fun l => randPosterior (τ l) (σ l) G k n y) j
  exact hmp.map_eq ▸ Measure.le_map_apply hmp.measurable.aemeasurable A

/-- The product posterior's crossing probability is bounded by the sum of its levelwise
supremum-norm tail probabilities (Appendix A.12, eq. `pf:eq:Cc`). -/
theorem prodPosterior_compl_orderSet_le {k n J : ℕ} {τ : Fin J → ℝ} {gmin : ℝ}
    (hτ : LevelGrid J τ gmin) {σ : Fin J → ℝ} {G : Measure ℝ} {μ : Fin n → Measure ℝ}
    {θs : Fin J → Fin n → ℝ} {L fl fu Vb : ℝ} (hL : 0 < L) (hfl : 0 < fl)
    (hData : ∀ j, DataHyp k n (τ j) μ (θs j) L fl fu Vb) (y : Fin n → ℝ)
    [∀ l, IsProbabilityMeasure (randPosterior (τ l) (σ l) G k n y)]
    (s : Fin J → ℝ) (hs : ∀ l, s l ≤ gapConst L gmin fu / 2) :
    prodPosterior τ σ G k n y (orderSet J n)ᶜ
      ≤ ∑ l, randPosterior (τ l) (σ l) G k n y (supFarSet (θs l) (s l)) := by
  refine (Finset.sum_le_sum fun l _ => prodPosterior_eval_le l _).trans'
    ((measure_iUnion_fintype_le _ _).trans' (measure_mono ?_))
  exact Set.compl_subset_comm.mp fun Θ hΘ => mem_orderSet_of_near hτ hL hfl hData Θ fun l i =>
    (not_lt.mp fun h => hΘ (Set.mem_iUnion.mpr ⟨l, i, h⟩)).trans (hs l)

end BQTF.RandLamJoint
