# Statement audit: Theorem 2 with random penalties (`BQTF/RandLamJoint/Spec.lean`)

Auditor: Fable 5.2 (standing independent statement auditor). Date: 2026-12-07. Rule L2, step 2.

## (a) Verdict

**CLEAN WITH NITS.** Findings: 0 blocker, 0 major, 1 minor (documentation), 2 nits. No finding asks for a change to a Lean statement or definition.

- The three `Prop`s assume what the paper assumes, or less, and conclude what Theorem 2 and §3.4 claim, or more.
- The Spec carries no hypothesis that the paper does not assume (Section (c)).
- The quantifier order encodes every dependency claim of the theorem. In particular M and C are fixed before the spacing bound and before n₁.
- I found no point of the stated domains where a statement is false, including every edge case in the order.
- J1–J11 all go in the safe direction. Three differences are missing from the list (F1), and one class label is off (F2).
- J11: my opinion is in Section (h). In short, leaving the display out is acceptable for Theorem 2, and a faithful statement of it exists if HQ wants one.

## (b) Scope and method

| Item | Version |
|---|---|
| `lean/BQTF/RandLamJoint/Spec.lean` | commit `5291d2d`, SHA-256 `515e5e89…b1845e` |
| `lean/docs/RandLamJoint_statements.md` | commit `5291d2d`, SHA-256 `b9a6aa88…b37b74` |
| `paper/sections/theory.tex` §3.4, `appendix_theory.tex` A.12, `methodology.tex` eq. `joint_order` | `git diff 78a2d78 HEAD -- paper/` is empty, so the files read are those of `78a2d78` |
| `lean/BQTF/RandLam/Spec.lean` | since my audit of 12-06 (`b2a5d4b`): comment changes only (`git diff`), no definition or statement changed |
| `lean/BQTF/Spec.lean` | unchanged |

I read the paper and the Spec before the difference list. **No Lean was run**, as ordered; elaboration facts are from the source and from LD's statement that the module compiles. The truth of `RandJointStatement` rests on the paper's proof (A.12), which is the authority. I followed that proof step by step for the dependencies of M, C and n₀, and did not re-check Lemma `pf:lem:sup` or the lemmas behind Theorem 1.

`lean/BQTF/RandLamJoint/Interfaces.lean` is an untracked file in the working tree. It is not part of the target and I did not read it.

## (c) No hypothesis beyond the paper

**Confirmed.** The table lists every hypothesis of the three statements.

| Statement | Hypothesis (Spec line) | Paper source | Beyond the paper? |
|---|---|---|---|
| `JointPosteriorFormStatement` (55–63) | `k+1 < n` | A.12: n > r | no |
| | `τ_j ∈ (0,1)` for every j; no order | §3.4: 0 < τ₁ < ⋯ < τ_J < 1 | no; weaker (J9) |
| | `σ_j > 0` | σ_{0j} > 0 | no |
| | `G` a probability measure, `G (Iic 0) = 0` | Lemma `pf:lem:tp`: G_n a probability distribution on (0, ∞) | no |
| | `B` Borel | "for every Borel set B ⊂ (ℝⁿ)^J" | no |
| | every `J : ℕ`, every `k : ℕ` | J ≥ 2, k ≥ 1 | no; weaker (J9) |
| `JointPosteriorProperStatement` (69–75) | the same, without `B` | Proposition `pf:prop:proper` | no; weaker (J9) |
| `RandJointStatement` (103–111) | `1 ≤ k` | §3.1: k ≥ 1 | no |
| | `2 ≤ J` | "J ≥ 2" | no |
| | `σ₀ j > 0` for every j | "σ_j = σ_{0j} > 0 fixed" | no |
| | `0 < κ`, `κ ≤ κ'`, `0 ≤ B₁` | §3.2: κ > 0, κ' ≥ κ, B₁ ≥ 0 | no |
| | `0 < L`, `0 < f̲`; nothing on f̄, V̄ | Assumptions A and B | no |
| | `0 < gmin` and `LevelGrid J τ gmin` | τ₁ < ⋯ < τ_J in (0,1); the smallest spacing of J ≥ 2 increasing levels is positive | no: take gmin = min_j(τ_{j+1} − τ_j) |
| | `PriorConditions k G κ κ' B₁ n₁` | (Λ0), (Λ1), support condition with κ, κ', B₁, n₁ | no (equal, audited 12-06) |
| | `n₀ ≤ n` | "for all n ≥ n₀" | no |
| | `DataHyp k n (τ j) μ (θs j) L fl fu Vb` for every j | independence; A and B at every level with the same L, f̲, f̄; V*_j ≤ V̄ | no (D1, D2) |

