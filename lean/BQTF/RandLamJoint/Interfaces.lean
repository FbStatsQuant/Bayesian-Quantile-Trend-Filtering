import BQTF.RandLamJoint.Spec
import BQTF.Joint.Gap

/-!
# Joint levels, random penalties: interface statements between prover modules (statements only)

Owner: LD (Lean head). Internal proof interfaces, not paper statements; they let the modules of
Theorem 2 be proved in parallel. If an interface is false or unprovable as stated, the owner
reports to LD; LD changes the interface, never a Spec statement.

| Interface / target          | Proved in                          | Paper (Appendix A.12)          |
|-----------------------------|------------------------------------|--------------------------------|
| `ProductInterface`          | `RandLamJoint/Product.lean`        | Lemma `tp`, Prop. `proper`(b), Lemma `cond` |
| `JointPosteriorFormStatement`, `JointPosteriorProperStatement` (Spec) | `RandLamJoint/Posterior.lean` | eq. `pf:eq:tonelli`, Prop. `proper`(a) |
| `SupNormUnitInterface`      | `RandLamJoint/SupNorm.lean`        | Lemma `sup` (at `σ₀ = 1`)      |
| `SupNormInterface`          | `RandLamJoint/SupNormScale.lean`, from the unit version | rescaled problem of level `l`, eq. `pf:eq:sup-l` |
| `ConstraintInterface`       | `RandLamJoint/Constraint.lean`     | Lemma `gap`, "The constraint", eq. `pf:eq:Cc` |
| `RandJointStatement` (Spec) | `RandLamJoint/Main.lean`, from the three interfaces above and `RandLam.rand_main_theorem` | proof of Theorem 2 |

The fixed-penalty analogues are in `BQTF/Joint/` (`Product`, `Conditioning`, `Gap`, `SupNorm`,
`SupNormScale`, `Transfer`, `Main`) and are the templates.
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

/-- **Product conditioned on `𝒞`** (Lemma `pf:lem:tp`, Proposition `pf:prop:proper`(b), Lemma
`pf:lem:cond`): for `n > k+1`, levels in `(0,1)`, scales `> 0` and `G` a probability distribution on
`(0, ∞)`: `y ↦ Π_𝒞(B ∣ y)` is measurable; `Π^⊗` is a probability measure with
`Π^⊗(𝒞 ∣ y) > 0`; `Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y)/Π^⊗(𝒞 ∣ y)`; the `j`-th marginal of `Π^⊗` is
`Π_j`; and `Π_𝒞(θ_j ∈ A ∣ y) ≤ Π_j(A ∣ y)/Π^⊗(𝒞 ∣ y)`. -/
def ProductInterface : Prop :=
  ∀ (k n J : ℕ), k + 1 < n → ∀ (τ σ : Fin J → ℝ), (∀ j, 0 < τ j ∧ τ j < 1) → (∀ j, 0 < σ j) →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
      (∀ B : Set (Fin J → Fin n → ℝ), MeasurableSet B →
        Measurable (fun y => randJointPosterior τ σ G k n y B)) ∧
      ∀ y : Fin n → ℝ,
        IsProbabilityMeasure (prodPosterior τ σ G k n y) ∧
        0 < prodPosterior τ σ G k n y (orderSet J n) ∧
        (∀ B : Set (Fin J → Fin n → ℝ), MeasurableSet B →
          randJointPosterior τ σ G k n y B =
            prodPosterior τ σ G k n y (B ∩ orderSet J n) /
              prodPosterior τ σ G k n y (orderSet J n)) ∧
        ∀ (j : Fin J) (A : Set (Fin n → ℝ)), MeasurableSet A →
          prodPosterior τ σ G k n y {Θ | Θ j ∈ A} = randPosterior (τ j) (σ j) G k n y A ∧
          randJointPosterior τ σ G k n y {Θ | Θ j ∈ A} ≤
            randPosterior (τ j) (σ j) G k n y A / prodPosterior τ σ G k n y (orderSet J n)

/-- **Supremum-norm concentration at `σ₀ = 1`** (Lemma `pf:lem:sup`): there is `c > 0` such that for
every `n₁` there are sequences `s_n → 0`, `η_n → 0` and a threshold `N` such that, for every prior
sequence with `PriorConditions … n₁`, every `n ≥ N`, level `τ`, law and target with `DataHyp`,
there is a measurable event `Ω` with `P(Ωᶜ) ≤ c n^{−1/(2k+2)}` on which
`Π(‖θ − θ*‖_∞ > s_n ∣ y) ≤ η_n`. -/
def SupNormUnitInterface : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (κ κ' B₁ L fl fu Vb : ℝ),
    0 < κ → κ ≤ κ' → 0 ≤ B₁ → 0 < L → 0 < fl →
    ∃ c : ℝ, 0 < c ∧ ∀ n₁ : ℕ, ∃ (s η : ℕ → ℝ) (N : ℕ),
      Tendsto s atTop (𝓝 0) ∧ Tendsto η atTop (𝓝 0) ∧
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, N ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
              Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (c * massRate k n) ∧
              ∀ y ∈ Ω, randPosterior τ 1 (G n) k n y (supFarSet θs (s n)) ≤ ENNReal.ofReal (η n)

/-- **Supremum-norm concentration at a scale `σ > 0`** (the rescaled problem of level `l`,
eq. `pf:eq:sup-l`): the same statement for the posterior at scale `σ` (the sequence `s_n` may now
depend on `σ`, e.g. `σ` times the unit one). -/
def SupNormInterface : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (σ κ κ' B₁ L fl fu Vb : ℝ),
    0 < σ → 0 < κ → κ ≤ κ' → 0 ≤ B₁ → 0 < L → 0 < fl →
    ∃ c : ℝ, 0 < c ∧ ∀ n₁ : ℕ, ∃ (s η : ℕ → ℝ) (N : ℕ),
      Tendsto s atTop (𝓝 0) ∧ Tendsto η atTop (𝓝 0) ∧
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, N ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
              Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (c * massRate k n) ∧
              ∀ y ∈ Ω, randPosterior τ σ (G n) k n y (supFarSet θs (s n)) ≤ ENNReal.ofReal (η n)

/-- **The constraint** (Lemma `pf:lem:gap` and eq. `pf:eq:Cc`): with `g₀ = gapConst L gmin f̄`, if
every level's single-level posterior gives mass at most `η_l` to `‖θ − θ*_l‖_∞ > s_l` and
`s_l ≤ g₀/2`, then `Π^⊗(𝒞ᶜ ∣ y) ≤ ∑_l η_l`. -/
def ConstraintInterface : Prop :=
  ∀ (k n J : ℕ), k + 1 < n → ∀ (τ : Fin J → ℝ) (gmin : ℝ), LevelGrid J τ gmin →
    ∀ (σ : Fin J → ℝ), (∀ j, 0 < σ j) →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
    ∀ (μ : Fin n → Measure ℝ) (θs : Fin J → Fin n → ℝ) (L fl fu Vb : ℝ), 0 < L → 0 < fl →
      (∀ j, DataHyp k n (τ j) μ (θs j) L fl fu Vb) →
      ∀ (y : Fin n → ℝ) (s η : Fin J → ℝ), (∀ l, s l ≤ gapConst L gmin fu / 2) →
        (∀ l, randPosterior (τ l) (σ l) G k n y (supFarSet (θs l) (s l)) ≤ ENNReal.ofReal (η l)) →
        prodPosterior τ σ G k n y (orderSet J n)ᶜ ≤ ∑ l, ENNReal.ofReal (η l)

end BQTF.RandLamJoint
