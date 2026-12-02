# Statement audit: the four Lean statements against the paper (Fable, 2026-12-02)

Auditor: Claude Fable 5.2, second independent statement auditor.
Repo commit audited: `ea1bee7` (branch `main`; later than `4f4816d`).
Scope: `MainStatement`, `MainStatementScale`, `JointStatement`, `JointStatementScale` in `lean/BQTF/Spec.lean`, against Theorems `thm:main` and `thm:joint` of `paper/sections/theory.tex`.

## (a) Verdict

**CLEAN WITH NITS.**

Each of the four Lean statements implies the corresponding paper statement. I found no hypothesis that the paper does not have, no missing conclusion, and no totalization trap that makes a statement trivially true or weaker than the paper. In three places the Lean statement is strictly stronger than the paper (measurability, uniformity over grids with spacing at least `gmin`, all `J ∈ ℕ`).

Findings: 0 blocker, 0 major, 1 minor, 5 nit. None requires a change to `Spec.lean`. The minor one is in `docs/statements.md`.

Independence: this verdict and sections (a) to (e) were written before I opened `lean/notes/reviews/*` or `lean/notes/audits/*`. Section (f) was added afterwards.

## (b) Per-statement tables

"Relation" reads from the Lean side: *equivalent*, *Lean stronger* (Lean implies the paper item, not conversely), or *Lean weaker*. No row is "Lean weaker".

### Objects shared by the four statements

| Paper item | Lean item | Relation | Evidence |
|---|---|---|---|
| Check loss ρ_τ(u) = u{τ − 1(u<0)} (methodology.tex:38) | `checkLoss τ u = u * (τ - if u < 0 then 1 else 0)` | equivalent | Spec.lean:44. Lean check: ρ_τ(1) = τ, ρ_τ(−1) = 1 − τ, ρ_τ(0) = 0. |
| D = D^{(k+1)} ∈ ℝ^{m×n}, m = n − k − 1 (methodology.tex:17) | `diffOp (k+1) n θ : Fin (n - (k+1)) → ℝ`, entries Σ_l (−1)^{r−l} C(r,l) θ_{i+l} | equivalent for n ≥ k+1. For n < k+1 the paper's m is negative and Lean has zero rows. | Spec.lean:50-52. Lean check: r = 1 gives θ₁ − θ₀, r = 2 gives θ₂ − 2θ₁ + θ₀. The index bound `i + l < n` is proved by `omega` from `i < n − r`, `l < r + 1`, so no out-of-range index is clamped. |
| TV(θ) = n^k ‖Dθ‖₁ (theory.tex:18) | `TV k n θ = (n:ℝ)^k * l1norm (diffOp (k+1) n θ)` | equivalent | Spec.lean:55, 58 |
| Δ²_n(v) = n⁻¹ Σ min{\|v_i\|, v_i²} (theory.tex:19) | `lossΔ v = (∑ i, min \|v i\| (v i ^ 2)) / n` | equivalent for n ≥ 1 | Spec.lean:61 |
| Posterior, eq. post-fixed, at scale σ: weight exp{−σ⁻¹ Σ ρ_τ(y_i − θ_i) − λ‖Dθ‖₁} (theory.tex:23-27; eq. ald methodology.tex:32-37; eq. prior_theta methodology.tex:18-21) | `postWeight`, `posterior = Z⁻¹ • volume.withDensity w` | equivalent. The check loss is divided by σ and the penalty term does not involve σ. | Spec.lean:69-70, 74-75. Elaborated form (Lean `#print`, `pp.parens`): `exp(((-(∑ i, checkLoss τ (y i − θ i))) / σ) − (lam * l1norm (diffOp (k+1) n θ)))`. The paper's own reduction (appendix_theory.tex:49: "the σ₀-posterior of θ/σ₀ is the σ = 1 posterior based on y/σ₀ with c replaced by σ₀c") holds for exactly this weight and for no variant in which the prior also scales with σ, so the reading is pinned by the paper. |
| dθ is Lebesgue measure on ℝⁿ | `volume` on `Fin n → ℝ` | equivalent | Lean check: `volume = Measure.pi (fun _ => volume)` by `rfl`. |
| Posterior is proper (theory.tex:28) | not part of the definition. Proved: `posterior_isProbability` | equivalent on the range the statements use (n ≥ 1, τ ∈ (0,1), σ > 0, λ ≥ 0) | Coord.lean:747-755, 552-554 |
| 𝒞 = {θ_{i1} ≤ ⋯ ≤ θ_{iJ}, all i} (methodology.tex:173-177, weak inequalities) | `orderSet J n = {Θ \| ∀ i, Monotone fun j => Θ j i}` | equivalent (weak order in both) | Spec.lean:81 |
| Joint posterior, eq. joint-fixed: ∫_{B∩𝒞} ∏ Π_j(dθ_j\|y) / ∫_𝒞 ∏ Π_j(dθ_j\|y) (theory.tex:88-92) | `jointPosterior`: (∫_𝒞 ∏ w_j)⁻¹ • (volume.restrict 𝒞).withDensity (∏ w_j) | equivalent for n ≥ 1 and τ_j ∈ (0,1), σ_j > 0, λ_j ≥ 0 (the per-level normalizers Z_j ∈ (0,∞) cancel) | Spec.lean:84-86, 93-96. `jointPosterior_eq_cond` (Joint/Product.lean:213-217) proves Π_𝒞(B\|y) = Π^⊗(B∩𝒞\|y)/Π^⊗(𝒞\|y) with `prodPosterior = Measure.pi (posterior …)` (Joint/Product.lean:27-29), for measurable B. `jointPosterior_isProbability` (Joint/Conditioning.lean:75-78). |
| λ = c n^{(2k+1)/2}; rate n^{−(2k+1)/(2k+2)}; bound n^{−1/(2k+2)} | `lamSeq`, `rate`, `massRate` | equivalent | Spec.lean:135, 138, 141. Elaborated (Lean `#print`): `↑n ^ (((2*↑k)+1)/2)`, `↑n ^ (-(((2*↑k)+1)/((2*↑k)+2)))`, `↑n ^ (-(1/((2*↑k)+2)))`. Real exponents, `k` cast to ℝ, no natural-number division. |