The paper also requires that the levels do not change with n. Lean does not (F1, row J12), so here Lean assumes less.

**Each Lean statement implies the paper's.**

- **Theorem 2.** Take the paper's data: J ≥ 2 fixed levels, laws with A, B and V*_j ≤ V̄ at every level, scales σ_{0j} > 0, and priors G_n with the three conditions.
  1. Put gmin = min_j(τ_{j+1} − τ_j) > 0, so `LevelGrid` holds.
  2. Extend G to n ≤ k+1 in any way, so `PriorConditions` holds.
  3. `RandJointStatement` gives M, C before gmin and n₁, and n₀ before G, τ, the law and θ*.
  4. By the Form and Proper statements, `randJointPosterior` is the ratio of eq. `joint-post`, with a denominator in (0, ∞).
  5. `jointFarSet` is the event "max_j … > M n^{−(2k+1)/(2k+2)}" for J ≥ 1, and `ofReal (C · n^{−1/(2k+2)})` is exact because C > 0.
- **Eq. `joint-post`.** The right side of `JointPosteriorFormStatement` is the paper's ratio. The penalties range over ℝ^J and the paper's over (0, ∞)^J; the difference has G^⊗-measure zero (R14).
- **Propriety.** Take B = everything in the Form statement. With the Proper statement its left side is 1, so the ratio D/D of the paper's normalizer is 1 in `ℝ≥0∞`. This forces D ∈ (0, ∞), which is the paper's 0 < 𝒵_𝒞 < ∞.

## (d) Findings

### F1 (minor, documentation). Three differences are missing from J1–J11

File: `lean/docs/RandLamJoint_statements.md`, table of Section 3 (lines 37–49). None requires a change to the Spec. I propose these rows.

| # | Difference | Class |
|---|---|---|
| J12 | **The levels may change with n.** τ is quantified after n, so the level grid may differ from one n to the next, provided every consecutive spacing stays at least the fixed gmin. The paper requires that "the number of levels and the levels themselves do not change with n" (§3.4) and its Remark (Scope) says the levels are fixed. J is fixed in Lean too. A grid that becomes finer as n grows is still not covered, because gmin is chosen before n. | Weaker hypothesis. True by the paper's proof: the levels enter n₀ only through the spacing, and M and C not at all. |
| J13 | **The explicit bound of Proposition `pf:prop:proper`(a) and part (b) for Π_j and Π^⊗.** The proposition states 0 < 𝒵_𝒞 ≤ ∏_j 𝒵_j ≤ ∏_j C_{ev,j} with an explicit product, and part (b) states measurability in y for Π_j, Π^⊗ and Π_𝒞. `JointPosteriorProperStatement` states 0 < 𝒵_𝒞 < ∞ and that Π_𝒞 is a probability measure, which is the claim of §3.4 ("it is proper"). Measurability of y ↦ Π_𝒞(U_M ∣ y) is in `RandJointConclusion` (J10). The chain of bounds, with the constant j_n, is a step of the proof and is not stated. | Scope. |
| J14 | **"The product of the J single-level posteriors, conditioned on 𝒞".** §3.4 states this after eq. `joint-post`; it is Lemma `pf:lem:tp`(c), eq. `pf:eq:tp`: Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y)/Π^⊗(𝒞 ∣ y). The Spec does not state it. `randJointPosterior` is defined as the product density on 𝒞, normalized, with the per-level normalizers cancelled (as D5). | Scope. |

Where each one sits:

- J12: `Spec.lean` line 108; paper `theory.tex` line 118 and lines 144–146.
- J13: `Spec.lean` lines 69–75; doc line 24 maps the statement to Proposition `pf:prop:proper`(a) without this limit.
- J14: `Spec.lean` lines 43–50; paper `theory.tex` line 116.

On J13, the Lean conclusion is equal to the paper's main-text claim and weaker than the proposition's display. I class it as Scope, not as a gap: the display is an intermediate bound, and Theorem 2 does not use its explicit value.

