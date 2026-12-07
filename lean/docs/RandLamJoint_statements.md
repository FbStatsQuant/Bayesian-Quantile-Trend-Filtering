# Theorem 2 (joint levels, random penalties): statements and differences

Module: `BQTF/RandLamJoint/Spec.lean`. It holds statements only (rule L2); no proofs.
Source: the paper at commit 78a2d78:
- the statement of Theorem 2 (`thm:joint`), the joint posterior (eq. `joint-post`) and the constants display after the theorem, in `paper/sections/theory.tex` §3.4;
- the proof, in Appendix A.12 (`pf:sec:joint`) of `paper/sections/appendix_theory.tex`, with A.1 for notation.

The module is new (rule L1). It imports `BQTF/RandLam/Spec.lean` and reuses `randWeight`, `mixWeight` and `PriorConditions` from it, and `orderSet` (𝒞), `LevelGrid`, `jointFarSet`, `DataHyp` and `massRate` from `BQTF/Spec.lean`. Their meaning, and the differences that come with them, are in `docs/RandLam_statements.md` (R1–R18) and `docs/statements.md` (D1–D19).

## 1. Setting in plain language

- **Levels.** J ≥ 2 quantile levels τ_0 < ⋯ < τ_{J−1} in (0, 1) (the paper indexes them 1, …, J). `LevelGrid J τ gmin` says that each τ_j is in (0, 1), the levels increase, and every consecutive spacing τ_{j+1} − τ_j is at least gmin.
- **Data.** One data vector y = (y_0, …, y_{n−1}), independent coordinates with laws μ_i; the data law is `Measure.pi μ`. For each level j, θ*_j is the vector of τ_j-quantiles, and `DataHyp k n (τ j) μ (θs j) L fl fu Vb` holds at every level, with the same constants.
- **Trends.** Θ = (θ_0, …, θ_{J−1}) ∈ (ℝⁿ)^J, written `Θ : Fin J → Fin n → ℝ` with `Θ j = θ_j`. The non-crossing set 𝒞 = `orderSet J n` is {Θ : θ_{i,0} ≤ ⋯ ≤ θ_{i,J−1} for every i} (weak inequalities, eq. `joint_order`).
- **Integrand of level j.** Ψ_j(θ, λ) = `randWeight (τ j) (σ j) k n y θ λ` = λ^m exp{−σ_j⁻¹ ∑_i ρ_{τ_j}(y_i − θ_i) − λ‖Dθ‖₁}.
- **Penalties.** λ_0, …, λ_{J−1} independent, each with the prior G (the paper's G_n); their joint law is `Measure.pi (fun _ => G)` (the paper's G_n^⊗).
- **Joint posterior.** `randJointPosterior τ σ G k n y` is the measure on (ℝⁿ)^J with density Θ ↦ ∏_j ∫ Ψ_j(θ_j, λ) G(dλ) (`jointMixWeight`) on 𝒞, divided by its total integral over 𝒞. On a Borel B it is Π_𝒞(B | y) of eq. `joint-post`.

## 2. Map from the paper to Lean

| Paper | Lean `Prop` | Plain statement |
|---|---|---|
| eq. `joint-post` (§3.4); the trend marginal of eq. `pf:eq:joint` (A.12), with the same normalizer | `randJointPosterior`, `JointPosteriorFormStatement` | For n > k+1, τ_j ∈ (0,1), σ_j > 0, G a probability distribution on (0, ∞), and every Borel B ⊆ (ℝⁿ)^J: Π_𝒞(B \| y) = ∫ G^⊗(dλ) ∫_{B∩𝒞} ∏_j Ψ_j(θ_j, λ_j) dΘ / ∫ G^⊗(dλ) ∫_𝒞 ∏_j Ψ_j(θ_j, λ_j) dΘ. |
| §3.4 ("it is proper for every n > k+1 …"); Proposition `pf:prop:proper`(a) | `JointPosteriorProperStatement` | Under the same hypotheses, for every y, the normalizing integral over 𝒞 is in (0, ∞) and Π_𝒞(· \| y) is a probability measure. |
| Theorem 2 (`thm:joint`) | `RandJointStatement` (with `RandJointConclusion`) | See below. |

