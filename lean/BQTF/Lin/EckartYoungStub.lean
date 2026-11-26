import Mathlib

/-!
# Temporary staging stub for `BQTF.Lin.eckartYoung_tail`

Temporary staging file used while CP-Opus3 proves `BQTF.Lin.eckartYoung_tail` in
`BQTF/Lin/EckartYoung.lean`. Once `BQTF/Lin/EckartYoung.lean` lands, replace
`import BQTF.Lin.EckartYoungStub` with `import BQTF.Lin.EckartYoung` and remove this file.
-/

noncomputable section

namespace BQTF.Lin

/-- Frozen statement of the Eckart–Young Frobenius tail bound (being proved by CP-Opus3 in
`BQTF/Lin/EckartYoung.lean`). -/
theorem eckartYoung_tail {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [FiniteDimensional ℝ F] {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι ℝ E)
    (T H : E →ₗ[ℝ] F) (J : ℕ) (hH : Module.finrank ℝ (LinearMap.range H) ≤ J) :
    ∑ q ∈ Finset.Ico J (Module.finrank ℝ E), T.singularValues q ^ 2 ≤
      ∑ i, ‖(T - H) (b i)‖ ^ 2 := by
  sorry

end BQTF.Lin