On J14, if HQ wants the sentence of §3.4 stated, this is a faithful form. It is a draft: not compiled, and it would need its own statement audit.

```lean
/-- **Product conditioned on `𝒞`** (§3.4; Lemma `pf:lem:tp`(c), eq. `pf:eq:tp`). -/
def JointPosteriorCondStatement : Prop :=
  ∀ (k n J : ℕ), k + 1 < n → ∀ (τ σ : Fin J → ℝ), (∀ j, 0 < τ j ∧ τ j < 1) → (∀ j, 0 < σ j) →
    ∀ (G : Measure ℝ), IsProbabilityMeasure G → G (Set.Iic 0) = 0 →
      ∀ (y : Fin n → ℝ) (B : Set (Fin J → Fin n → ℝ)), MeasurableSet B →
        randJointPosterior τ σ G k n y B =
          (Measure.pi fun j => randPosterior (τ j) (σ j) G k n y) (B ∩ orderSet J n) /
            (Measure.pi fun j => randPosterior (τ j) (σ j) G k n y) (orderSet J n)
```

It is true on that domain: each single-level normalizer is in (0, ∞) (`PosteriorProperStatement`), and Π^⊗(𝒞 ∣ y) > 0 by the open box in the proof of Lemma `pf:lem:tp`(c). The proof of Theorem 2 needs this identity anyway (Lemma `pf:lem:cond`).

### F2 (nit). J5 is "Stronger conclusion", not "Equivalent"

File: `lean/docs/RandLamJoint_statements.md` line 43. Lean's n₀ serves every grid whose spacings are at least gmin. The paper's sentence gives an n₀ for each value of the smallest spacing. Lean implies the paper (take gmin equal to the smallest spacing). The converse needs the n₀ of the paper to be bounded over all larger spacings, which the sentence does not say. It is true by the proof: the spacing enters only through g₀ = min{L, spacing/f̄} in the condition (max_l σ_{0l}) s_n ≤ g₀/2, which is easier for a larger spacing. D6 uses the label "Safe" for the same encoding. Replace the class cell by

> Stronger conclusion (safe). One n₀ serves every grid with spacings at least gmin; apply the statement with gmin = min_j(τ_{j+1} − τ_j). It holds because the spacing enters the proof only through g₀ = min{L, spacing/f̄}, and a larger g₀ makes the condition on n easier.

### F3 (nit). Non-vacuity at J = 2 is already proved; cite it

File: `lean/docs/RandLamJoint_statements.md` line 53. The doc gives a hand example for general J and says a module is planned. For J = 2 the hypotheses of `RandJointStatement` are already discharged by proved lemmas, for every k, n, κ' ≥ κ > 0, B₁ ≥ 0 and n₁:

- `levelGrid_tauGrid`: `LevelGrid 2 tauGrid (1/2)`, with levels (1/4, 3/4) (`BQTF/NonVacuity.lean`);
- `joint_hyps_satisfiable`: `DataHyp` at both levels with L = 1/4, f̲ = f̄ = 1, V̄ = 0 (same file);
- `priorConditions_dirac`: `PriorConditions` for the point mass at ℓ_n (`BQTF/RandLam/NonVacuity.lean`).

Add after the first sentence of Section 4:

> For J = 2 these hypotheses are already proved to hold together: `levelGrid_tauGrid` and `joint_hyps_satisfiable` (`BQTF/NonVacuity.lean`) with `priorConditions_dirac` (`BQTF/RandLam/NonVacuity.lean`).

## (e) Per-statement tables

### Definitions

| Paper | Lean (Spec line) | Relation | Evidence |
|---|---|---|---|
| Ψ_j(θ, λ) | `randWeight (τ j) (σ j) k n y θ λ` | equal for λ > 0 | audited 12-06 (R3, R14) |
| Ψ̄_j(θ) = ∫Ψ_j(θ, λ) G_n(dλ) ∈ (0, ∞] | `mixWeight (τ j) (σ j) G k n y θ` | equal | A.12, display before `pf:eq:joint` |
| ∏_j Ψ̄_j(θ_j) | `jointMixWeight` (39–41) | equal | a finite product in `ℝ≥0∞`; each factor is positive, so no 0·∞ occurs |
| 𝒞 (eq. `joint_order`, weak inequalities) | `orderSet J n` | equal | `BQTF/Spec.lean`, audited 12-02 |
| G_n^⊗, the J-fold product | `Measure.pi fun _ : Fin J => G` | equal | product measure on ℝ^J |
| dΘ on (ℝⁿ)^J | `volume` on `Fin J → Fin n → ℝ` | equal | the product of J copies of Lebesgue measure on ℝⁿ, as in `jointPosterior` |
| Π_𝒞(B ∣ y), eq. `joint-post` | `randJointPosterior` (47–50) with the Form statement | equal for Borel B | first equality of `pf:eq:tonelli` |

