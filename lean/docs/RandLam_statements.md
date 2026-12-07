# Theorem 1 with a random penalty: statements and differences

Module: `BQTF/RandLam/Spec.lean`. It holds statements only (rule L2); no proofs.
Source: the paper at commit 8b6f8ad:
- the statement of Theorem 1 (`thm:contraction`) and the conditions on the prior, in `paper/sections/theory.tex`, Sections 3.1–3.3;
- the proof, in Appendix A (`paper/sections/appendix_theory.tex`);
- Proposition `pf:prop:exprior` (the truncated Gamma prior, called Prop. 2 by HQ), in Appendix A.13 (`pf:sec:prior`).

The module is new and does not change `BQTF/Spec.lean` or the fixed-penalty statements (rule L1). It imports `BQTF/Spec.lean` and reuses its definitions: `checkLoss`, `diffOp`, `l1norm`, `TV`, `lossΔ`, `postWeight`, `DataHyp` (with `AssumptionA`, `AssumptionB`, `IsQuantile`), `lamSeq`, `rate`, `massRate` and `farSet`. Their plain-language meaning, and the differences D1–D19 that come with them, are in `docs/statements.md`.

## 1. Setting in plain language

- **Data.** n observations y = (y_0, …, y_{n−1}), independent, with laws μ_i. The data law is the product `Measure.pi μ`. The target θ* has θ*_i a τ-quantile of μ_i. Assumptions A and B hold with constants (L, f̲, f̄), and V* = TV(θ*) = n^k ‖D^{(k+1)} θ*‖₁ ≤ V̄. All of this is `DataHyp k n τ μ θs L fl fu Vb`, unchanged from the fixed-penalty statements.
- **Integrand.** `randWeight τ σ k n y θ λ` = λ^m · exp{−σ⁻¹ ∑_i ρ_τ(y_i − θ_i) − λ ‖D θ‖₁}, with m = n − k − 1. This is the integrand of eq. `post-random`.
- **Posterior.** `randPosterior τ σ G k n y` is the measure on ℝⁿ with Lebesgue density θ ↦ ∫ randWeight(θ, λ) G(dλ), divided by the total integral. On a Borel set B it is Π(B | y) of eq. `post-random`.
- **Window.** ℓ_n = `ell κ k n` = κ n^{(2k+1)/2}. The upper end of the window is `lamSeq κ' k n` = κ' n^{(2k+1)/2}.
- **Prior conditions.** `PriorConditions k G κ κ' B₁ n₁` holds for a sequence of priors G n on ℝ when:
  - **(Λ0)** for every n > k+1, G n is a probability measure with G n((−∞, 0]) = 0, that is, a probability distribution on (0, ∞);
  - **(Λ1)** for every n ≥ n₁ with n > k+1, G n([ℓ_n, κ' n^{(2k+1)/2}]) ≥ exp{−B₁ n^{1/(2k+2)}};
  - **support condition:** for every n > k+1, G n((0, ℓ_n)) = 0.

## 2. Map from the paper to Lean

| Paper | Lean `Prop` | Plain statement |
|---|---|---|
| eq. `post-random` | `randPosterior`, `PosteriorFormStatement` | For n > k+1, τ ∈ (0,1), σ > 0, G a probability distribution on (0, ∞), and every Borel B: Π(B \| y) = ∫ G(dλ) ∫_B λ^m e^{⋯} dθ / ∫ G(dλ) ∫_{ℝⁿ} λ^m e^{⋯} dθ. |
| Section 3.1 ("The posterior is proper for every n > k+1 …"); Appendix A.5 (`pf:sec:mix`) | `PosteriorProperStatement` | Under the same hypotheses, for every y, the normalizing integral is in (0, ∞) and Π(· \| y) is a probability measure. |
| Section 3.2: (Λ0), (Λ1), support condition | `PriorConditions` | See Section 1. |
| Theorem 1 (`thm:contraction`) | `RandMainStatement` (with `RandConclusion`) | See below. |
| Proposition `pf:prop:exprior` (Appendix A.13) | `truncGamma`, `gammaWindowConst`, `TruncGammaStatement` | For k ≥ 1, a₀, b₀, κ > 0 and κ' > κ: c₁ > 0; for every n > k+1, G_n([ℓ_n, κ' n^{(2k+1)/2}]) ≥ c₁ n^{−a₀/2}; and (Λ0), the support condition and (Λ1) with B₁ = 1 hold for some n₁. |
| Section 3.2 ("The prior (eq:hyperpriors) is an example …") and the last paragraph of Appendix A.13 | `RandMainGammaStatement` | Theorem 1 holds for the truncated Gamma prior, at every σ₀ > 0 and all a₀, b₀, κ > 0. |

