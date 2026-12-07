import BQTF.Spec

/-!
# BQTF, random penalty: specification (statements only)

Statements, as `Prop`s, for the Lean formalization of the paper's current Theorem 1
(`thm:contraction`, `paper/sections/theory.tex`, commit 8b6f8ad): posterior contraction at a
single quantile level when the scale is fixed at `σ₀ > 0` and the penalty `λ` has a prior `G_n`
satisfying (Λ0), (Λ1) and the support condition. Proof: Appendix A
(`paper/sections/appendix_theory.tex`). The truncated Gamma prior is Proposition
`pf:prop:exprior` (Appendix A.13, `pf:sec:prior`).

* `PosteriorFormStatement`  — the posterior defined here is the paper's ratio (eq. `post-random`);
* `PosteriorProperStatement` — the posterior is proper (Section 3.1, Appendix A.5);
* `RandMainStatement`       — **Theorem 1** (`thm:contraction`);
* `TruncGammaStatement`     — Proposition `pf:prop:exprior` (the prior `eq:hyperpriors`);
* `RandMainGammaStatement`  — Theorem 1 for the prior `eq:hyperpriors` (Section 3.2 and the last
                              paragraph of Appendix A.13).

This module is new; `BQTF/Spec.lean` and the fixed-penalty statements are unchanged (rule L1).
It reuses from `BQTF/Spec.lean`: `checkLoss`, `diffOp`, `l1norm`, `TV`, `lossΔ`, `postWeight`,
`DataHyp` (with `AssumptionA`, `AssumptionB`, `IsQuantile`), `lamSeq`, `rate`, `massRate`,
`farSet`. Plain-language versions and the differences from the paper: `docs/RandLam_statements.md`.
-/

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal NNReal

noncomputable section

namespace BQTF.RandLam

/-! ## The posterior with a random penalty -/