### `JointPosteriorFormStatement` (55–63)

| Paper | Lean | Relation |
|---|---|---|
| Π_𝒞(B ∣ y) = ∫∫_{B∩𝒞} ∏Ψ_j dΘ G^⊗(dλ) / ∫∫_𝒞 ∏Ψ_j dΘ G^⊗(dλ) | `randJointPosterior … B = (∫⁻ λ, ∫⁻ Θ in B ∩ orderSet J n, ∏ j, …) / (∫⁻ λ, ∫⁻ Θ in orderSet J n, ∏ j, …)` | equal (J1) |

The left side is 𝒵⁻¹ · ∫_{B∩𝒞} `jointMixWeight`, since restricting to 𝒞 and then to a Borel B is restricting to B ∩ 𝒞. The right side is the same product after Tonelli and the factorization of the integral of a product over a product measure. The identity therefore holds whatever the value of 𝒵, so it has no corner case.

### `JointPosteriorProperStatement` (69–75)

| Paper | Lean | Relation |
|---|---|---|
| 0 < 𝒵_𝒞 (Proposition `pf:prop:proper`(a)) | `0 < ∫⁻ Θ in orderSet J n, jointMixWeight …` | equal |
| 𝒵_𝒞 ≤ ∏𝒵_j ≤ ∏C_{ev,j} < ∞ | `… < ∞` | Lean keeps finiteness only (F1, J13) |
| the joint posterior is proper | `IsProbabilityMeasure (randJointPosterior …)` | equal for the law of Θ |
| neither (Λ1) nor the support condition is used | no such hypothesis | equal |

### `RandJointStatement` (103–111) with `RandJointConclusion` (84–88)

| Paper (`thm:joint`) | Lean | Relation |
|---|---|---|
| k ≥ 1, J ≥ 2, σ_{0j} > 0 fixed | `1 ≤ k`, `2 ≤ J`, `∀ j, 0 < σ₀ j` | equal |
| levels τ₁ < ⋯ < τ_J in (0,1), fixed | `LevelGrid J τ gmin`, τ after n | Lean assumes less (J5, J12) |
| A and B at each level, same L, f̲, f̄; V*_j ≤ V̄ | `∀ j, DataHyp k n (τ j) μ (θs j) L fl fu Vb` | equal (J4) |
| independent penalties, each with G_n; three conditions | `randJointPosterior … (G n)`, `PriorConditions` | equal (J3, J4) |
| there exist M, C > 0 and n₀ | `∃ M C, 0 < M ∧ 0 < C ∧ ∀ gmin, 0 < gmin → ∀ n₁, ∃ n₀` | equal, with the dependencies of Section (f) |
| E Π_𝒞(max_j Δ²_n(θ_j − θ*_j) > M n^{−(2k+1)/(2k+2)} ∣ y) ≤ C n^{−1/(2k+2)} | `∫⁻ y, randJointPosterior … (jointFarSet k θs M) ∂(pi μ) ≤ ofReal (C · massRate k n)` | equal (J8, D18) |
| measurability (Proposition `pf:prop:proper`(b)) | `Measurable (fun y => …)` | Lean states it in the conclusion (J10) |

## (f) Quantifier order and dependencies

`RandJointStatement` reads: ∀ k, J, σ₀, κ, κ', B₁, L, f̲, f̄, V̄ · ∃ M, C · ∀ gmin · ∀ n₁ · ∃ n₀ · ∀ G · ∀ n ≥ n₀ · ∀ τ · ∀ μ, θ*.