**`RandMainStatement` (Theorem 1).** For every k ≥ 1, σ₀ > 0, κ > 0, κ' ≥ κ, B₁ ≥ 0, L > 0, f̲ > 0 and all reals f̄, V̄, there are M > 0 and C > 0 such that for every n₁ there is n₀ such that the following holds. For every sequence of priors G with `PriorConditions k G κ κ' B₁ n₁`, every n ≥ n₀, every τ ∈ (0, 1), and every law μ and target θ* with `DataHyp k n τ μ θs L fl fu Vb`:
- y ↦ Π(Δ²_n(θ − θ*) > M n^{−(2k+1)/(2k+2)} | y) is measurable, and
- E_{θ*} Π(Δ²_n(θ − θ*) > M n^{−(2k+1)/(2k+2)} | y) ≤ C n^{−1/(2k+2)},

where Π is the posterior at scale σ₀ with penalty prior G n, and E_{θ*} is the expectation under ⊗_i μ_i.

## 3. Differences from the paper

Classes:
- **Equivalent:** the same statement in another form.
- **Weaker hypothesis:** Lean assumes less than the paper, so the Lean statement implies the paper's.
- **Stronger conclusion:** Lean concludes more than the paper, so the Lean statement implies the paper's.

No difference makes a hypothesis stronger than the paper's or a conclusion weaker. The differences D1–D19 of `docs/statements.md` carry over unchanged where they concern the shared definitions: the coordinatewise Assumptions A and B (D1), θ* as any τ-quantile (D2), measurability in the conclusion (D3), the totalized normalization (D4), τ quantified after the constants (D13), the laws chosen after n (D15), the cases n ≤ k+1 (D16), f̄ and V̄ over all reals (D17), the `ℝ≥0∞` form of the bound (D18), and indices from 0 (D19).

| # | Difference | Class |
|---|---|---|
| R1 | **Order of integration in the posterior.** `randPosterior` has the Lebesgue density θ ↦ ∫ λ^m e^{⋯} G(dλ) (λ inside θ). The paper's eq. `post-random` integrates θ inside G(dλ). `PosteriorFormStatement` (proved: `posterior_form`) states that the two agree on every Borel set, for n > k+1, τ ∈ (0,1), σ > 0 and every probability distribution G on (0, ∞). The integrand is nonnegative and jointly measurable in (θ, λ), so this is Tonelli's theorem. | Equivalent (proved: `posterior_form`, `RandLam/Mixture.lean`). |
| R2 | **Normalization.** As in D4, the normalizing integral Z sits in `ℝ≥0∞`, so if Z were ∞ the definition would give the zero measure, and if Z were 0 it would give ∞ times the (zero) density measure. Properness (0 < Z < ∞) is the separate `PosteriorProperStatement`, proved (`posterior_proper`, `RandLam/Mixture.lean`), not assumed. It needs no support condition, as in the paper. | Equivalent (proved: `posterior_proper`). |
| R3 | **Constant factors.** For λ > 0 the integrand is λ^m e^{⋯}, exactly the paper's (R14 covers λ ≤ 0). Like `postWeight`, it omits the factors 2^{−m} of the Laplace prior and {τ(1−τ)/σ}^n of the working likelihood. They do not depend on (θ, λ) and cancel in the ratio; the paper's eq. `post-random` omits them too. | Equivalent. |
| R4 | **(Λ0).** "A probability distribution on (0, ∞)" is `IsProbabilityMeasure (G n)` with `G n (Iic 0) = 0`, for a measure on ℝ. "Does not depend on the data" holds by construction: G is a parameter fixed before the data y. | Equivalent. |
| R5 | **The sequence G.** G is a function of every n : ℕ. (Λ0) and the support condition are required only for n > k+1, and (Λ1) only for n ≥ n₁ with n > k+1, so nothing is assumed about G n for n ≤ k+1, where the paper's D has no rows. | Equivalent. |
| R6 | **Quantifier order in Theorem 1.** ∃ M C comes before n₁, and ∃ n₀ after n₁ but before G, n, τ, the law and θ*. This is the paper's "M and C depend only on k, L, f̲, f̄, V̄, σ₀, κ, κ', B₁; n₀ depends only on these constants and on n₁; none depends on τ; the bound is uniform over all laws". In particular M, C and n₀ do not depend on G beyond its constants (κ, κ', B₁, n₁), which is what "depend only on" says. | Equivalent. |
| R7 | **f̄, V̄ and n₁.** Theorem 1 has no hypothesis on f̄ or V̄ (D17), and n₁ is any natural number. The paper's f̄ < ∞ is implied by f̄ being real. | Equivalent. The paper's Assumption B asks only for f̄ < ∞, and its n₁ is any index. Values of f̄ or V̄ with no admissible law give an empty class (D17). |
| R8 | **One statement for every σ₀.** Theorem 1 is stated at a general fixed scale σ₀ > 0, as in the paper. There is no separate σ₀ = 1 statement; the reduction to σ₀ = 1 (Appendix A.3) is a proof step. | Equivalent. |
| R9 | **Window and support sets.** The window is the closed interval `Icc ℓ_n (κ' n^{(2k+1)/2})` and the support set is the open interval `Ioo 0 ℓ_n`, as in the paper. With (Λ0), the support condition is the same as G n((−∞, ℓ_n)) = 0. | Equivalent. |
| R10 | **The truncated Gamma prior.** `truncGamma a₀ b₀ κ k n` is `cond (gammaMeasure a₀ (b₀ n^{−(k+1)})) (Ici ℓ_n)`: Mathlib's Gamma measure with shape a₀ and rate b₀ n^{−(k+1)} (the paper's Gamma(a₀, b₀ n^{−r}), r = k+1, shape and rate), conditioned on λ ≥ ℓ_n with `ProbabilityTheory.cond`. For n = 0 the rate is 0 and the measure is not a probability measure; the conditions are required only for n > k+1 (R5). | Equivalent. |
| R11 | **`TruncGammaStatement`.** It states c₁ > 0 (the paper writes "c₁ > 0" in the display), the window bound for every n > k+1, and `PriorConditions` with B₁ = 1 for some n₁. ∃ n₁ comes after a₀, b₀, κ, κ', k, which is the paper's "n₁ depends only on (a₀, b₀, κ, κ', r)". | Equivalent. |
| R12 | **`RandMainGammaStatement`.** It uses B₁ = 1 and requires κ' > κ, as the proposition does. ∃ M C comes before a₀, b₀ and ∃ n₀ after them: the paper's "M and C depend only on k, L, f̲, f̄, V̄, σ₀, κ and the chosen κ', and n₀ depends also on a₀ and b₀". | Equivalent. It follows from `RandMainStatement` and `TruncGammaStatement`. |
| R13 | **Measurability (as D3).** `RandConclusion` asserts that y ↦ Π(far set \| y) is measurable. The paper asserts this in Appendix A.1 ("Data, probability, and integration") and A.5 (`pf:sec:mix`). | Stronger conclusion. Without it, Mathlib's `∫⁻` would bound only a lower integral. |
| R14 | **Domain of λ.** `mixWeight` integrates λ over all of ℝ against G; the paper integrates over (0, ∞). For λ ≤ 0, `randWeight` is not the paper's integrand: `ENNReal.ofReal (λ^m)` is 0 when λ < 0 and m is odd, and when m is even the factor e^{−λ‖Dθ‖₁} grows. In every statement the prior gives G((−∞, 0]) = 0 at the sample sizes concerned: as a hypothesis for a general prior (directly, or through `PriorConditions.pos` for n > k+1), and as a proved fact for the truncated Gamma prior (`trunc_gamma`, used by `rand_main_gamma_theorem`). So the set λ ≤ 0 has G-measure zero and changes no integral. | Equivalent. |
| R15 | **Prior masses in `ℝ≥0∞`.** The window bound of (Λ1) and the bound c₁ n^{−a₀/2} of `TruncGammaStatement` compare a mass in `ℝ≥0∞` with `ENNReal.ofReal` of a real number. That number is positive: it is an exponential, or c₁ > 0 (which the statement asserts) times a positive power of n. So `ofReal` does not truncate. | Equivalent. |
| R16 | **Constants of (Λ1).** The paper's (Λ1) says "there exist κ' ≥ κ, B₁ ≥ 0 and n₁", and Theorem 1 then names them. In Lean they are arguments of `PriorConditions`, and κ > 0, κ' ≥ κ, B₁ ≥ 0 are hypotheses of `RandMainStatement`. | Equivalent. |
| R17 | **k ≥ 1 in the Gamma statements.** `TruncGammaStatement` assumes 1 ≤ k. The proposition does not say so itself; it is the standing convention r = k+1 ≥ 2 of Appendix A.1. The proof of the proposition does not use it. | Equivalent (the paper's setting). |
| R18 | **Order k = 0 in the posterior statements.** `PosteriorFormStatement` and `PosteriorProperStatement` quantify over every k : ℕ with k + 1 < n, so they also cover first differences (k = 0, n ≥ 2). The paper fixes k ≥ 1 (theory.tex §3.1). Theorem 1 and the Gamma statements keep the paper's restriction 1 ≤ k. | Weaker hypothesis. |

## 4. Non-vacuity

The data hypotheses are satisfiable (`BQTF/NonVacuity.lean`: uniform data, constant trend). `PriorConditions` is satisfiable: for example the point mass at ℓ_n satisfies it with any κ' ≥ κ, B₁ ≥ 0 and n₁, and `TruncGammaStatement` gives the paper's own example. `RandLam/NonVacuity.lean` proves this: `priorConditions_dirac` (the point mass), and `dirac_uniform_hyps` and `gamma_uniform_hyps` (all hypotheses of `RandMainStatement` hold together, for the point-mass and the truncated Gamma priors with uniform data). The latter two are in `AxiomCheck.lean`.