**`RandJointStatement` (Theorem 2).** For every k ≥ 1, J ≥ 2, scales σ_{0j} > 0, κ > 0, κ' ≥ κ, B₁ ≥ 0, L > 0, f̲ > 0 and all reals f̄, V̄, there are M > 0 and C > 0 such that for every gmin > 0 and every n₁ there is n₀ such that the following holds. For every sequence of priors G with `PriorConditions k G κ κ' B₁ n₁`, every n ≥ n₀, every level grid τ with consecutive spacings ≥ gmin, and every law μ and targets θ*_j with `DataHyp` at every level:
- y ↦ Π_𝒞(max_j Δ²_n(θ_j − θ*_j) > M n^{−(2k+1)/(2k+2)} | y) is measurable, and
- E_{θ*} Π_𝒞(max_j Δ²_n(θ_j − θ*_j) > M n^{−(2k+1)/(2k+2)} | y) ≤ C n^{−1/(2k+2)},

where Π_𝒞 is the joint posterior at scales σ_{0j} with independent penalties, each with prior G n.

## 3. Differences from the paper

Classes as in `docs/RandLam_statements.md`: **Equivalent**, **Weaker hypothesis**, **Stronger conclusion**, and **Scope** (a part of the paper's text that is not formalized). The differences R1–R18 and D1–D19 carry over where they concern the shared definitions: the λ-domain and constant factors of `randWeight` (R3, R14), the encoding of (Λ0), (Λ1) and the support condition (R4–R6, R9, R15, R16), f̄, V̄ and n₁ (R7), measurability in the conclusion (R13, D3), and D1, D2, D9, D15–D19.

| # | Difference | Class |
|---|---|---|
| J1 | **Order of integration and independence.** `randJointPosterior` has the unnormalized density Θ ↦ ∏_j ∫ Ψ_j(θ_j, λ) G(dλ) on 𝒞 (divided by its integral over 𝒞) (each λ_j integrated inside, level by level). The paper's eq. `joint-post` integrates Θ inside G^⊗(dλ). `JointPosteriorFormStatement` states that the two agree on every Borel set; this is Tonelli's theorem with the product structure of G^⊗, the first equality of eq. `pf:eq:tonelli`. | Equivalent (proved: `joint_posterior_form`, `RandLamJoint/Posterior.lean`). `randJointPosterior` is a measure on trends: the trend marginal of the paper's law `pf:eq:joint` of (Θ, λ), with the same normalizer; events involving the penalties are outside its type. |
| J2 | **Normalization.** The normalizing integral over 𝒞 sits in `ℝ≥0∞`, as in R2. Propriety is the separate `JointPosteriorProperStatement`, proved (`joint_posterior_proper`, `RandLamJoint/Posterior.lean`), not assumed. By Tonelli its normalizer is that of the full law `pf:eq:joint`, so it also shows that the paper's (Θ, λ) law is proper. It needs neither (Λ1) nor the support condition, as in Proposition `pf:prop:proper`. | Equivalent (proved). |
| J3 | **The joint law of the penalties.** G^⊗ is `Measure.pi (fun _ : Fin J => G)`: independent penalties, each with the same prior G, as in the theorem. A shared penalty is not covered, as in the paper's Remark (Scope). | Equivalent. |
| J4 | **Common prior and constants.** One sequence G with `PriorConditions k G κ κ' B₁ n₁` serves every level, and `DataHyp` holds at every level with the same (L, f̲, f̄, V̄), as the theorem assumes. | Equivalent. |
| J5 | **Spacing.** "n₀ depends on the levels only through their smallest spacing" is encoded by a lower bound gmin > 0 on the consecutive spacings (`LevelGrid`, as D6), quantified after ∃ M C and before ∃ n₀. τ is quantified after n₀. Apply the statement with gmin = min_j(τ_{j+1} − τ_j). One n₀ then serves every grid with spacing at least gmin. | Stronger conclusion (safe; true by the paper's proof). |
| J6 | **Quantifier order.** ∃ M C comes before gmin and n₁, so M and C depend only on k, J, L, f̲, f̄, V̄, σ_{0j}, κ, κ', B₁, and not on the levels, as the theorem states. ∃ n₀ comes after gmin and n₁ and before G, n, τ, the law and θ*. Nothing depends on G beyond (κ, κ', B₁, n₁). | Equivalent. |
| J7 | **J ≥ 2** in `RandJointStatement`, as in the theorem (J = 1 is Theorem 1, `RandMainStatement`). | Equivalent. |
| J8 | **The event.** `jointFarSet` is {Θ : ∃ j, Δ²_n(θ_j − θ*_j) > M n^{−(2k+1)/(2k+2)}}, the paper's "max_j … >", as D9. | Equivalent for J ≥ 1. |
| J9 | **Posterior statements for every J and any levels.** `JointPosteriorFormStatement` and `JointPosteriorProperStatement` hold for every J : ℕ and every k : ℕ with k+1 < n, with the levels only in (0,1) (not ordered); the paper states them for its setting (J ≥ 2, ordered levels, k ≥ 1). | Weaker hypothesis. |
| J10 | **Measurability.** `RandJointConclusion` asserts that y ↦ Π_𝒞(U_M \| y) is measurable, as Proposition `pf:prop:proper`(b) does. | Stronger conclusion. |
| J11 | **The constants display after Theorem 2** (M = max_j M_{(j)}, C = ∑_j(2C_{(j)} + c_{(j)}), with c_{(j)} explicit, in terms of the constants of Theorem 1 at each level) is not formalized. `RandJointStatement` asserts the theorem (theory.tex l.123–129): M and C exist, with the dependence the theorem states. **The constants display (theory.tex l.131–135) and the explanation of M, C and c_{(j)} in the paragraph at theory.tex l.139 are not machine-checked; they rest on the paper's proof and on TD's T33 review.** HQ ruled this Scope on 2026-12-07. | Scope (HQ ruling 2026-12-07). |
| J12 | **The levels may change with n.** τ is quantified after n, so the level grid may differ from one n to the next, provided every consecutive spacing stays at least the fixed gmin. The paper requires that "the number of levels and the levels themselves do not change with n" (§3.4) and its Remark (Scope) says the levels are fixed. J is fixed in Lean too. A grid that becomes finer as n grows is still not covered, because gmin is chosen before n. | Weaker hypothesis. True by the paper's proof: the levels enter n₀ only through the spacing, and M and C not at all. |
| J13 | **The explicit bound of Proposition `pf:prop:proper`(a) and part (b) for Π_j and Π^⊗.** The proposition states 0 < 𝒵_𝒞 ≤ ∏_j 𝒵_j ≤ ∏_j C_{ev,j} with an explicit product, and part (b) states measurability in y for Π_j, Π^⊗ and Π_𝒞. `JointPosteriorProperStatement` states 0 < 𝒵_𝒞 < ∞ (𝒵_𝒞 is also the normalizer of the paper's (Θ, λ) law, by Tonelli; J2) and that Π_𝒞 is a probability measure, which is the claim of §3.4 ("it is proper"). Measurability of y ↦ Π_𝒞(U_M ∣ y) is in `RandJointConclusion` (J10). The chain of bounds, with the constant j_n, is a step of the proof and is not stated. | Scope. |
| J14 | **"The product of the J single-level posteriors, conditioned on 𝒞".** §3.4 states this after eq. `joint-post`; it is Lemma `pf:lem:tp`(c), eq. `pf:eq:tp`: Π_𝒞(B ∣ y) = Π^⊗(B ∩ 𝒞 ∣ y)/Π^⊗(𝒞 ∣ y). The Spec does not state it. `randJointPosterior` is defined as the product density on 𝒞, normalized, with the per-level normalizers cancelled (as D5). | Scope for the Spec. It is proved as part of the internal `ProductInterface` (`RandLamJoint/Interfaces.lean`), not as an audited Spec statement. |

## 4. Non-vacuity

Proved: `dirac_uniform_joint_hyps` (`RandLamJoint/NonVacuity.lean`) shows that all hypotheses of `RandJointStatement` hold together at J = 2, with uniform data on [0, 1], levels (1/4, 3/4) (spacing 1/2, `levelGrid_tauGrid`), constant targets θ*_{ij} = τ_j, L = 1/4, f̲ = f̄ = 1, V̄ = 0 (`joint_hyps_satisfiable`), and the point mass at ℓ_n as G n (`priorConditions_dirac`). `rand_joint_theorem_uniform` (`RandLamJoint/Final.lean`) applies the proved theorem to this example unconditionally.

A hand example for general J (not machine-checked): uniform data, levels τ_j = (j+1)/(J+1) (spacing 1/(J+1)), constant targets θ*_{ij} = τ_j, L = 1/(J+1), f̲ = f̄ = 1, V̄ = 0, and the same point-mass prior.