### Data model and assumptions (`DataHyp`)

| Paper item | Lean item | Relation | Evidence |
|---|---|---|---|
| y₁,…,y_n independent, with arbitrary distribution functions, not identically distributed, no moment condition (theory.tex:16, 48) | `μ : Fin n → Measure ℝ`, each a probability measure. Law of y is `Measure.pi μ`. No integrability hypothesis anywhere. | equivalent | Spec.lean:124-130 (`prob`), 155, 209 |
| Laws for each n | `μ` and `θs` are quantified after `n`, so the law at each n is arbitrary (triangular array) | Lean stronger or equal, depending on how the paper's "for all n" is read | Spec.lean:169-170, 225-227 |
| "θ*_i denotes the τ-quantile of y_i" (theory.tex:16) | `IsQuantile μ τ q`: μ(−∞,q) ≤ τ ≤ μ(−∞,q] | equivalent under A and B with L > 0, f̲ > 0. Every paper-admissible (law, θ*) satisfies `IsQuantile`, and under A and B the τ-quantile is unique. | Spec.lean:106-107. Uniqueness machine-checked in my scratch file (section (e), item 10), using `distFn_quantile_eq_of_assB1` (CheckLoss.lean:172-174). |
| Assumption A, with δ ∈ ℝⁿ, ‖δ‖_∞ ≤ L, all i (theory.tex:32-37) | `AssumptionA`: ∀ i t, \|t\| ≤ L → f̲\|t\| ≤ \|F_i(θ*_i+t) − F_i(θ*_i)\| | equivalent | Spec.lean:113-114. Machine-checked `Iff` (section (e), scratch 2). |
| Assumption B, same L (theory.tex:41-46) | `AssumptionB`, same `L` argument | equivalent | Spec.lean:118-119, 128-129. Machine-checked `Iff`. |
| F_{y_i}(t) | `distFn μ t = (μ (Iic t)).toReal` | equivalent (μ is a probability measure, so `toReal` is exact) | Spec.lean:101 |
| V* = TV(θ*) ≤ V̄ for all n (theory.tex:50) | `signal : TV k n θs ≤ Vb` | equivalent | Spec.lean:130 |

### `MainStatement` (Theorem `thm:main`, σ = 1; theory.tex:56-66)

