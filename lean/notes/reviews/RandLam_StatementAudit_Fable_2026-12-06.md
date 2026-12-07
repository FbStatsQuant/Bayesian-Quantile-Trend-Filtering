# Statement audit: Theorem 1 with a random penalty (`BQTF/RandLam/Spec.lean`)

Auditor: Fable 5.2 (standing independent statement auditor). Date: 2026-12-06. Rule L2, step 2.

## (a) Verdict

**CLEAN WITH NITS.** Findings: 0 blocker, 0 major, 1 minor (documentation), 2 nits. No finding asks for a change to a Lean statement or definition.

- All five `Prop`s say what the paper says, or more, and assume what the paper assumes, or less.
- `PriorConditions` is exactly (Λ0), (Λ1) and the support condition of `paper/sections/theory.tex` §3.2. It is not stronger in any field (Section (c)).
- I found no point of the stated domains where a statement is false.
- R1–R13 are all correctly classified in the safe direction. Four small equivalent differences are missing from the list (F1).

## (b) Scope and method

| Item | Version |
|---|---|
| `lean/BQTF/RandLam/Spec.lean` | commit `b2a5d4b`, SHA-256 `298d7fbd…2720a5` (matches the order) |
| `lean/docs/RandLam_statements.md` | commit `b2a5d4b` |
| `paper/sections/theory.tex`, `appendix_theory.tex`, `methodology.tex` | `git diff 8b6f8ad HEAD -- paper/` is empty, so the files read are those of `8b6f8ad` |
| Shared definitions | `lean/BQTF/Spec.lean` (unchanged; D1–D19 in `lean/docs/statements.md`) |
| Mathlib | `Probability/Distributions/Gamma.lean` and `Probability/ConditionalProbability.lean` at the pinned revision `0653561` (read as source) |

I read the paper and the Spec before the difference list. **No Lean was run**, as ordered. Every claim about elaboration is from reading the source, together with LD's statement that the module compiles. Two such claims matter, and both are forced or harmless:

- `cond` in `truncGamma` is `ProbabilityTheory.cond`. The only other `cond` in scope is the Boolean one, which does not type-check there.
- `lam ^ (n - (k + 1))` has a natural-number exponent (truncated subtraction). For `n > k+1` and `λ > 0`, the only case that any statement uses, it is `λ^m` under either reading.

The truth of Theorem 1 itself rests on the paper's proof, which is the authority. I checked the statement-level steps only: the reduction (A.3), propriety (A.4, with `pf:lem:coord`(b)), the list of dependencies at the end of A.9, and the Gamma computation (A.10). I did not re-check the lemmas.

## (c) No hypothesis beyond the paper (HQ addendum)

**Confirmed: the Spec carries no hypothesis that the paper does not assume.** The tables list every hypothesis of every statement.

### `PriorConditions k G κ κ' B₁ n₁` (Spec lines 89–95) against §3.2

| Field | Lean | Paper (theory.tex lines 56–61) | Relation |
|---|---|---|---|
| `prob` | for `n > k+1`, `G n` is a probability measure | (Λ0): for every n > k+1, G_n is a probability distribution … | equal |
| `pos` | for `n > k+1`, `G n (Iic 0) = 0` | (Λ0): … on (0, ∞) | equal |
| (none) | `G` is a fixed argument, chosen before `y` | (Λ0): … that does not depend on the data | equal, by construction |
| `window` | for `n ≥ n₁` and `n > k+1`: `exp(−B₁ n^{1/(2k+2)}) ≤ G n [ℓ_n, κ' n^{(2k+1)/2}]` | (Λ1): for every n ≥ n₁, the same inequality | equal: the paper's G_n exists only for n > k+1 |
| `support` | for `n > k+1`, `G n (Ioo 0 ℓ_n) = 0` | support condition, for every n > k+1 | equal |

- `ℓ_n = ell κ k n = κ · n^{(2k+1)/2}` and the upper end is `lamSeq κ' k n = κ' · n^{(2k+1)/2}`: the paper's.
- The window is closed and the support set is open, as in the paper.
- Nothing is asked of `G n` for `n ≤ k+1`.
- The requirements `κ > 0`, `κ' ≥ κ`, `B₁ ≥ 0` are hypotheses of `RandMainStatement` (line 121), with the paper's weak inequalities. `n₁` is any natural number.

