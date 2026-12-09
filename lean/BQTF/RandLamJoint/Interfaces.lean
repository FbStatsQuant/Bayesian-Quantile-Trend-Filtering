import BQTF.RandLamJoint.Spec

/-!
# Joint levels, random penalties: shared definitions for the proof of Theorem 2

Definitions used by more than one module of the proof of Theorem 2. They are internal to the proof
and are not paper statements; the paper statements are in `Spec.lean`.

| Result                                        | Proved in                      | Paper (Appendix A.12)          |
|-----------------------------------------------|--------------------------------|--------------------------------|
| `joint_posterior_form`, `joint_posterior_proper` (Spec) | `RandLamJoint/Posterior.lean` | eq. `pf:eq:tonelli`, Prop. `proper`(a) |
| `measurable_randJointPosterior`, `randJointPosterior_eq_cond` | `RandLamJoint/Product.lean` | Lemma `tp`, Prop. `proper`(b) |
| `sup_norm_unit : SupNormAt 1`                 | `RandLamJoint/SupNorm.lean`    | Lemma `sup` (at `σ₀ = 1`)      |
| `sup_norm : 0 < σ → SupNormAt σ`              | `RandLamJoint/SupNormScale.lean` | rescaled problem of level `l`, eq. `pf:eq:sup-l` |
| `prodPosterior_compl_orderSet_le`             | `RandLamJoint/Constraint.lean` | Lemma `gap`, "The constraint", eq. `pf:eq:Cc` |
| `rand_joint_theorem : RandJointStatement` (Spec) | `RandLamJoint/Main.lean`, from the results above and `RandLam.rand_main_theorem` | Lemma `cond`, proof of Theorem 2 |

The fixed-penalty analogues are in `BQTF/Joint/` (`Product`, `Conditioning`, `Gap`, `SupNorm`,
`SupNormScale`, `Transfer`, `Main`).
-/

open MeasureTheory ProbabilityTheory Finset Filter Topology
open scoped ENNReal

noncomputable section

namespace BQTF.RandLamJoint

open BQTF BQTF.RandLam

/-- The product `Π^⊗(· ∣ y) = Π_1(· ∣ y) ⊗ ⋯ ⊗ Π_J(· ∣ y)` of the single-level random-penalty
posteriors (Appendix A.1, "Several quantile levels"). -/
def prodPosterior {J : ℕ} (τ σ : Fin J → ℝ) (G : Measure ℝ) (k n : ℕ) (y : Fin n → ℝ) :
    Measure (Fin J → Fin n → ℝ) :=
  Measure.pi fun j => randPosterior (τ j) (σ j) G k n y

/-- The event `{θ : ‖θ − θ*‖_∞ > s}`. -/
def supFarSet {n : ℕ} (θs : Fin n → ℝ) (s : ℝ) : Set (Fin n → ℝ) := {θ | ∃ i, s < |θ i - θs i|}

/-- **Supremum-norm concentration at the scale `σ`** (Lemma `pf:lem:sup` at `σ = 1`; the rescaled
problem of level `l`, eq. `pf:eq:sup-l`, at `σ = σ_{0l}`): there is `c > 0` such that for every `n₁`
there are sequences `s_n → 0`, `η_n → 0` and a threshold `N` such that, for every prior sequence
with `PriorConditions … n₁`, every `n ≥ N`, level `τ`, law and target with `DataHyp`, there is a
measurable event `Ω` with `P(Ωᶜ) ≤ c n^{−1/(2k+2)}` on which
`Π(‖θ − θ*‖_∞ > s_n ∣ y) ≤ η_n`, for the posterior at the scale `σ`. The sequences may depend on
`σ` and on the constants, and not on the level, the law or the prior. -/
def SupNormAt (σ : ℝ) : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (κ κ' B₁ L fl fu Vb : ℝ),
    0 < κ → κ ≤ κ' → 0 ≤ B₁ → 0 < L → 0 < fl →
    ∃ c : ℝ, 0 < c ∧ ∀ n₁ : ℕ, ∃ (s η : ℕ → ℝ) (N : ℕ),
      Tendsto s atTop (𝓝 0) ∧ Tendsto η atTop (𝓝 0) ∧
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, N ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
              Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (c * massRate k n) ∧
              ∀ y ∈ Ω, randPosterior τ σ (G n) k n y (supFarSet θs (s n)) ≤ ENNReal.ofReal (η n)

end BQTF.RandLamJoint