| Paper item | Lean item | Relation | Evidence |
|---|---|---|---|
| k ≥ 1; c > 0; L > 0; f̲ > 0; f̄ < ∞; V̄ | `∀ k, 1 ≤ k → ∀ c L fl fu Vb, 0 < c → 0 < L → 0 < fl →` | equivalent. `fu`, `Vb` are unrestricted reals; infeasible values give an empty class. | Spec.lean:167 |
| "there exist constants M, C > 0 and n₀ depending only on c, k, L, f̲, f̄, V̄" | `∃ M C n₀, 0 < M ∧ 0 < C ∧ …`, placed after exactly these six and before `n`, `τ`, `μ`, `θs` | equivalent to the literal paper claim (τ is not in the paper's list). Lean stronger than a reading in which constants may depend on τ. | Spec.lean:168-170 |
| "for all n ≥ n₀" | `∀ n, n₀ ≤ n →` | equivalent | Spec.lean:169 |
| τ ∈ (0,1) | `∀ τ, 0 < τ → τ < 1 →`, after the constants | see the row on constants | Spec.lean:169 |
| "uniform over all laws of y that satisfy A and B with the given constants and V* ≤ V̄" | `∀ μ θs, DataHyp k n τ μ θs L fl fu Vb →`, after the constants | equivalent | Spec.lean:170 |
| σ = 1, λ = c n^{(2k+1)/2} | `MainConclusion k n τ 1 (lamSeq c k n) μ θs M C` | equivalent | Spec.lean:171 |
| Event {θ : Δ²_n(θ − θ*) > M n^{−(2k+1)/(2k+2)}} | `farSet k θs M = {θ \| M * rate k n < lossΔ (θ - θs)}` | equivalent (strict inequality in both) | Spec.lean:144-145 |
| E_{θ*} Π_λ(…\|y) ≤ C n^{−1/(2k+2)} | `∫⁻ y, posterior … (farSet …) ∂(Measure.pi μ) ≤ ENNReal.ofReal (C * massRate k n)` | equivalent. The integrand is a probability, so finite. `C * massRate ≥ 0`, so `ofReal` does not truncate. | Spec.lean:155-156. Lean check (section (e), item 9): `x ≤ ofReal (C * massRate k n)` gives `x.toReal ≤ C * massRate k n`. |
| (implicit) y ↦ Π_λ(B\|y) is measurable | `Measurable (fun y => posterior … (farSet …))` is the first conjunct | Lean stronger (an extra conclusion). With it the `∫⁻` is the true integral, not a lower integral. | Spec.lean:154 |

### `MainStatementScale` (last sentence of `thm:main`; theory.tex:65)

| Paper item | Lean item | Relation | Evidence |
|---|---|---|---|
| "any fixed σ = σ₀ > 0, with constants depending also on σ₀" | `∀ σ₀ c L fl fu Vb, 0 < σ₀ → …` before `∃ M C n₀` | equivalent | Spec.lean:176-177 |
| posterior at scale σ₀, same λ = c n^{(2k+1)/2} | `MainConclusion k n τ σ₀ (lamSeq c k n) μ θs M C` | equivalent (see the posterior row above and appendix_theory.tex:49) | Spec.lean:180 |
| everything else | identical to `MainStatement` | as above | Spec.lean:175-180 |

### `JointStatement` (Theorem `thm:joint`, σ_j = 1; theory.tex:96-106)

| Paper item | Lean item | Relation | Evidence |
|---|---|---|---|
| J ≥ 2 levels (theory.tex:86) | `∀ J : ℕ` | Lean stronger. J = 0: the event is empty. J = 1: 𝒞 is everything and the statement is Theorem 1. | Spec.lean:222. Lean checks: `jointFarSet k θs M = ∅` for J = 0, `orderSet 1 n = univ`, and `jointFarSet` at J = 1 is the preimage of `farSet`. |
| 0 < τ₁ < ⋯ < τ_J < 1 | `LevelGrid.mem`, `LevelGrid.strictMono` | equivalent | Spec.lean:191-193 |
| constants depend on "the smallest spacing min_{j<J}(τ_{j+1} − τ_j)" | `∀ gmin, 0 < gmin →` before `∃ M C n₀`; `LevelGrid.spacing : τ_j + gmin ≤ τ_{j+1}`; `τ` quantified after the constants | Lean stronger. Taking `gmin` equal to the smallest spacing gives the paper's claim. Lean also asserts one set of constants for all grids with spacing ≥ gmin. | Spec.lean:194, 223-225 |
| c_j > 0, j = 1..J | `c : Fin J → ℝ`, `∀ j, 0 < c j`, before the constants | equivalent | Spec.lean:222 |
| A and B at each level with the same L, f̲, f̄; V*_j ≤ V̄ for all j | `∀ j, DataHyp k n (τ j) μ (θs j) L fl fu Vb` with one shared `μ` | equivalent | Spec.lean:227 |
| constants depend only on c₁..c_J, k, L, f̲, f̄, V̄, J, smallest spacing | `∃ M C n₀` after `k, J, c, L, fl, fu, Vb, gmin`, before `n, τ, μ, θs` | equivalent or Lean stronger (spacing row) | Spec.lean:222-226 |
| n₀ | `0 < n₀` also asserted | Lean stronger (harmless) | Spec.lean:224 |
| σ_j = 1, λ_j = c_j n^{(2k+1)/2} | `JointConclusion k n τ (fun _ => 1) (fun j => lamSeq (c j) k n) μ θs M C` | equivalent | Spec.lean:228 |
| Event {Θ : max_j Δ²_n(θ_j − θ*_j) > M n^{−(2k+1)/(2k+2)}} | `jointFarSet = {Θ \| ∃ j, M * rate k n < lossΔ (Θ j - θs j)}` | equivalent for J ≥ 1 | Spec.lean:199-201 |
| E_{θ*} Π_𝒞(…\|y) ≤ C n^{−1/(2k+2)} | `∫⁻ y, jointPosterior … (jointFarSet …) ∂(Measure.pi μ) ≤ ENNReal.ofReal (C * massRate k n)` | equivalent | Spec.lean:209-210 |
| measurability of y ↦ Π_𝒞(B\|y) (stated in the paper's proof, appendix_theory.tex:429) | first conjunct of `JointConclusion` | Lean stronger than the theorem text, equal to what the paper's proof claims | Spec.lean:208 |

### `JointStatementScale` (last sentence of `thm:joint`; theory.tex:105)

| Paper item | Lean item | Relation | Evidence |
|---|---|---|---|
| "any fixed σ_j = σ_{0j} > 0, where Π_j in eq. joint-fixed is the posterior at the scale σ_{0j}" | `σ₀ : Fin J → ℝ`, `∀ j, 0 < σ₀ j`; `jointWeight` uses `postWeight (τ j) (σ j) (lam j)` level by level | equivalent | Spec.lean:86, 233, 239 |
| "constants depending also on σ₀₁..σ₀J" | `σ₀` quantified before `∃ M C n₀` | equivalent | Spec.lean:233-235 |
| everything else | identical to `JointStatement` | as above | Spec.lean:232-239 |

### Pinning and non-vacuity

| Item | Check | Result |
|---|---|---|
| `AxiomCheck.lean:9-10, 17-18` pins the four theorems to the four `Spec.lean` types | Re-ran the four `example : … := …` lines and `#print axioms` in my own scratch file | All four type-check. Axioms: `propext`, `Classical.choice`, `Quot.sound` only. |
| The theorems are declared with these types | `Main.lean:235`, `Reduction.lean:39`, `Joint/Main.lean:67, 128` | Confirmed. |
| Non-vacuity uses the same `DataHyp` as the theorems | `NonVacuity.lean:88-105` proves `DataHyp k n τ (fun _ => unif01) (fun _ => τ) L 1 1 0`, the `Spec.lean` structure itself. `NonVacuity.lean:116-122, 152-160` feed it to `main_theorem` and `joint_theorem` with every other hypothesis (`1 ≤ k`, `0 < c`, `0 < L`, `0 < fl`, `0 < gmin`, `LevelGrid 2 tauGrid (1/2)`) discharged by terms. | Confirmed. The hypotheses hold together for every `n`, so the universally quantified statements are not vacuous. |
| The conclusion in the example is not trivial | `C` and `M` are fixed before `n`; `C · n^{−1/4} → 0` and `M · n^{−3/4} → 0` at k = 1 | Confirmed: for large `n` the bound is below 1 and the far set is not empty. |

## Totalization traps (item 7 of the brief)

| Trap | Where it could bite | Outcome |
|---|---|---|
| Division by σ in ℝ | `postWeight` | σ = 1 or σ₀ > 0 in every statement. No division by zero. |
| Division by n in `lossΔ` | n = 0 | `lossΔ = 0`, `rate k 0 = 0`, so `farSet = ∅` (Lean check, scratch 2) and the conclusion is trivially true at n = 0. Not a paper case. Only reachable in the two `Main` statements if the witness is n₀ = 0, and an existential n₀ can always be raised. |
| `⁻¹` of 0 or ∞ in ℝ≥0∞ (normalizers) | `posterior`, `jointPosterior` would be the zero measure if Z ∈ {0, ∞}, which would make the bound trivially true | Excluded on the whole range of the statements: `lintegral_postWeight_pos_lt_top` (Coord.lean:552) gives 0 < Z < ∞ for τ ∈ (0,1), σ > 0, λ ≥ 0, and `jointPosterior_isProbability` (Joint/Conditioning.lean:75) gives total mass 1 for n ≥ 1. The statements supply τ ∈ (0,1) (`0 < τ`, `τ < 1`; `LevelGrid.mem`), σ > 0, and λ = c n^{…} ≥ 0. So the bounded quantity is a genuine probability. |
| Natural subtraction in `Fin (n − r)` | `diffOp` for n ≤ k + 1 | Zero rows, so TV = 0 and the prior factor is 1 (Lean check: `TV 1 2 θ = 0`). The posterior is still proper (the likelihood alone is integrable). The paper does not define this case. It cannot weaken the statement, since n₀ is existential. |
| Natural subtraction `r − l` in the sign | `diffOp` | `l ≤ r` always (`l : Fin (r+1)`). Exact. |
| `toReal` of ∞ | `distFn`, `IsQuantile` | μ_i is a probability measure (`DataHyp.prob`), so all values are finite. |
| `ENNReal.ofReal` of a negative | `postWeight`; the bound | `exp > 0`; `C > 0` and `massRate ≥ 0`. No truncation. |
| Real power of 0 | `rate`, `massRate`, `lamSeq` at n = 0 | Only n = 0, covered above. |
| Lower integral | `∫⁻` of a non-measurable function | Excluded by the measurability conjunct in `MainConclusion` and `JointConclusion`. |
| Argument order (σ against λ, f̲ against f̄) | definitions and call sites | Checked by reading: `postWeight τ σ lam` divides by `σ` and multiplies the penalty by `lam`; every call site passes (τ, σ, λ) in this order; `DataHyp … L fl fu Vb` passes `fl` to A and `fu` to B. |

## (c) Findings

### F1 (minor, documentation). `docs/statements.md` §4 says "These are all the differences", but the table omits several

Concrete list of differences between the Lean statements and the paper text that are not rows of D1 to D12:

1. **τ is quantified after the constants in Theorem 1** (Spec.lean:169). Mentioned in §2, not in §4. Direction: equal to the literal paper claim, stronger than the weak reading. It is a real strengthening relative to "Fix a quantile level τ" (theory.tex:16). Side remark: the hypotheses force τ ∈ [f̲L, 1 − f̲L] (machine-checked, scratch 2), so the uniformity is over a compact range of levels.
2. **`0 < n₀` is asserted in the two joint statements and not in the two main statements** (Spec.lean:224, 235 against 168, 177). Direction: safe.
3. **The law is chosen separately at each n** (triangular array; Spec.lean:170, 226). Direction: safe.
4. **Small n.** For n ≤ k + 1 `diffOp` has no rows, and at n = 0 the conclusion is trivial. The paper has m = n − k − 1 rows and does not define these cases. Direction: safe, since n₀ is existential.
5. **f̄ and V̄ are unrestricted reals.** Mentioned in §2 and §3, not in §4. Direction: safe.
6. **The bound is an inequality in ℝ≥0∞ through `ENNReal.ofReal`.** Direction: equivalent.
7. **Indices start at 0.** Mentioned in §1 and §3. Direction: equivalent.

None of these weakens a statement. The defect is only that the completeness sentence is false as written, on the page that readers use instead of the Lean source.

Suggested fix: add rows D13 to D19 with the directions above, or replace the sentence by "These are the differences that need an argument; notational conventions are in §1 to §3". No statement change.

### F2 (nit). `0 < n₀` asymmetry between the main and joint statements

Argument: see F1 item 2. `MainStatement` is true with any n₀, because at n = 0 the far set is empty, so the missing conjunct costs nothing. Suggested fix: none needed. If the statements are ever revised for another reason, add `0 < n₀` to the two main statements for uniformity (statement change, needs a statement audit).

### F3 (nit). The properness lemma carries an unused hypothesis, and two comments understate its range

`posterior_isProbability` takes `hn : 1 ≤ n` and discards it (`have _ := hn`, Coord.lean:750). `lintegral_postWeight_pos_lt_top` (Coord.lean:552) has no such hypothesis, so properness of the single-level posterior holds for every n, including n = 0. D4 ("for every n ≥ 1") and the comment at Spec.lean:90-92 are correct but narrower than what is proved. Suggested fix: drop `hn` from the lemma or leave it; cosmetic.

### F4 (nit). Non-vacuity covers the unit-scale statements, the zero signal, and J = 2 only

`NonVacuity.lean` applies `main_theorem` and `joint_theorem`, not the two scale versions, and its target is a constant trend with V̄ = 0. This is enough logically: the scale versions have the same `DataHyp` and add only `0 < σ₀`, and the class with V̄ = 0 is contained in every class with V̄ ≥ 0. Suggested fix (optional): add `main_theorem_scale` and `joint_theorem_scale` applications, and one example with a non-polynomial trend (for instance μ_i uniform on [a_i, a_i + 1], θ*_i = a_i + τ), so that a class with V* > 0 is exhibited.

### F5 (nit). `LevelGrid.strictMono` is redundant

It follows from `spacing` with `gmin > 0`. Already documented (Spec.lean:190, D6). Harmless in a hypothesis: it does not shrink the class. No fix.

### F6 (nit, paper side). Two places where the paper is less precise than Lean

1. theory.tex:16 fixes τ before the theorem, and theory.tex:61 lists the dependencies of the constants without τ. The Lean statement takes the uniform-in-τ reading and proves it. A half sentence in the theorem ("and not on τ") would remove the ambiguity.
2. theory.tex:92 and Lemma `pf:lem:cond` (appendix_theory.tex:364) claim properness of Π_𝒞 for n > k + 1. Lean proves it for n ≥ 1 (Joint/Conditioning.lean:75). The paper claim is correct and narrower.

These are remarks for the paper team, not defects of the Lean statements.

### Items I could not settle fully (UNSURE)

- **J = 1 is literally Theorem 1.** I checked in Lean that `orderSet 1 n = univ` and that the event is the preimage of `farSet`. I did not formalize that `jointPosterior` on `Fin 1 → Fin n → ℝ` is the image of `posterior` under the measurable equivalence with `Fin n → ℝ`. The argument is standard (the equivalence preserves Lebesgue measure), and nothing depends on it: J = 1 is outside the paper's theorem (J ≥ 2) and `joint_theorem` is proved for all J.
- **"The paper's τ-quantile satisfies `IsQuantile`."** I argued this on paper (inf{t : F(t) ≥ τ} satisfies F(q−) ≤ τ ≤ F(q) by right continuity), not in Lean. The converse direction, uniqueness under A and B, is machine-checked.
- **Stale build products.** I ran Lean in the built copy and compared all 59 `.lean` sources by SHA-256 with the repo (0 differences). `lake env lean` does not rebuild, so I rely on that copy's `.olean` files matching its sources. The `#print` outputs agree with the `Spec.lean` text, and the `NonVacuity` theorems (the latest addition) are present, so I have no sign of staleness. I did not run `lake build`.
- **D10, D12 internals.** Checked at the level of the Lean statements and the definitions they name (section (d)). I did not re-verify the proofs behind the review notes that D10 to D12 cite.

## (d) D1 to D12

| # | Claimed direction | My check | Result |
|---|---|---|---|
| D1 | Equivalent | `Iff` between `AssumptionA`/`AssumptionB` and the form "∀ δ, (∀ i, \|δ_i\| ≤ L) → ∀ i, …", proved in scratch 2. Also `‖δ‖ ≤ L ↔ ∀ i, \|δ_i\| ≤ L` for L ≥ 0 in Mathlib's sup norm. | Correct |
| D2 | Equivalent under A and B | Uniqueness of the τ-quantile under A and B with L > 0, f̲ > 0, proved in scratch 1 (item 10). The safe direction (paper's quantile satisfies `IsQuantile`) holds without A and B. | Correct |
| D3 | Safe | Extra conjunct in the conclusion (Spec.lean:154). | Correct. More exactly: Lean stronger. |
| D4 | Equivalent (lemma proved) | Z = 0 gives `∞ • 0 = 0` and Z = ∞ gives `0 • _ = 0`, so "zero measure" is right. `posterior_isProbability` exists with the stated hypotheses (`#check`, section (e)). | Correct. Range is in fact all n (F3). |
| D5 | Equivalent when each normalizer is in (0, ∞) | `jointPosterior_eq_cond` exists with the stated form (`#check`). `prodPosterior` is `Measure.pi` of the single-level posteriors. | Correct |
| D6 | Safe | Instantiate `gmin` at the smallest spacing (J ≥ 2). `strictMono` is implied by `spacing`. | Correct. More exactly: Lean stronger (uniform over all grids with spacing ≥ gmin). |
| D7 | Safe | J = 0 event empty and `orderSet 1 n = univ` checked in Lean. | Correct. J = 1 identification argued, not formalized (UNSURE list). |
| D8 | Safe | Spec.lean:208. The paper's proof also claims it (appendix_theory.tex:429). | Correct |
| D9 | Equivalent for J ≥ 1 | max over a nonempty finite set exceeds x iff some term does. | Correct |
| D10 | Safe for the two theorems; intermediate lemmas weaker than the paper's explicit versions | `denominator` and `prior_mass` have `∃ CE n₁` and `∃ Cpr n₁` (`#check`). `Denominator.lean:345` has `C0 := 5/4 * C1 L fu + 1`; `PriorMass.lean:82-87` has `H := (1 + Kmax/2)/(1 − e^{−2})`. Paper: appendix_theory.tex:153, 187, 194. | Correct at the statement level. Does not touch the four statements. |
| D11 | Equivalent to Lemma gap | `level_gap_of_assB` (Joint/Gap.lean:89-94) against appendix_theory.tex:374-380. Hypotheses: probability laws, quantiles at each level, B with L > 0, f̄ > 0. Conclusion: gap ≥ min(L, gmin/f̄). With gmin the smallest spacing and f̄ > 0, gmin/f̄ = min_j (τ_{j+1} − τ_j)/f̄. | Correct |
| D12 | Matches Lemma sup on the named event | `supNorm_concentration_events` (Joint/SupNorm.lean:181; `#check` output in (e)) against appendix_theory.tex:392-403. `supRad` = C_I{ρ_n + (ρ_n^{2k} T_n)^{1/(2k+1)}} with 2r − 2 = 2k, 2r − 1 = 2k + 1; `etaSeq` = (k+1)!{e^{−f̲nρ_n²/16} + e^{−n/8}}; `rhoSq`, `Tn` match appendix_theory.tex:240; the event is `OmegaG ∩ OmegaE`; the probability bound is (5/4 + 64/f̲²) n^{−1/(2r)}. C_E and n₂ are existential. | Correct at the statement level. Does not touch the four statements. |

Undocumented differences: the seven listed in F1. All are safe or equivalent.

## (e) Commands and output

All commands ran on 2026-12-02 on the PC. Nothing in the repo or in the build folder was modified. The scratch files are in my session scratch directory, outside the repo.

**1. Source identity (PowerShell).** SHA-256 of every `.lean` under `lean/` in the repo (excluding `.lake`) against the build folder used for the 2026-12-02 PC build (outside the repo; see `notes/builds/2026-12-02_PC.md`):

```
ea1bee732cd5c0221fe5b9f5ae623b89742bc6d2      (git rev-parse HEAD)
repo .lean files: 59
differences: 0
leanprover/lean4:v4.35.0-rc2                  (lean-toolchain)
```

**2. Scratch 1** (`lake env lean AuditFable.lean` in the built copy, `import BQTF`). Exit code 0, 69 s, one deprecation warning in my own file (`Set.mem_setOf_eq`), no errors. Contents and results:

- `#print` of the four statements: text identical to Spec.lean:166-171, 175-180, 221-228, 232-239. Quantifier order as in the tables of section (b).
- `example : MainStatement := main_theorem`, and the same for the other three: accepted.
- `#print axioms`:

```
'BQTF.main_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.main_theorem_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.joint_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.joint_theorem_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.NonVacuity.main_theorem_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
'BQTF.NonVacuity.joint_theorem_uniform' depends on axioms: [propext, Classical.choice, Quot.sound]
```

- `set_option pp.parens true in #print` of the definitions:

```
BQTF.postWeight := fun τ σ lam k n y θ =>
  (ENNReal.ofReal (Real.exp (((-(∑ i, (checkLoss τ ((y i) - (θ i))))) / σ) - (lam * (l1norm (diffOp (k + 1) n θ))))))
BQTF.rate := fun k n => (↑n ^ (-(((2 * ↑k) + 1) / ((2 * ↑k) + 2))))
BQTF.massRate := fun k n => (↑n ^ (-(1 / ((2 * ↑k) + 2))))
BQTF.lamSeq := fun c k n => (c * (↑n ^ (((2 * ↑k) + 1) / 2)))
BQTF.lossΔ := fun {n} v => ((∑ i, (min |(v i)| ((v i) ^ 2))) / ↑n)
BQTF.posterior := fun τ σ lam k n y =>
  ((∫⁻ θ, (postWeight τ σ lam k n y θ))⁻¹ • (volume.withDensity (postWeight τ σ lam k n y)))
BQTF.jointPosterior := fun {J} τ σ lam k n y =>
  ((∫⁻ Θ in (orderSet J n), (jointWeight τ σ lam k n y Θ))⁻¹ •
    ((volume.restrict (orderSet J n)).withDensity (jointWeight τ σ lam k n y)))
```

- Examples, all accepted:
  - `checkLoss τ 1 = τ`, `checkLoss τ (-1) = 1 - τ`, `checkLoss τ 0 = 0`;
  - `diffOp 1 3 θ ⟨0,_⟩ = θ 1 - θ 0`, `diffOp 2 3 θ ⟨0,_⟩ = θ 2 - 2 * θ 1 + θ 0`;
  - `TV 1 2 θ = 0` (no rows when n ≤ k + 1);
  - `volume` on `Fin n → ℝ` and on `Fin J → Fin n → ℝ` is `Measure.pi` of Lebesgue measure, by `rfl`;
  - `lossΔ v = 0` for `v : Fin 0 → ℝ`; `massRate k 0 = 0`;
  - `jointFarSet k θs M = ∅` for J = 0; `orderSet 1 n = Set.univ`; for J = 1, `jointFarSet k θs M = {Θ | Θ 0 ∈ farSet k (θs 0) M}`;
  - item 9: `x ≤ ENNReal.ofReal (C * massRate k n)` and `0 < C` give `x.toReal ≤ C * massRate k n`;
  - item 10 (D2): for a probability measure μ, `0 < L`, `0 < fl`, `IsQuantile μ τ q`, `AssA1 μ q L fl`, `AssB1 μ q L fu` and `IsQuantile μ τ q'` give `q' = q`.
- `#check` of `posterior_isProbability`, `jointPosterior_isProbability`, `jointPosterior_eq_cond`, `lintegral_postWeight_pos_lt_top`, `level_gap_of_assB`, `supNorm_concentration_events`, `denominator`, `prior_mass`: all exist. Signatures used in sections (b) and (d):

```
posterior_isProbability : ∀ (k n : ℕ), 1 ≤ n → ∀ (τ σ lam : ℝ), 0 < τ ∧ τ < 1 → 0 < σ → 0 ≤ lam →
  ∀ (y : Fin n → ℝ), IsProbabilityMeasure (posterior τ σ lam k n y)
jointPosterior_isProbability : ∀ (k n : ℕ), 1 ≤ n → ∀ {J : ℕ} (τ σ lam : Fin J → ℝ),
  (∀ j, 0 < τ j ∧ τ j < 1) → (∀ j, 0 < σ j) → (∀ j, 0 ≤ lam j) →
  ∀ (y : Fin n → ℝ), IsProbabilityMeasure (jointPosterior τ σ lam k n y)
jointPosterior_eq_cond : … MeasurableSet B → (jointPosterior τ σ lam k n y) B =
  (prodPosterior τ σ lam k n y) (B ∩ orderSet J n) / (prodPosterior τ σ lam k n y) (orderSet J n)
lintegral_postWeight_pos_lt_top : ∀ (k n : ℕ) (τ σ lam : ℝ), 0 < τ ∧ τ < 1 → 0 < σ → 0 ≤ lam →
  ∀ (y : Fin n → ℝ), 0 < ∫⁻ θ, postWeight τ σ lam k n y θ ∧ ∫⁻ θ, postWeight τ σ lam k n y θ < ∞
```

**3. Scratch 2** (`lake env lean AuditFable2.lean`). Exit code 0, 38 s, no output (every example accepted):

- D1: `AssumptionA μ θs L fl ↔ ∀ δ, (∀ i, |δ i| ≤ L) → ∀ i, fl * |δ i| ≤ |distFn (μ i) (θs i + δ i) - distFn (μ i) (θs i)|`, and the same for B;
- `‖δ‖ ≤ L ↔ ∀ i, |δ i| ≤ L` for `0 ≤ L`;
- `farSet k θs M = ∅` for `θs : Fin 0 → ℝ`;
- under `IsQuantile`, A and B at one coordinate with `0 < L`: `fl * L ≤ τ ∧ τ ≤ 1 - fl * L`.

**4. Read-only searches** (ripgrep) in `lean/BQTF` and `paper/sections` for the definitions and labels cited above.

## (f) Comparison with earlier audits

Read after sections (a) to (e) were written: `notes/reviews/FINAL_AUDIT_astra.md` (final audit at `5c3d923`, verdict CLEAN), `notes/audits/spec_thm1_astra_r1.md` with `spec_thm1_rulings_r1.md` (Theorem 1 statement, PASS WITH FIXES, fixes applied), and `notes/reviews/Thm2Skeleton_Astra_2026-11-25.md` (Theorem 2 statements, STATEMENTS APPROVED). I did not read the other per-module proof reviews in `notes/reviews/`.

**Same statements.** `git diff 5c3d923 HEAD -- lean/BQTF/Spec.lean` shows comment and docstring changes only (commits `f5936b3` and `4f4816d`). No definition or proposition changed since the Astra final audit, so the two audits judge the same four statements.

**Agreement.** Both auditors conclude that all four Lean statements imply the paper's theorems, with no top-level gap. We agree on every one of these points, reached independently:

| Point | Astra | This audit |
|---|---|---|
| Quantifier order; constants before n, τ, law, θ* | r1 "Quantifiers"; final audit items 6 and 3 | (b), statement tables |
| Uniformity in τ is legitimate, and the hypotheses force τ ≥ f̲L | r1 "Quantifiers" (by argument) | F1 item 1 (machine-checked, both sides: f̲L ≤ τ ≤ 1 − f̲L) |
| Uniqueness of the quantile needs both A and B | r1 finding 1 (counterexample for A alone) | D2 row (machine-checked under A and B) |
| Zero measure if Z ∈ {0, ∞}; excluded on the theorem domain | r1 finding 2 | Totalization table |
| Zero rows for n ≤ k + 1; n = 0 harmless; n₀ can be enlarged | r1 "Operator, loss and rates" | Totalization table; F1 item 4 |
| `ofReal` exact; measurability makes `∫⁻` a true expectation | r1 "Integration"; final audit | (b); totalization table |
| Scale version: only the check loss is divided by σ₀; matches the reduction c → σ₀c | r1 "Fixed scale" | (b), posterior row |
| J = 0 empty event; J = 1 unconstrained; `gmin` gives more uniformity than the paper | Thm 2 audit, "Final statements" | (b), `JointStatement` table |
| Properness of Π_𝒞 holds for n ≥ 1, wider than the paper's n > k + 1 | Thm 2 audit, J1 and J2 | F6 item 2 |
| D1 to D9 directions | final audit table | (d) |

**Differences.**

1. **D12.** The Astra final audit calls D12 a "weaker prescribed-event appendix interface". That was true at `5c3d923`, where `Joint/SupNorm.lean:182` was the existential theorem `supNorm_concentration`. Commit `323b228` (2026-11-26, add-only) introduced `supNorm_concentration_events`, which states both bounds on the named event `OmegaG ∩ OmegaE`. The current D12 text ("matches Lemma sup on the named event") describes this newer theorem, and I confirm it at the statement level. What remains weaker than the paper is only that C_E and n₂ are existential instead of the paper's explicit values. This does not reach the four statements, as Astra also concluded.
2. **D10, D11 labels.** Astra: D10 "weaker explicit appendix coefficients, sufficient"; D11 "safe". Docs: D11 "equivalent". I agree with the docs on D11 (with `gmin` equal to the smallest spacing and f̄ > 0 the bound is the paper's g₀) and with both on D10. These are wording differences about intermediate lemmas.
3. **New in this audit.**
   - F1: the completeness sentence of `docs/statements.md` §4 is not accurate. The earlier audits checked each listed difference and did not test the claim that the list is complete.
   - F2: the `0 < n₀` asymmetry between the main and joint statements.
   - F3: `posterior_isProbability` has an unused `1 ≤ n` hypothesis. Astra r1 said the direct bound "works in every positive dimension"; it also works at n = 0.
   - F4: `NonVacuity.lean` was added on 2026-12-02, after all Astra audits. This is its first statement audit. Astra's audits gave non-vacuity examples in prose (uniform laws, the same construction); the module now proves one in Lean, and I confirm it uses the theorems' own `DataHyp`.
   - Machine checks of D1 (`Iff`), D2 (uniqueness), the n = 0 and J ∈ {0, 1} cases, and the elaborated forms of the exponents. The Astra r1 audit states that it was a source audit with no Lean run; the Astra final audit ran `AxiomCheck.lean` and axiom prints.
4. **Not repeated here.** The Astra final audit also traced three proof-side rulings (Score, Denominator, Joint sup norm) and ran a source scan for `sorry`, `admit`, `native_decide` and `axiom`. I did not repeat the source scan. My `#print axioms` on the four theorems and the two non-vacuity theorems shows the three standard axioms only, which excludes `sorry` and extra axioms in everything they depend on.

**Net.** Two auditors from different model families reach the same conclusion on unchanged statements. The earlier verdict was CLEAN; mine is CLEAN WITH NITS because of one documentation finding (F1) and five nits, none of which touches `Spec.lean`.