So a sequence G_n that satisfies the paper's three conditions, extended to a measure on ℝ and extended in any way to `n ≤ k+1`, satisfies `PriorConditions`. The converse also holds.

### Every other hypothesis

| Statement | Hypotheses | Paper source | Beyond the paper? |
|---|---|---|---|
| `PosteriorFormStatement` (58–64) | `k+1 < n`; `τ ∈ (0,1)`; `σ > 0`; `G` a probability measure with `G (Iic 0) = 0`; `B` Borel | §3.1: n > k+1, τ ∈ (0,1), σ₀ > 0, G_n on (0, ∞), "every Borel set B" | no |
| `PosteriorProperStatement` (69–74) | the same, without `B` | §3.1 and A.4: "proper for every n > k+1 and every probability distribution G_n on (0, ∞)" | no |
| `RandMainStatement` (119–126) | `1 ≤ k`; `σ₀ > 0`; `κ > 0`; `κ ≤ κ'`; `B₁ ≥ 0`; `L > 0`; `f̲ > 0`; `PriorConditions`; `n ≥ n₀`; `τ ∈ (0,1)`; `DataHyp` | §3.1–3.3; `DataHyp` is unchanged from the fixed-penalty statements | no. Nothing is assumed on f̄ or V̄ |
| `TruncGammaStatement` (145–151) | `1 ≤ k`; `a₀, b₀, κ > 0`; `κ < κ'` | `pf:prop:exprior`: a₀, b₀, κ > 0, κ' > κ; A.1: r = k+1 ≥ 2 throughout | no (see the note on `1 ≤ k`) |
| `RandMainGammaStatement` (157–163) | `1 ≤ k`; `σ₀ > 0`; `κ > 0`; `κ < κ'`; `L > 0`; `f̲ > 0`; `a₀, b₀ > 0`; `n ≥ n₀`; `τ ∈ (0,1)`; `DataHyp` | last paragraph of A.10: "the chosen κ'", "for all a₀, b₀, κ > 0" | no |

**Note on `1 ≤ k` in `TruncGammaStatement`.** The proposition does not state it. It is the standing convention of Appendix A.1 and of §3.1 ("an order k ≥ 1"), so it is the paper's setting. The proof of the proposition does not use it, so it could be dropped; nothing requires that.

### Each Lean statement implies the paper's

- **Theorem 1.** Take the paper's data: for each n a law and a target that satisfy A, B and V* ≤ V̄, and priors G_n, n > k+1, that satisfy the three conditions.
  1. Extend G as above, so `PriorConditions` holds.
  2. `DataHyp` holds, by D1 and D2.
  3. `RandMainStatement` gives M, C before n₁, and n₀ before G, τ, the law and θ*.
  4. By `PosteriorFormStatement` and `PosteriorProperStatement`, `randPosterior` is the ratio of eq. `post-random`, with a denominator in (0, ∞).
  5. The `∫⁻` of the measurable, [0,1]-valued map y ↦ Π(far set | y) is the paper's expectation, and `ofReal (C · n^{−1/(2k+2)})` is exact because C > 0.

  This is the theorem with all of its dependency sentences.
- **Proposition `pf:prop:exprior`.** `truncGamma` is the paper's G_n (R10), so `TruncGammaStatement` is the proposition.
- **Section 3.2 and the last paragraph of A.10.** `RandMainGammaStatement` is that claim, for every κ' > κ.

Each of R1–R13, and each difference added in F1, is an equivalence or goes in the safe direction (Section (h)).

## (d) Findings

### F1 (minor, documentation). Four equivalent differences are missing from R1–R13

File: `lean/docs/RandLam_statements.md`, table of Section 3 (lines 48–62). None changes a statement. The order asks that every difference be listed, so I propose these rows.

