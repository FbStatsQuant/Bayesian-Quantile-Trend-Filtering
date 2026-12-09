import BQTF.RandLam.Spec
import BQTF.Localization
import BQTF.Shells
import BQTF.Denominator

/-!
# Random penalty: interface statements between the prover modules (statements only)

Owner: LD (Lean head). These `Prop`s are internal proof interfaces, not paper statements. They
let the modules be proved in parallel:

| Interface                | Proved in                    | Owner    |
|--------------------------|------------------------------|----------|
| `MixtureInterface`       | `RandLam/Mixture.lean`       | Opus CW  |
| `DenominatorInterface`   | `RandLam/Denominator.lean`   | Opus CT  |
| `LocalizationInterface`  | `RandLam/Localization.lean`  | Opus CP  |
| `ShellInterface`         | `RandLam/Shells.lean`        | Sol-1    |
| `RandMainUnitStatement`  | `RandLam/Main.lean`, from the four above | Neon |
| `RandMainStatement` (Spec) | `RandLam/Reduction.lean`, from `RandMainUnitStatement` | Opus CW |
| `TruncGammaStatement`, `RandMainGammaStatement` (Spec) | `RandLam/GammaPrior.lean` | Sol-2 |

All interfaces are at unit scale `σ = 1` and use the fixed-penalty objects of the existing
development: `Nmass` (`N_λ`), `Kn`, `s0`, `Jshell`, `Eshell`, `Cfine`, `OmegaZeta`,
`denomBound`, `epsSq`, `rhoSq`, `Vr`. With `x = n ε_n² = n^{1/(2k+2)}` throughout.
If an interface turns out to be false or unprovable as stated, the owner reports to LD in its
questions file; LD changes the interface, never a Spec statement.
-/

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

noncomputable section

namespace BQTF.RandLam

open BQTF

/-- The window `W_n = [ℓ_n, κ' n^{(2k+1)/2}]` of (Λ1). -/
def window (κ κ' : ℝ) (k n : ℕ) : Set ℝ := Set.Icc (ell κ k n) (lamSeq κ' k n)