/-- The integrand of eq. `post-random`:
`λ^m exp{−σ⁻¹ ∑ ρ_τ(y_i − θ_i) − λ ‖D θ‖₁}`, with `m = n − (k+1)`. The factor `λ^m` is the
normalizing constant of the prior `eq:prior_theta` (up to the constant `2^{−m}`, which cancels);
it does not cancel, because `λ` is integrated. -/
def randWeight (τ σ : ℝ) (k n : ℕ) (y θ : Fin n → ℝ) (lam : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (lam ^ (n - (k + 1))) * postWeight τ σ lam k n y θ

/-- The density of the posterior in `θ`: the integrand integrated over the prior `G` of the
penalty, `θ ↦ ∫ λ^m exp{⋯} G(dλ)`. -/
def mixWeight (τ σ : ℝ) (G : Measure ℝ) (k n : ℕ) (y θ : Fin n → ℝ) : ℝ≥0∞ :=
  ∫⁻ lam, randWeight τ σ k n y θ lam ∂G

/-- The posterior of eq. `post-random` at scale `σ` with penalty prior `G`:
`Π(B ∣ y) = ∫_B ∫ λ^m e^{⋯} G(dλ) dθ / ∫_{ℝⁿ} ∫ λ^m e^{⋯} G(dλ) dθ`, `dθ` Lebesgue measure.
The paper integrates `dθ` inside `G(dλ)`; `PosteriorFormStatement` states that the two orders
agree (docs R1). -/
def randPosterior (τ σ : ℝ) (G : Measure ℝ) (k n : ℕ) (y : Fin n → ℝ) :
    Measure (Fin n → ℝ) :=
  (∫⁻ θ, mixWeight τ σ G k n y θ)⁻¹ • volume.withDensity (mixWeight τ σ G k n y)

/-- **The posterior is the paper's ratio** (eq. `post-random`, `dθ` inside `G(dλ)`), for every
Borel set `B`, every `n > k+1`, `τ ∈ (0,1)`, `σ > 0`, and every probability distribution `G` on
`(0, ∞)`. -/
def PosteriorFormStatement : Prop :=
  ∀ (k n : ℕ), k + 1 < n → ∀ (τ σ : ℝ), 0 < τ → τ < 1 → 0 < σ →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
      ∀ (y : Fin n → ℝ) (B : Set (Fin n → ℝ)), MeasurableSet B →
        randPosterior τ σ G k n y B =
          (∫⁻ lam, (∫⁻ θ in B, randWeight τ σ k n y θ lam) ∂G) /
            (∫⁻ lam, (∫⁻ θ, randWeight τ σ k n y θ lam) ∂G)

/-- **Propriety** (Section 3.1; Appendix A.5, `pf:sec:mix`): for every `n > k+1`, `τ ∈ (0,1)`, `σ > 0`, every
probability distribution `G` on `(0, ∞)` and every data vector `y`, the normalizing integral is
positive and finite, so `randPosterior` is a probability measure. -/
def PosteriorProperStatement : Prop :=
  ∀ (k n : ℕ), k + 1 < n → ∀ (τ σ : ℝ), 0 < τ → τ < 1 → 0 < σ →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
      ∀ (y : Fin n → ℝ),
        0 < ∫⁻ θ, mixWeight τ σ G k n y θ ∧ ∫⁻ θ, mixWeight τ σ G k n y θ < ∞ ∧
          IsProbabilityMeasure (randPosterior τ σ G k n y)

/-! ## Conditions on the prior of the penalty -/

/-- The lower end of the window, `ℓ_n = κ n^{(2k+1)/2}`. -/
def ell (κ : ℝ) (k n : ℕ) : ℝ := lamSeq κ k n

/-- The conditions of Section 3.2 on the sequence of priors `G n` (`G_n` in the paper), with
constants `κ, κ', B₁, n₁`:
* (Λ0) for every `n > k+1`, `G n` is a probability distribution on `(0, ∞)` (it does not depend
  on the data, since it is a parameter fixed before `y`);
* (Λ1) for every `n ≥ n₁` (with `n > k+1`),
  `G_n([ℓ_n, κ' n^{(2k+1)/2}]) ≥ exp{−B₁ n^{1/(2k+2)}}`;
* support condition: for every `n > k+1`, `G_n((0, ℓ_n)) = 0`.
The paper's requirements `κ > 0`, `κ' ≥ κ`, `B₁ ≥ 0` are hypotheses of the statements below. -/
structure PriorConditions (k : ℕ) (G : ℕ → Measure ℝ) (κ κ' B₁ : ℝ) (n₁ : ℕ) : Prop where
  prob : ∀ n, k + 1 < n → IsProbabilityMeasure (G n)
  pos : ∀ n, k + 1 < n → G n (Set.Iic 0) = 0
  window : ∀ n, n₁ ≤ n → k + 1 < n →
    ENNReal.ofReal (Real.exp (-(B₁ * (n : ℝ) ^ (1 / (2 * k + 2 : ℝ))))) ≤
      G n (Set.Icc (ell κ k n) (lamSeq κ' k n))
  support : ∀ n, k + 1 < n → G n (Set.Ioo 0 (ell κ k n)) = 0

/-! ## Theorem 1 -/

/-- The conclusion of Theorem 1 at one `n`: `y ↦ Π(farSet ∣ y)` is measurable and
`E_{θ*} Π(θ : Δ²_n(θ − θ*) > M n^{−(2k+1)/(2k+2)} ∣ y) ≤ C n^{−1/(2k+2)}`, where `E_{θ*}` is the
expectation under the product law `⊗_i μ_i` of `y` and `Π = randPosterior` at scale `σ₀` with
penalty prior `G`. -/
def RandConclusion (k n : ℕ) (τ σ₀ : ℝ) (G : Measure ℝ) (μ : Fin n → Measure ℝ)
    (θs : Fin n → ℝ) (M C : ℝ) : Prop :=
  Measurable (fun y => randPosterior τ σ₀ G k n y (farSet k θs M)) ∧
  ∫⁻ y, randPosterior τ σ₀ G k n y (farSet k θs M) ∂(Measure.pi μ)
    ≤ ENNReal.ofReal (C * massRate k n)

/-- **Theorem 1** (`thm:contraction`). For every order `k ≥ 1`, scale `σ₀ > 0`, prior constants
`κ > 0`, `κ' ≥ κ`, `B₁ ≥ 0`, and data constants `L > 0`, `f̲ > 0`, `f̄`, `V̄`, there are `M, C > 0`
such that for every `n₁` there is `n₀` such that: for every sequence of priors `G` satisfying
(Λ0), (Λ1) and the support condition with `(κ, κ', B₁, n₁)`, every `n ≥ n₀`, every level
`τ ∈ (0,1)`, and every law of `y` and target `θ*` satisfying `DataHyp` (independence, `θ*_i` a
`τ`-quantile of `y_i`, Assumptions A and B with `(L, f̲, f̄)`, `V* ≤ V̄`), `RandConclusion` holds.

The quantifier order encodes the paper's claims: `M, C` depend only on
`k, L, f̲, f̄, V̄, σ₀, κ, κ', B₁`; `n₀` only on these and `n₁`; none depends on `τ`, on the law of
`y`, on `θ*`, or on `G` beyond its constants; the bound is uniform over the class. -/
def RandMainStatement : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (σ₀ κ κ' B₁ L fl fu Vb : ℝ),
    0 < σ₀ → 0 < κ → κ ≤ κ' → 0 ≤ B₁ → 0 < L → 0 < fl →
    ∃ (M C : ℝ), 0 < M ∧ 0 < C ∧ ∀ n₁ : ℕ, ∃ n₀ : ℕ,
      ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
        ∀ n, n₀ ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            RandConclusion k n τ σ₀ (G n) μ θs M C

/-! ## The truncated Gamma prior (Proposition `pf:prop:exprior`) -/

/-- The prior `eq:hyperpriors` of the penalty: the `Gamma(a₀, b₀ n^{−(k+1)})` distribution (shape
`a₀`, rate `b₀ n^{−(k+1)}`; Mathlib's `gammaMeasure a r` has shape `a` and rate `r`) conditioned
on `λ ≥ ℓ_n = κ n^{(2k+1)/2}`. -/
def truncGamma (a₀ b₀ κ : ℝ) (k n : ℕ) : Measure ℝ :=
  cond (gammaMeasure a₀ (b₀ * (n : ℝ) ^ (-(k + 1 : ℝ)))) (Set.Ici (ell κ k n))

/-- The constant `c₁ = (b₀κ)^{a₀} {(κ'/κ)^{a₀} − 1} e^{−b₀κ'} / Γ(a₀ + 1)` of
Proposition `pf:prop:exprior`. -/
def gammaWindowConst (a₀ b₀ κ κ' : ℝ) : ℝ :=
  (b₀ * κ) ^ a₀ * ((κ' / κ) ^ a₀ - 1) * Real.exp (-(b₀ * κ')) / Real.Gamma (a₀ + 1)

/-- **Proposition `pf:prop:exprior`.** For `a₀, b₀, κ > 0`, `κ' > κ` and `k ≥ 1`: `c₁ > 0`; for
every `n > k+1` the window mass of the truncated Gamma prior is at least `c₁ n^{−a₀/2}`; and the
priors satisfy (Λ0), the support condition and (Λ1) with `B₁ = 1` and some `n₁` (which, by the
quantifier order, depends only on `(a₀, b₀, κ, κ', k)`). -/
def TruncGammaStatement : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (a₀ b₀ κ κ' : ℝ), 0 < a₀ → 0 < b₀ → 0 < κ → κ < κ' →
    0 < gammaWindowConst a₀ b₀ κ κ' ∧
    (∀ n, k + 1 < n →
      ENNReal.ofReal (gammaWindowConst a₀ b₀ κ κ' * (n : ℝ) ^ (-(a₀ / 2))) ≤
        truncGamma a₀ b₀ κ k n (Set.Icc (ell κ k n) (lamSeq κ' k n))) ∧
    ∃ n₁ : ℕ, PriorConditions k (truncGamma a₀ b₀ κ k) κ κ' 1 n₁

/-- **Theorem 1 for the prior `eq:hyperpriors`** (Section 3.2; last paragraph of Appendix A.13):
at every fixed scale `σ₀ > 0` and for all `a₀, b₀, κ > 0`, the bound of Theorem 1 holds with
`M, C` depending only on `k, L, f̲, f̄, V̄, σ₀, κ` and a chosen `κ' > κ`, and with `n₀` depending
also on `a₀, b₀`. -/
def RandMainGammaStatement : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (σ₀ κ κ' L fl fu Vb : ℝ),
    0 < σ₀ → 0 < κ → κ < κ' → 0 < L → 0 < fl →
    ∃ (M C : ℝ), 0 < M ∧ 0 < C ∧ ∀ (a₀ b₀ : ℝ), 0 < a₀ → 0 < b₀ → ∃ n₀ : ℕ,
      ∀ n, n₀ ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
        ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
          RandConclusion k n τ σ₀ (truncGamma a₀ b₀ κ k n) μ θs M C

end BQTF.RandLam