| # | Difference | Class |
|---|---|---|
| R14 | **Domain of λ.** `mixWeight` integrates λ over all of ℝ against G; the paper integrates over (0, ∞). For λ ≤ 0, `randWeight` is not the paper's integrand: `ENNReal.ofReal (λ^m)` is 0 when λ < 0 and m is odd, and when m is even the factor e^{−λ‖Dθ‖₁} grows. Every statement assumes G((−∞, 0]) = 0, directly or through `PriorConditions.pos` for n > k+1, so the set λ ≤ 0 has G-measure zero and changes no integral. | Equivalent. |
| R15 | **Prior masses in `ℝ≥0∞`.** The window bound of (Λ1) and the bound c₁ n^{−a₀/2} of `TruncGammaStatement` compare a mass in `ℝ≥0∞` with `ENNReal.ofReal` of a real number. That number is positive: it is an exponential, or c₁ > 0 (which the statement asserts) times a positive power of n. So `ofReal` does not truncate. | Equivalent. |
| R16 | **Constants of (Λ1).** The paper's (Λ1) says "there exist κ' ≥ κ, B₁ ≥ 0 and n₁", and Theorem 1 then names them. In Lean they are arguments of `PriorConditions`, and κ > 0, κ' ≥ κ, B₁ ≥ 0 are hypotheses of `RandMainStatement`. | Equivalent. |
| R17 | **k ≥ 1 in the Gamma statements.** `TruncGammaStatement` assumes 1 ≤ k. The proposition does not say so itself; it is the standing convention r = k+1 ≥ 2 of Appendix A.1. The proof of the proposition does not use it. | Equivalent (the paper's setting). |

Where each one sits in the Spec:

- R14: lines 39–45 (`randWeight`, `mixWeight`), with the hypotheses on lines 60, 71 and 91.
- R15: lines 93 and 149.
- R16: lines 88–89 and 121.
- R17: lines 146 and 158.

R3 also needs one word changed, because of R14. In line 52, replace

> The integrand is λ^m e^{⋯}, exactly the paper's.

by

> For λ > 0 the integrand is λ^m e^{⋯}, exactly the paper's (R14 covers λ ≤ 0).

### F2 (nit). R7 is "Equivalent", not "Weaker hypothesis"

File: `lean/docs/RandLam_statements.md` line 56. The paper's Assumption B asks only for f̄ < ∞ (theory.tex line 42) and does not assume f̄ > 0, so Lean and the paper agree here. The direction stated is safe; only the label is off. Replace the class cell by

> Equivalent. The paper's Assumption B asks only for f̄ < ∞, and its n₁ is any index. Values of f̄ or V̄ with no admissible law give an empty class (D17).

### F3 (nit). "origin/main 8b6f8ad" is now out of date as a pointer

Files: `lean/BQTF/RandLam/Spec.lean` line 7 (comment) and `lean/docs/RandLam_statements.md` line 4. `origin/main` is now `b85a347`. The paper files are identical at `8b6f8ad` and at `b2a5d4b`, so the content is right. Replace "origin/main 8b6f8ad" by "commit 8b6f8ad" in both places. In the Spec this is a comment-only change.

## (e) Per-statement tables

### Definitions

| Paper | Lean (Spec line) | Relation | Evidence |
|---|---|---|---|
| Integrand of eq. `post-random`: λ^m exp{−σ₀⁻¹∑ρ_τ(y_i−θ_i) − λ‖Dθ‖₁}, m = n−k−1 | `randWeight` (39–40) | equal for λ > 0 and n > k+1 | `postWeight` is the exponential (`BQTF/Spec.lean` line 70); only the check loss is divided by σ; `ofReal a · ofReal b = ofReal (ab)` for a ≥ 0 |
| ∫ (integrand) G_n(dλ) | `mixWeight` (44–45) | equal, by R14 | the integrand is continuous in λ, so the `∫⁻` is a true integral |
| Π(B ∣ y), eq. `post-random` | `randPosterior` (51–53) with `PosteriorFormStatement` | equal for Borel B | Tonelli (R1). The value can be ∞ only on ker D, a Lebesgue-null set |
| (Λ0), (Λ1), support condition | `PriorConditions` (89–95) | equal | Section (c) |
| Gamma(a₀, b₀n^{−(k+1)}) conditioned on λ ≥ ℓ_n (eq. `hyperpriors`) | `truncGamma` (133–134) | equal for n ≥ 1 | Mathlib `gammaPDFReal a r x = r^a/Γ(a) · x^{a−1} e^{−rx}` for x ≥ 0: shape a, rate r. `cond μ s = (μ s)⁻¹ • μ.restrict s` |
| c₁ = (b₀κ)^{a₀}{(κ'/κ)^{a₀}−1}e^{−b₀κ'}/Γ(a₀+1) | `gammaWindowConst` (138–139) | equal | real powers with positive bases; the expression parses as (product)/Γ(a₀+1) |

### `PosteriorFormStatement` (58–64)

| Paper | Lean | Relation |
|---|---|---|
| Π(B ∣ y) = ∫₀^∞∫_B … dθ G_n(dλ) / ∫₀^∞∫_{ℝⁿ} … dθ G_n(dλ) | `randPosterior … B = (∫⁻ λ, ∫⁻ θ in B, …) / (∫⁻ λ, ∫⁻ θ, …)` | equal (R1, R14) |

The identity holds for every s-finite G and all real τ, σ, by Tonelli alone. The left side is `Z⁻¹ · ∫_B mixWeight` and the right side is the same product after the swap, whatever the value of Z. So no hypothesis is at risk of being too weak, and there is no corner where it fails.

### `PosteriorProperStatement` (69–74)

| Paper | Lean | Relation |
|---|---|---|
| 0 < ∫G_n(dλ) N_λ(ℝⁿ) < ∞ for every y (A.4) | `0 < Z ∧ Z < ∞`, Z = `∫⁻ θ, mixWeight` | equal: the two integrals differ by Tonelli and by the positive factor j_n⁻¹2^{−m}e^{∑ρ_τ(Z_i)} |
| "the posterior Π(· ∣ y) is proper" | `IsProbabilityMeasure (randPosterior …)` | equal; it follows from 0 < Z < ∞ |
| "The support condition is not needed" | no support hypothesis | equal |

True on the whole domain: after the change of variable of A.3, `pf:eq:uniform-proper` bounds λ^m∫exp{…}dθ uniformly in λ > 0, and the integrand is positive on a set of G-measure one.

### `RandMainStatement` (119–126) with `RandConclusion` (103–107)

| Paper (`thm:contraction`) | Lean | Relation |
|---|---|---|
| k ≥ 1; σ = σ₀ > 0 fixed | `1 ≤ k`, `0 < σ₀` | equal |
| y_i independent, A and B, V* ≤ V̄ | `DataHyp`, law `Measure.pi μ` | equal (D1, D2, D15) |
| G_n satisfies (Λ0), (Λ1), support condition with κ, κ', B₁, n₁ | `PriorConditions k G κ κ' B₁ n₁` | equal |
| there exist M, C > 0 and n₀ | `∃ M C, 0 < M ∧ 0 < C ∧ ∀ n₁, ∃ n₀` | equal, with the dependencies below |
| E_{θ*} Π(Δ²_n(θ−θ*) > M n^{−(2k+1)/(2k+2)} ∣ y) ≤ C n^{−1/(2k+2)} | `∫⁻ y, randPosterior … (farSet k θs M) ∂(pi μ) ≤ ofReal (C · massRate k n)` | equal (D18); strict `>` in `farSet` |
| measurability (A.1, A.4) | `Measurable (fun y => …)` | Lean states it in the conclusion (R13) |

### `TruncGammaStatement` (145–151)

| Paper (`pf:prop:exprior`) | Lean | Relation |
|---|---|---|
| c₁ > 0 | `0 < gammaWindowConst …` | equal |
| for every n > r: G_n([ℓ_n, κ'n^{r−1/2}]) ≥ c₁ n^{−a₀/2} | `∀ n, k+1 < n → ofReal (c₁ · n^{−a₀/2}) ≤ truncGamma … (Icc …)` | equal (R15) |
| (Λ0), support condition; (Λ1) with B₁ = 1 and n₁ = n₁(a₀, b₀, κ, κ', r) | `∃ n₁, PriorConditions k (truncGamma a₀ b₀ κ k) κ κ' 1 n₁` | equal; `∃ n₁` comes after exactly those five |

### `RandMainGammaStatement` (157–163)

| Paper (A.10, last paragraph) | Lean | Relation |
|---|---|---|
| every fixed σ₀ > 0; all a₀, b₀, κ > 0 | `0 < σ₀`, `0 < κ`, `0 < a₀`, `0 < b₀` | equal |
| M, C depend only on k, L, f̲, f̄, V̄, σ₀, κ and the chosen κ' | `∃ M C` after these and before `a₀ b₀` | equal, for every κ' > κ |
| n₀ depends also on a₀ and b₀ | `∃ n₀` after `a₀ b₀`, before n, τ, the law, θ* | equal |

It follows from `RandMainStatement` at B₁ = 1 and `TruncGammaStatement`, with the n₁ of the latter.

## (f) Quantifier order and dependencies

`RandMainStatement` reads: ∀ k, σ₀, κ, κ', B₁, L, f̲, f̄, V̄ · ∃ M, C · ∀ n₁ · ∃ n₀ · ∀ G · ∀ n ≥ n₀ · ∀ τ · ∀ μ, θ*.

| Paper claim (theory.tex line 77; end of A.9) | Encoded by | OK |
|---|---|---|
| M, C depend only on k, L, f̲, f̄, V̄, σ₀, κ, κ', B₁ | `∃ M C` directly after these nine | yes |
| n₀ depends only on these and n₁ | `∀ n₁, ∃ n₀` | yes |
| none depends on τ | τ quantified after n₀ (D13) | yes |
| uniform over the laws; none depends on θ* | μ, θ* quantified last | yes |
| nothing on G beyond (κ, κ', B₁, n₁) | G quantified after n₀ | yes |

The last row is the paper's "depend only on". The proof supports it: every threshold in A.9 is expressed through n₁ and the constants.

## (g) Truth on the whole domain, Lean traps, non-vacuity

### Edge cases

| Case | Result |
|---|---|
| k = 1 | r = 2, the paper's smallest order. Nothing degenerates. |
| κ = κ' | The window is the point {ℓ_n}, so (Λ1) asks for an atom there. Satisfiable (point mass at ℓ_n). The proof takes q = κ'/κ ≥ 1, so q = 1 is covered. |
| B₁ = 0 | (Λ1) says G_n(W) = 1 from n₁ on. Covered: B₂ = 0 in A.9. |
| n₁ = 0 or n₁ ≤ k+1 | The window bound is then asked at every n > k+1. An n₀ still exists. |
| n ≤ k+1; `G n` arbitrary there | Never needed: n₀ is existential and the proof takes it above k+1. The posterior statements carry `k+1 < n`. |
| V̄ < 0 | TV ≥ 0, so `DataHyp.signal` fails and the class is empty. True vacuously, for any M, C > 0. |
| f̄ ≤ 0, f̄ < f̲, or f̲L > 1/2 | The class is empty for n ≥ 1 (A and B at t = L; D13). True vacuously. |
| σ₀ ≠ 1 | Only the check loss is divided by σ₀; λ^m and the penalty are not rescaled, as in eq. `post-random`. The reduction of A.3 gives constants that are functions of the nine listed ones. |
| G_n with a heavy upper tail, even ∫λ^m dG_n = ∞ | `mixWeight` is ∞ only on ker D, a null set. Z is finite by the uniform bound. The paper puts no condition on the upper tail. |
| a₀ < 1, a₀ = 1, a₀ > 1 | The bound uses ∫t^{a₀−1}dt exactly, with e^{−t} ≥ e^{−b₀κ'} on the window (n ≥ 1). No monotonicity of the density is used. Check at a₀ = b₀ = 1: the exact mass 1 − e^{−x}, x = (κ'−κ)n^{−1/2}, is at least x e^{−x} ≥ (κ'−κ)e^{−κ'}n^{−1/2} = c₁n^{−1/2}. |
| Conditioning set of mass 0 or ∞ | For n ≥ 1 and a₀, b₀ > 0 the Gamma measure is a probability measure with a positive density on (0, ∞), so the mass of [ℓ_n, ∞) is in (0, 1]. At n = 0 the rate is `0^{−(k+1)} = 0` and `truncGamma` is the zero measure; no statement uses n = 0. |

### Lean traps

| Trap | Where | Result |
|---|---|---|
| Z = 0 or ∞ in `ℝ≥0∞` | `randPosterior` (53) | Zero measure in both cases. Excluded where it matters by `PosteriorProperStatement`. `PosteriorFormStatement` holds in every case. |
| ℕ subtraction `n − (k+1)` | `randWeight` (40) | Equals m for n > k+1, and 0 otherwise. It agrees with the paper's m = max(n−k−1, 0) in methodology.tex line 16. |
| `ENNReal.ofReal` truncation | 40, 93, 107, 149 | Line 40: only for λ < 0 (R14). Lines 93, 107, 149: positive arguments (R15, D18). |
| `Real.rpow` at 0 or a negative base | `ell`, `lamSeq`, `massRate`, the Gamma rate, n^{−a₀/2}, c₁ | Bases are n > 0, b₀κ > 0, κ'/κ > 0. The base is 0 only at n = 0. |
| Lower integral of a non-measurable function | `mixWeight`, Z, the two sides of `PosteriorFormStatement`, `RandConclusion` | Every integrand is measurable: `randWeight` is jointly continuous in (y, θ, λ), partial integrals of a jointly measurable function are measurable, and the map in y is asserted measurable in the conclusion. |
| `Real.Gamma` | c₁; Mathlib's density | Γ(a₀+1) > 0 and Γ(a₀) > 0 for a₀ > 0. |
| `gammaMeasure` convention | `truncGamma` | `gammaMeasure a r`: shape a, rate r. Matches the paper's Gamma(shape, rate) (A.1). |
| `ProbabilityTheory.cond` | `truncGamma` | Normalized restriction, a probability measure when the mass is in (0, ∞). `cond (Ioo 0 ℓ_n) = 0` and `cond (Iic 0) = 0`, because ℓ_n > 0. |

### Non-vacuity

The hypotheses can hold together.

- **Data.** `dataHyp_unif` (`lean/BQTF/NonVacuity.lean` line 88, proved) gives `DataHyp k n τ` for every k, n and τ ∈ (0,1), with uniform data, a constant target, f̲ = f̄ = 1, V̄ = 0 and any 0 ≤ L ≤ min(τ, 1−τ).
- **Prior.** The point mass at ℓ_n satisfies `PriorConditions` for every 0 < κ ≤ κ', B₁ ≥ 0 and n₁: it is a probability measure, ℓ_n > 0 for n ≥ 1, the window contains ℓ_n, and (0, ℓ_n) does not.
- **Gamma statements.** Their hypotheses are plain inequalities on constants.

No Lean module proves non-vacuity for this Spec yet. The doc says one is planned (Section 4); the two witnesses above are enough for it.

## (h) R1–R13 and the carried D-items

| # | Stated class | My check |
|---|---|---|
| R1 | Equivalent (to be proved) | Correct. Tonelli for a nonnegative, jointly measurable integrand and an s-finite G. |
| R2 | Equivalent (to be proved) | Correct. For Z = 0 the density is 0 almost everywhere, so the result is also the zero measure. |
| R3 | Equivalent | Correct for λ > 0. Wording fix in F1. |
| R4 | Equivalent | Correct. |
| R5 | Equivalent | Correct. |
| R6 | Equivalent | Correct (Section (f)). |
| R7 | Weaker hypothesis | Safe. The label should be "Equivalent" (F2). |
| R8 | Equivalent | Correct. |
| R9 | Equivalent | Correct, including the remark on (−∞, ℓ_n). |
| R10 | Equivalent | Correct. Shape and rate confirmed in the Mathlib source; the n = 0 remark is right. |
| R11 | Equivalent | Correct. |
| R12 | Equivalent | Correct. The derivation from the other two statements is valid. |
| R13 | Stronger conclusion | Correct. The paper asserts the same measurability, so in substance it is equal. |

Carried items D1, D2, D3, D4, D13, D15, D16, D17, D18, D19 apply as the doc says. D14 does not apply: no `0 < n₀` is asserted here, and none is needed.

## (i) Not settled by machine

- **UNSURE (not run).** No Lean was run. The elaboration facts of Section (b) are from the source.
- **UNSURE (not re-proved).** The truth of `RandMainStatement` rests on the paper's proof. I checked that the statement is the paper's theorem with its dependency claims, not the lemmas behind it.
- The identities in the tables (Tonelli, the Gamma change of variable, the properness bound) are argued by hand.

## (j) Commands run

Read-only, in the repository root. No Lean, no build.

```
git log --oneline -3
sha256sum lean/BQTF/RandLam/Spec.lean        # 298d7fbd6ad0e945ec19e1c6386138d1506527f50e04618da303543e102720a5
git rev-parse origin/main                    # b85a3477087ec9f57213d519eac0d3bc7a2ad189
git diff --stat b2a5d4b HEAD -- lean/BQTF/RandLam/Spec.lean lean/docs/RandLam_statements.md lean/BQTF/Spec.lean   # empty
git diff --stat 8b6f8ad HEAD -- paper/       # empty
grep -n "mathlib" -A6 lean/lake-manifest.json   # rev 065356127b1dc0016f66b7283ce0ce2c4055aa55
```

The Mathlib definitions were read with `grep` in a built copy of the project outside the repository, which pins the same Mathlib revision.
