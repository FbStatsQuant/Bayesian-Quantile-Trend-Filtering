import BQTF.RandLamJoint.Interfaces
import BQTF.Joint.Transfer

/-!
# Marginal bound for the product random-penalty posterior

The product posterior bounds each coordinate event by its single-level posterior mass; this is
used in `Main.lean` both for the noncrossing constraint complement and for the transfer bound
(which also uses `mem_orderSet_of_near` from `BQTF.Joint.Transfer`).
-/

namespace BQTF.RandLamJoint

open MeasureTheory RandLam

/-- Marginal bound for `prodPosterior`: `Π^⊗(θ_j ∈ A ∣ y) ≤ Π_j(A ∣ y)` for every set `A`. -/
theorem prodPosterior_eval_le {k n J τ σ G y}
    [∀ l, IsProbabilityMeasure (randPosterior (τ l) (σ l) G k n y)] (j : Fin J) (A) :
    prodPosterior τ σ G k n y {Θ | Θ j ∈ A} ≤ randPosterior (τ j) (σ j) G k n y A :=
  let h := measurePreserving_eval (fun l => randPosterior (τ l) (σ l) G k n y) j
  h.map_eq ▸ Measure.le_map_apply h.measurable.aemeasurable A

end BQTF.RandLamJoint
