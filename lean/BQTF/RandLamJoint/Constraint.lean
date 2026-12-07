import BQTF.RandLamJoint.Interfaces
import BQTF.RandLam.Mixture
import BQTF.Joint.Transfer

/-!
# The noncrossing constraint for random-penalty posteriors

The gap between adjacent true curves gives containment of the constraint complement in the union
of the levelwise tail events. The product posterior gives each such event its single-level mass.
-/

open MeasureTheory

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

private lemma measurableSet_supFarSet {n : ℕ} (θs : Fin n → ℝ) (s : ℝ) :
    MeasurableSet (supFarSet θs s) := by
  have heq : supFarSet θs s = ⋃ i : Fin n, {θ : Fin n → ℝ | s < |θ i - θs i|} := by
    ext θ
    simp [supFarSet]
  rw [heq]
  exact MeasurableSet.iUnion fun i =>
    measurableSet_lt measurable_const (((measurable_pi_apply i).sub measurable_const).abs)

/-- The product posterior's crossing probability is bounded by the sum of its levelwise
supremum-norm tail bounds (Appendix A.12, eq. `pf:eq:Cc`). -/
theorem constraint_interface : ConstraintInterface := by
  intro k n J hn τ gmin hτ σ hσ G hGp hG μ θs L fl fu Vb hL hfl hData y s η hs hη
  have hprob : ∀ l, IsProbabilityMeasure (randPosterior (τ l) (σ l) G k n y) :=
    fun l => (posterior_proper k n hn (τ l) (σ l) (hτ.mem l).1 (hτ.mem l).2
      (hσ l) G hGp hG y).2.2
  let tail (l : Fin J) : Set (Fin J → Fin n → ℝ) := {Θ | Θ l ∈ supFarSet (θs l) (s l)}
  have hsubset : (orderSet J n)ᶜ ⊆ ⋃ l, tail l := by
    intro Θ hΘ
    by_contra hOutside
    apply hΘ
    refine BQTF.mem_orderSet_of_near hτ hL hfl hData Θ fun l i => ?_
    have hcoord : |Θ l i - θs l i| ≤ s l := by
      apply le_of_not_gt
      intro hFar
      exact hOutside (Set.mem_iUnion.mpr ⟨l, ⟨i, hFar⟩⟩)
    exact hcoord.trans (hs l)
  calc
    prodPosterior τ σ G k n y (orderSet J n)ᶜ
        ≤ prodPosterior τ σ G k n y (⋃ l, tail l) := measure_mono hsubset
    _ ≤ ∑ l, prodPosterior τ σ G k n y (tail l) := measure_iUnion_fintype_le _ _
    _ ≤ ∑ l, ENNReal.ofReal (η l) := by
      refine Finset.sum_le_sum fun l _ => ?_
      have hMarginal : prodPosterior τ σ G k n y (tail l) =
          randPosterior (τ l) (σ l) G k n y (supFarSet (θs l) (s l)) :=
        (measurePreserving_eval (fun j => randPosterior (τ j) (σ j) G k n y) l).measure_preimage
          (measurableSet_supFarSet (θs l) (s l)).nullMeasurableSet
      exact hMarginal.trans_le (hη l)

end BQTF.RandLamJoint