/-- **Theorem 1 at `σ₀ = 1`** (the assembly target). `Reduction.lean` derives
`RandMainStatement` from it (Appendix A.3). -/
def RandMainUnitStatement : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (κ κ' B₁ L fl fu Vb : ℝ),
    0 < κ → κ ≤ κ' → 0 ≤ B₁ → 0 < L → 0 < fl →
    ∃ (M C : ℝ), 0 < M ∧ 0 < C ∧ ∀ n₁ : ℕ, ∃ n₀ : ℕ,
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, n₀ ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            RandConclusion k n τ 1 (G n) μ θs M C

/-- **Mixture** (Appendix A.5, eq. `pf:eq:mix`), at `σ = 1`: joint measurability of
`(y, λ) ↦ N_λ(B)`, measurability of `y ↦ Π(B ∣ y)`, `0 < ∫ N_λ(ℝⁿ) G(dλ) < ∞`, and
`Π(B ∣ y) = ∫ N_λ(B) G(dλ) / ∫ N_λ(ℝⁿ) G(dλ)` for every reference point `θ*`. -/
def MixtureInterface : Prop :=
  ∀ (k n : ℕ), k + 1 < n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
      ∀ (θs : Fin n → ℝ) (B : Set (Fin n → ℝ)), MeasurableSet B →
        Measurable (fun p : (Fin n → ℝ) × ℝ => Nmass (k + 1) τ p.2 p.1 θs B) ∧
        Measurable (fun y => randPosterior τ 1 G k n y B) ∧
        ∀ y : Fin n → ℝ,
          0 < ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G ∧
          ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G < ∞ ∧
          randPosterior τ 1 G k n y B =
            (∫⁻ lam, Nmass (k + 1) τ lam y θs B ∂G) /
              (∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G)

/-- **Denominator over the window** (Lemmas `pf:lem:jc` and `pf:lem:den`, at the scale
`x = n ε_n²`): a measurable event `Ω`, of probability at least `1 − C_Ω/x`, on which
`∫ N_λ(ℝⁿ) G(dλ) ≥ G(W_n) · V_r (√x/2)^r e^{−C_D x}` (`denomBound k n CD`), for every
probability measure `G` on `ℝ`. -/
def DenominatorInterface : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (κ κ' L fl fu Vb : ℝ), 0 < κ → κ ≤ κ' → 0 < L → 0 < fl →
    ∃ (CD CΩ : ℝ) (nD : ℕ), 0 < CD ∧ 0 < CΩ ∧ k + 1 < nD ∧
      ∀ n, nD ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
        ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
          ∀ (G : Measure ℝ), IsProbabilityMeasure G →
            ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
              Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (CΩ / (n * epsSq (k + 1) n)) ∧
              ∀ y ∈ Ω, G (window κ κ' k n) * denomBound k n CD ≤
                ∫⁻ lam, Nmass (k + 1) τ lam y θs Set.univ ∂G

/-- **Uniform localization** (Lemma `pf:lem:local`): with `K_n = Kn k n κ` (that is,
`T_n = 4n^r/ℓ_n`), `α = (f̲/4) n ρ_n²`: (a) `sup_{K_n} ‖δ‖_∞ ≤ s_0`; (b) a measurable event of
probability at least `1 − 64/(f̲² n ρ_n²)` on which, for **every** `λ ≥ ℓ_n`,
`N_λ(θ − θ* ∉ K_n) ≤ V_r r! {(2√n ρ_n/α)^r e^{−α/2} + (√n ρ_n)^r e^{−n/4}}`. -/
def LocalizationInterface : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (κ L fl fu Vb : ℝ), 0 < κ → 0 < L → 0 < fl →
    ∃ nL : ℕ, k + 1 < nL ∧ ∀ n, nL ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
      ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
        (∀ δ ∈ Kn k n κ, ∀ i, |δ i| ≤ s0 L fl fu) ∧
        ∃ Ω : Set (Fin n → ℝ), MeasurableSet Ω ∧
          Measure.pi μ Ωᶜ ≤ ENNReal.ofReal (64 / (fl ^ 2 * n * rhoSq (k + 1) n)) ∧
          ∀ y ∈ Ω, ∀ lam, ell κ k n ≤ lam →
            Nmass (k + 1) τ lam y θs {θ | θ - θs ∉ Kn k n κ} ≤
              Vr (k + 1) * ENNReal.ofReal (((k + 1).factorial : ℝ) *
                ((2 * Real.sqrt n * Real.sqrt (rhoSq (k + 1) n) /
                    (fl / 4 * n * rhoSq (k + 1) n)) ^ (k + 1) *
                    Real.exp (-(fl / 4 * n * rhoSq (k + 1) n) / 2) +
                  (Real.sqrt n * Real.sqrt (rhoSq (k + 1) n)) ^ (k + 1) *
                    Real.exp (-(n / 4 : ℝ))))

/-- **Shells, uniformly in `λ ≥ ℓ_n`** (Lemma `pf:lem:shell`(b) as used in Appendix A.11): the
fixed-penalty `shells` bound with `c = κ`, holding for every `λ ≥ ℓ_n` (its cost term decreases
in `λ`). -/
def ShellInterface : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (κ L fl fu Vb : ℝ), 0 < κ → 0 < L → 0 < fl → ∀ M : ℝ, 0 < M →
    ∃ n₃ : ℕ, k + 1 < n₃ ∧ ∀ n, n₃ ≤ n →
      1 ≤ Jshell k n fl M ∧ Jshell k n fl M ≤ n - (k + 1) ∧
      fl ^ 2 / 256 * M * n * epsSq (k + 1) n ≤ Jshell k n fl M ∧
      ∀ a, M ≤ a → ∀ (τ : ℝ), 0 < τ → τ < 1 →
        ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
          ∀ lam, ell κ k n ≤ lam →
            ∫⁻ y, Set.indicator (OmegaZeta (k + 1) n (Jshell k n fl M) τ θs)
                (fun y => Nmass (k + 1) τ lam y θs (Eshell k n L fl fu a θs)) y
                ∂(Measure.pi μ)
              ≤ Vr (k + 1) * ENNReal.ofReal ((2 * a * n * epsSq (k + 1) n) ^ ((k + 1 : ℝ) / 2)) *
                ENNReal.ofReal (Real.exp (-(fl / 8 * a * n * epsSq (k + 1) n) +
                  (1 + Cfine (k + 1) fl / (κ ^ 2 * M ^ (2 * (k + 1) - 1))) *
                    n * epsSq (k + 1) n))

/-! ### Measurability of the sets and events that several modules use -/

theorem measurableSet_farSet {n : ℕ} (k : ℕ) (θs : Fin n → ℝ) (M : ℝ) :
    MeasurableSet (farSet k θs M) := by
  unfold farSet lossΔ
  exact measurableSet_lt measurable_const (by fun_prop)

theorem measurableSet_Eshell (k n : ℕ) (L fl fu a : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet (Eshell k n L fl fu a θs) := by
  have hs : Measurable (fun θ : Fin n → ℝ => l2sq (θ - θs)) :=
    (continuous_l2sq n).measurable.comp (measurable_id.sub_const _)
  simp only [Eshell, Set.ofPred_and, Set.ofPred_forall]
  exact (MeasurableSet.iInter fun i => measurableSet_le (by fun_prop) measurable_const).inter
    ((measurableSet_lt measurable_const hs).inter (measurableSet_le hs measurable_const))

theorem measurable_score_sub {n : ℕ} (τ : ℝ) (θs : Fin n → ℝ) :
    Measurable (fun y : Fin n → ℝ => score τ (y - θs)) :=
  Measurable.of_eval fun i => (measurable_scoreZ τ).comp ((measurable_pi_apply i).sub_const _)

theorem measurableSet_OmegaZeta (r n J : ℕ) (τ : ℝ) (θs : Fin n → ℝ) :
    MeasurableSet (OmegaZeta r n J τ θs) := by
  have hsc := measurable_score_sub τ θs
  have ht : Measurable (fun y : Fin n → ℝ => tScore r n J (score τ (y - θs))) :=
    Measurable.of_eval fun j => (continuous_dot n).measurable.comp (measurable_const.prodMk hsc)
  simp only [OmegaZeta, Set.ofPred_and, Set.ofPred_forall]
  refine (measurableSet_le ((continuous_l2sq n).measurable.comp
    ((PJ r n J).continuous_of_finiteDimensional.measurable.comp hsc)) measurable_const).inter ?_
  exact (MeasurableSet.iInter fun j => measurableSet_le ((measurable_pi_apply j).comp ht).abs
    measurable_const).inter (measurableSet_le ((continuous_l2sq _).measurable.comp ht)
    measurable_const)

end BQTF.RandLam