| Paper claim (theory.tex line 128; end of the proof in A.12) | Encoded by | OK |
|---|---|---|
| M, C depend only on k, J, L, f̲, f̄, V̄, σ_{01}, …, σ_{0J}, κ, κ', B₁ | `∃ M C` directly after these | yes |
| M, C do not depend on τ₁, …, τ_J | `∃ M C` before gmin and τ | yes |
| n₀ may also depend on n₁ | `∀ n₁, ∃ n₀` | yes |
| n₀ depends on the levels only through their smallest spacing | `∀ gmin, …, ∃ n₀`, τ after n₀ | yes (stronger form, F2) |
| uniform over the laws; nothing depends on θ* | μ, θ* quantified last | yes |
| nothing on G beyond (κ, κ', B₁, n₁) | G quantified after n₀ | yes |

Checked against the proof: by eq. `pf:eq:MC`, M and C are built from the single-level constants M^{(l)}, C^{(l)} and from c_{(l)}, none of which involves the levels, the spacing or n₁. The integer n₀ of eq. `pf:eq:n0` involves n₁ through the single-level thresholds, and the spacing only through g₀.

This differs from the fixed-penalty `JointStatement`, where `∃ M C n₀` comes after gmin (D6). The present order is the stronger one, and it is the one the current theorem states.

## (g) Truth on the whole domain, Lean traps, non-vacuity

### Edge cases

| Case | Result |
|---|---|
| J = 2 | The smallest case of the theorem. One spacing; g₀ = min{L, (τ₂ − τ₁)/f̄}. |
| Equal scales | κ̲ = σ₀κ, and every level has the setting of Theorem 1. |
| Distinct scales | The proof uses the common constant κ̲ = κ · min_l σ_{0l}; the conditions on G hold with κ̲/σ_{0l} ≤ κ at every level. M and C depend on the whole vector σ₀, which is quantified before them. |
| gmin larger than any feasible spacing, (J−1)·gmin ≥ 1 | `LevelGrid` has no solution, so the statement is vacuous for that gmin. Any n₀ works. |
| κ = κ', B₁ = 0, n₁ ≤ k+1 | As in Theorem 1 (audit of 12-06): covered. |
| n ≤ k+1; `G n` arbitrary there | Never needed in `RandJointStatement`: n₀ is existential. The Form and Proper statements carry `k+1 < n`. |
| V̄ < 0, f̄ ≤ 0, f̄ < f̲, or f̲L > 1/2 | The class of laws is empty for n ≥ 1; vacuous. Lemma `pf:lem:gap` asks for f̄ > 0, which A and B force when the class is not empty. |
| Form statement at J = 0 | The space is one point, 𝒞 is everything, both products are 1, and both sides equal the mass of B. True. |
| Form statement at J = 1 | 𝒞 is everything; the statement is `PosteriorFormStatement`. True. |
| Form statement, unordered levels | The order of the levels is not used. True. |
| Proper statement at J = 0 | 𝒵_𝒞 = 1. True. |
| Proper statement at J = 1 | 𝒵_𝒞 = 𝒵₁ ∈ (0, ∞) by `PosteriorProperStatement`. True. |
| Proper statement, unordered or repeated levels | 𝒵_𝒞 ≤ ∏𝒵_j < ∞, and 𝒵_𝒞 > 0 because 𝒞 contains the open box {j < θ_{ij} < j+1} and every Ψ̄_j is positive. Neither step uses the order. True. |
| Form and Proper statements at k = 0 | Single-level propriety holds for k = 0 and n ≥ 2 (R18); the joint argument is the same. True. |

### Lean traps

| Trap | Where | Result |
|---|---|---|
| 𝒵 = 0 or ∞ in `ℝ≥0∞` | `randJointPosterior` (49) | Zero measure in both cases. Excluded for n > k+1 by the Proper statement; in `RandJointStatement` its hypotheses hold for n ≥ n₀ (`LevelGrid.mem`, `σ₀ j > 0`, `PriorConditions`). The Form statement holds in every case. |
| `volume` on `Fin J → Fin n → ℝ` | 49–50, 60, 62, 73–74 | Product Lebesgue measure on (ℝⁿ)^J, the paper's dΘ. At J = 0 it is the unit mass on one point. |
| `Measure.pi fun _ => G` | 61, 63 | The J-fold product of G, defined without side conditions. The statements assume G is a probability measure, so it is the product probability measure. Integration is over ℝ^J; the part outside (0, ∞)^J has measure zero (R14). |
| Restriction to `orderSet` | 49–50, 60, 62 | `orderSet` is closed, hence Borel, so B ∩ 𝒞 is Borel and the set integrals are true integrals. Restricting to 𝒞 and then evaluating on B is integrating over B ∩ 𝒞. |
| `∫⁻` of a product | 60–63 | Each factor `randWeight` is finite and jointly continuous, so the product is measurable and finite. In `jointMixWeight` a factor is ∞ only where θ_j ∈ ker D, a Lebesgue-null set of Θ. |
| Lower integral in y | `RandJointConclusion` (86) | Measurability is asserted in the conclusion. |
| ℕ subtraction, `ofReal` | inside `randWeight`; line 88 | As audited on 12-06; `ofReal (C · massRate)` has a positive argument. |

### Non-vacuity

The hypotheses of `RandJointStatement` can hold together. At J = 2 this is already proved (F3). For general J ≥ 2 the doc's example is correct: uniform data on [0,1], levels τ_j = (j+1)/(J+1), constant targets, L ≤ 1/(J+1), f̲ = f̄ = 1, V̄ = 0 (`dataHyp_unif` gives each level), gmin = 1/(J+1), and the point mass at ℓ_n (`priorConditions_dirac`). The Form and Proper statements have plain hypotheses.

## (h) J11: the constants display after Theorem 2

**The claim.** `theory.tex` lines 131–135: Theorem 2 holds with M = max_j M_{(j)} and C = ∑_j (2C_{(j)} + c_{(j)}), with c_{(j)} = (5/16)(σ_{0j}κ')^{1/(k+1)} + 64/(σ_{0j}f̲)², where M_{(j)} and C_{(j)} are the constants of Theorem 1 at level τ_j and scale σ_{0j}, with κ̲/σ_{0j} in place of κ.

**Opinion: leaving it out of `RandJointStatement` is acceptable.** Three reasons.

1. The display is outside the theorem environment. Everything inside it (existence, the dependency list, uniformity) is encoded.
2. It has no literal counterpart in Lean. "The constants of Theorem 1" are, in `RandMainStatement`, existential: there are no named objects M_{(j)} and C_{(j)} to refer to.
3. The dependency claims that the display supports (M and C free of the levels and of n₁) are already in the quantifier order.

**It can still be stated faithfully, as a transfer statement.** The content of the display is: any constants that serve Theorem 1 at each level give constants for Theorem 2 by the max and the doubled sum. This is true by the paper's proof, which uses the single-level bound only through its conclusion, and Lemma `pf:lem:sup` for c_{(j)}. A draft (not compiled; it would need its own statement audit):

```lean
/-- The constants display after Theorem 2: single-level constants transfer to the joint bound. -/
def RandJointConstantsStatement : Prop :=
  ∀ (k : ℕ), 1 ≤ k → ∀ (J : ℕ) (hJ : 2 ≤ J) (σ₀ : Fin J → ℝ), (∀ j, 0 < σ₀ j) →
    ∀ (κ κ' B₁ L fl fu Vb : ℝ), 0 < κ → κ ≤ κ' → 0 ≤ B₁ → 0 < L → 0 < fl →
    ∀ (κu : ℝ), (∀ j, κu ≤ κ * σ₀ j) → (∃ j, κu = κ * σ₀ j) →   -- κu = κ · min_l σ₀ l
    ∀ (n₁ : ℕ) (Mj Cj : Fin J → ℝ) (Nj : Fin J → ℕ),
      (∀ j, ∀ (G : ℕ → Measure ℝ), PriorConditions k G (κu / σ₀ j) κ' B₁ n₁ →
        ∀ n, Nj j ≤ n → ∀ (τ : ℝ), 0 < τ → τ < 1 →
          ∀ (μ : Fin n → Measure ℝ) (θs : Fin n → ℝ), DataHyp k n τ μ θs L fl fu Vb →
            RandConclusion k n τ (σ₀ j) (G n) μ θs (Mj j) (Cj j)) →
      ∀ (M : ℝ), (∀ j, Mj j ≤ M) → ∀ (gmin : ℝ), 0 < gmin → ∃ n₀ : ℕ,
        ∀ (G : ℕ → Measure ℝ), PriorConditions k G κ κ' B₁ n₁ →
          ∀ n, n₀ ≤ n → ∀ (τ : Fin J → ℝ), LevelGrid J τ gmin →
            ∀ (μ : Fin n → Measure ℝ) (θs : Fin J → Fin n → ℝ),
              (∀ j, DataHyp k n (τ j) μ (θs j) L fl fu Vb) →
              RandJointConclusion k n τ σ₀ (G n) μ θs M
                (∑ j, (2 * Cj j + (5 / 16 * (σ₀ j * κ') ^ (1 / (k + 1 : ℝ)) + 64 / (σ₀ j * fl) ^ 2)))
```

Notes on this draft.

- It is stated for every M at least max_j M_j, which contains the paper's M = max_j M_j and avoids a `Finset.sup'`.
- A prior with `PriorConditions` at κ also satisfies them at κ̲/σ_{0j} ≤ κ, so the single-level hypothesis applies to the same G. This is the paper's remark that the conditions remain true when κ is decreased.
- `RandJointStatement` follows from it and `RandMainStatement`. So it is the natural main step of the proof, not extra work in kind.
- **Cost.** The explicit c_{(j)} needs the two event probabilities of Lemma `pf:lem:sup` with their explicit constants, 5/(4x) and 64/(f̲²nρ_n²). In the fixed-penalty development the matching Lean lemmas had existential constants (D10, D12). If the random-penalty interfaces are the same, the explicit form requires reworking them.
- **A cheaper middle form** replaces the explicit c_{(j)} by one existential constant c, chosen after the constants and before n₁, the witnesses and gmin: C = ∑_j 2·C_j + c. It records the structure of the display (the maximum, the factor 2, the sum) without the two numbers.

**Recommendation for HQ.** Accept J11 as Scope so that the proof of Theorem 2 is not held up. If the display should be machine-checked, add a transfer statement as a separate, add-only `Prop`: the explicit form if the localization and denominator interfaces already carry the constants 5/4 and 64, otherwise the middle form. The same ruling can cover J14.

## (i) J1–J11 and the carried items

| # | Stated class | My check |
|---|---|---|
| J1 | Equivalent (to be proved) | Correct. Tonelli and the factorization over the product measure. |
| J2 | Equivalent (to be proved) | Correct. See F1 (J13) for the explicit bound. |
| J3 | Equivalent | Correct. |
| J4 | Equivalent | Correct. |
| J5 | Equivalent | Safe; the label should be "Stronger conclusion" (F2). |
| J6 | Equivalent | Correct (Section (f)). |
| J7 | Equivalent | Correct. |
| J8 | Equivalent for J ≥ 1 | Correct; J ≥ 2 here. |
| J9 | Weaker hypothesis | Correct. Both statements are true at J = 0, J = 1, k = 0 and for unordered levels. |
| J10 | Stronger conclusion | Correct; the paper asserts the same measurability. |
| J11 | Scope | Correct as a description. Opinion in Section (h). |

Carried items: R3, R14, R4–R6, R9, R15, R16, R7, R13, D1, D2, D3, D9, D15–D19 apply as the doc says. D13 (τ after the constants) is covered here by J5 and J6. D14 does not apply: no `0 < n₀` is asserted, and none is needed.

## (j) Not settled by machine

- **UNSURE (not run).** No Lean was run. In particular, the two draft statements in F1 and Section (h) are not compiled.
- **UNSURE (not re-proved).** The truth of `RandJointStatement` rests on A.12. I checked the dependencies of M, C and n₀ through that proof, not Lemma `pf:lem:sup` or the proof of Theorem 1.
- The identities in the tables (Tonelli, the product factorization, the open box) are argued by hand.

## (k) Commands run

Read-only, in the repository root. No Lean, no build.

```
git log --oneline -4
git log -1 --format='%H %ad %s' -- lean/BQTF/RandLamJoint/Spec.lean   # 5291d2d464299231c80898421e8b89218d8a8066
sha256sum lean/BQTF/RandLamJoint/Spec.lean lean/docs/RandLamJoint_statements.md
git diff --stat 78a2d78 HEAD -- paper/                                 # empty
git diff b2a5d4b HEAD -- lean/BQTF/RandLam/Spec.lean                   # comments only
git diff --stat b2a5d4b HEAD -- lean/BQTF/Spec.lean                    # empty
grep -n "theorem priorConditions_dirac" lean/BQTF/RandLam/NonVacuity.lean
git status --short
```
