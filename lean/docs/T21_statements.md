# T21 Phase A in Lean: statements and differences

Module: `BQTF/T21/Spec.lean`. It holds statements only (rule L2); no proofs.
Source: `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` at 15aa20a, declared SETTLED by the round-2 judge.
The module is new and does not change `BQTF/Spec.lean` (rule L1). It imports that file only to reuse `checkLoss` and `diffOp`.

## 1. Conventions

- **Units.** Every statement is in the paper's unit-scale coordinates (§1), so `G n` is the law of `σ₀λ_raw`.
- **Vectors and norms.** Vectors are `Fin n → ℝ`. Matrices act by `Matrix.mulVec`. The Euclidean norm is the explicit `eucNorm`.
- **Ball volume.** `V_r` (`ballVol`) is the Lebesgue volume of `{c : ∑ cᵢ² < 1}`.
- **Prior masses** are in `ℝ≥0∞`. A condition `−log p_n ≥ X`, with `−log 0 = ∞`, is written `G n (Ioo 0 ℓ_n) ≤ ofReal (exp (−X))`.
- **`n > r`** is written explicitly wherever the paper leaves it implicit.

## 2. Map from the paper to Lean

| Paper (PHASE_A_FINAL) | Lean `Prop` | Priority |
|---|---|---|
| §1 notation: `a_τ`, `d_n`, `ℓ_n`, `V_r`, `Q*`, `L̂`, `Q_λ`, `ν_λ`, `N_λ` (eq. `eq:mix`) | `aTau`, `dn`, `floorLvl`, `ballVol`, `Qstar`, `Lhat`, `laplaceProd`, `nuMeasure`, `evidence` | — |
| `lem:ev`, proof, first display (C1) | `EvidenceIdentityStatement` | 1 |
| `lem:ev`, proof, second display (C2) | `ProjectedCheckLossStatement` | 1 |
| `lem:ev`, proof, flat integral (C3) | `FlatIntegralStatement` | 1 |
| `lem:ev` | `EvidenceEnvelopeStatement` (paper instance), `EvidenceEnvelopeGeneralStatement` | 1 |
| `def:Lambda`: Λ0, Λ1, Λ3H, Λ3S(H), Λ3S^∞ | `Lambda0`, `Window`, `HardFloor`, `SoftFloorWith` / `SoftFloor`, `SoftFloorInf` | — |
| `lem:forms` (a)–(f) | `FormsAStatement` … `FormsFStatement` | 2 |
| `prop:false` (R2.3) (a), mass part | `FalseTwoPointStatement` | 3 |
| `prop:false` (R2.3) (b), mass part | `FalseMixStatement` | 3 |
| `prop:three` (R2.2) (b) | `ThreeTwoPointStatement` | 3 |
| `prop:v4`: log-uniform window mass | `LogUniformStatement` | 4 (stretch) |
| `prop:v1`: P2 exact default mass | `P2DefaultMassStatement` | 4 (stretch) |

## 3. Differences from the paper

Classes:
- **Equivalent**: the same statement in another form.
- **Weaker hypothesis**: Lean assumes less than the paper, so the Lean statement implies the paper's.
- **Scope**: a part of the paper's statement that is not formalized.

No difference makes a hypothesis stronger than the paper's or a conclusion weaker. Every hypothesis Lean carries is in the paper's setting or weaker than it:
- `κ > 0`, `0 < τ < 1`, `n > r`, `1 ≤ k`, `0 < λ`, `0 ≤ b`;
- `0 ≤ H` in (e) only;
- `0 ≤ D₀` in R2.2's second case;
- `Nᵀ N = 1` and `IsProbabilityMeasure Q` in the envelope;
- `0 < a` in C3;
- `r ≥ 2` in `ThreeTwoPointStatement` only;
- `r ≥ 1` in `LogUniformStatement` only (T17).

The statement audit of 12-03 (`notes/reviews/T21_StatementAudit_Fable_2026-12-03.md`) found differences T17 and U1–U10.

| # | Where | Difference | Class |
|---|---|---|---|
| T1 | `lem:ev` | The general form holds for any `N` with orthonormal columns, any `S` and any probability measure `Q`. The proof of `lem:ev` uses nothing more: not `ker D`, not `DS = I`, not the Laplace form of `Q_λ`. `EvidenceEnvelopeStatement` is the paper's instance, with all the paper's hypotheses. C1 holds for any `N`, `S` and probability `Q`. C2 holds for any `w` in place of `Su`. | Weaker hypothesis |
| T2 | `lem:ev` | `N_λ(ℝⁿ)` is an `ℝ≥0∞` lower integral. The bound is `≤ ofReal (C_ev e^{Q*})` and positivity is `0 <` in `ℝ≥0∞`. The integrand is positive and measurable, so this is the paper's real inequality. | Equivalent |
| T3 | `def:Lambda`, `lem:forms` | `−log p_n ≥ X` (with `−log 0 = ∞`) is written `p_n ≤ e^{−X}`. This avoids `Real.log 0 = 0`. | Equivalent |
| T4 | `lem:forms` (c), (d), (f); Λ3S^∞ | (c): `liminf (−log p_n)/n > H` ⟺ ∃ η > 0 with eventually `p_n ≤ e^{−(H+η)n}`. (d): `liminf ≥ H` ⟺ for every `H' < H`, eventually `p_n ≤ e^{−H'n}`. (f): `(−log p_n − Hn)/d_n → ∞` ⟺ for every `A`, eventually `p_n ≤ e^{−Hn − A d_n}`, since `d_n > 0`. Λ3S^∞: `−log p_n/n → ∞` ⟺ for every `A`, eventually `p_n ≤ e^{−An}`. | Equivalent |
| T5 | `lem:forms`; R2.2 | The paper fixes `D₀ = B₁ + 4C_DC₁'`, from T-11 constants that are not formalized here. Lemma `lem:forms` (a)–(f) and R2.2's first case are stated for every real `D₀`. R2.2's second case assumes `D₀ ≥ 0`, which the paper's `D₀` satisfies (`B₁ ≥ 0`, `C_D > 0`, `C₁' > 0`). | Weaker hypothesis (at the paper's `D₀`: equivalent) |
| T6 | `lem:forms` | Λ0 is not assumed in (a)–(f). The paper's proofs do not use it. | Weaker hypothesis |
| T7 | Λ3S(H) | `C_R` is any real number. If `C_R < 0`, Lean's `ofReal (C_R/d_n) = 0` makes the condition read `p_n = 0` from `n_S` on, where the paper's condition is unsatisfiable. So Lean's Λ3S is never stronger than the paper's. As a conclusion it is given only with `C_R ∈ {0, 1/e, 1}`, where the two agree. As a negated conclusion (R2.2, second case) Lean's claim is the stronger one. The existential `SoftFloor` as a conclusion is also safe: a witness with `C_R < 0` forces `p_n = 0` from `n_S` on, so `C_R = 0` is also a witness (audit F3). | Weaker hypothesis / equivalent as used |
| T8 | Λ0 | "A probability law on `(0, ∞)` that does not depend on the data" is written `IsProbabilityMeasure (G n) ∧ G n (Iic 0) = 0` for every `n > r`. The data enter nowhere in `G`, by construction. | Equivalent |
| T9 | Λ1, Λ3S | The paper's index sets `n ≥ n₁` and `n ≥ n_S` are inside `n > r`. Lean carries `r < n` explicitly. | Equivalent |
| T10 | R2.3 (a), (b) | Only the mass computations are formalized: Λ0, `p_n`, the window at the prescribed floor, and Λ3H / Λ3S^∞ and Λ1 at the floor constant `κ/2`. Applying Theorems I and II, and the contraction display, needs T-11 `cor:A1`(a), which is not in Lean. This is the scope HQ ordered on 12-03. | Scope |
| T11 | R2.2 (b) | The paper says `b(κ) = b`, where `b(κ)` is a liminf. Lean proves the stronger `−log p_n / n → b`, a limit. Here `p_n > 0`, so `Real.log` has no trap. | Stronger conclusion |
| T12 | R2.2 (b) | `r ≥ 2` (`r = k + 1`, `k ≥ 1`) is a hypothesis. The paper's proof uses it in the first case (`n^{1/2 − 1/(2r)} → ∞`). | Equivalent (the paper's setting) |
| T13 | `prop:v4` | The paper defines `G_n` only for `n > r`. Lean sets `G_n = δ_{ℓ_n}` for `n ≤ r` too. Every claim is quantified over `n > r`, so this has no effect. | Equivalent |
| T14 | `prop:v1` | P2 at `a₀ = b₀ = 1` is `Gamma(1, n^{−r})`. Lean writes it as the exponential law with rate `n^{−r}`, restricted to `[ℓ_n, ∞)` and normalized. Lean states only the default (exact) mass. The general bound with `c₁` is T-11's existing `prop:P12`, and it is not in the HQ scope. | Equivalent / scope |
| T15 | `prop:false`(b), `prop:v4`, `prop:v1` | `κ > 0` is a hypothesis, as in the paper ("Fix … κ > 0"). | Equivalent |
| T16 | `prop:false`(a) | "The window at the prescribed floor holds" is the paper's `G_n({ℓ_n}) = ½ ≥ e^{−d_n}`. Lean states it as `e^{−d_n} ≤ G_n([ℓ_n, ℓ_n])`, at every `n > r`. | Equivalent |
| T17 | `prop:v4` | `LogUniformStatement` assumes `r ≥ 1` (audit F1, blocker, fixed). At `r = 0` the window clause is false: there `d_n = 1`, while the window mass `log(κ'/κ)/log(√n/κ)` tends to 0. The paper has `r = k + 1 ≥ 2`. | Weaker hypothesis than the paper's `r ≥ 2` |
| U1 | Forms, `FalseTwoPointStatement`, `FalseMixStatement`, `P2DefaultMassStatement` | `r` ranges over all of `ℕ`, including 0 and 1. The paper has `r ≥ 2`. The audit checked each statement true at `r = 0` and `r = 1`. | Weaker hypothesis |
| U2 | Forms (a)–(d), (f) | `H` is any real number. The paper has `H ∈ [0, ∞)`. Only (e) keeps `0 ≤ H`, as the paper does. | Weaker hypothesis |
| U3 | Forms (a)–(f) | `κ` is any real number. The paper fixes `κ > 0`. For `κ ≤ 0` the set `(0, ℓ_n)` is empty and the statements hold trivially. | Weaker hypothesis |
| U4 | C1 | `τ` is any real number. | Weaker hypothesis |
| U5 | Envelope statements | `θ*` is any vector. In the paper it is the vector of true `τ`-quantiles. | Weaker hypothesis |
| U6 | C3 | Stated as an equality for every centre and every `r ≥ 0`. The paper uses it as an upper bound at one centre. C3 is a proof step, not a statement of the paper. | Stronger conclusion |
| U7 | `twoPoint`, `twoPointMix`, `twoPointP`, `p2Default` | Defined at every `n`, also `n ≤ r`. `FalseMixStatement` clause 2 is stated at every `n`, as the paper's "every `n`" is. | Equivalent |
| U8 | `EvidenceEnvelopeStatement` | "`N` an orthonormal basis of `ker D`" is written `Nᵀ N = 1` plus `∀ θ, Dθ = 0 ↔ ∃ c, θ = N c`. "`DS = I_m`" is written `∀ u, D(S u) = u`. | Equivalent |
| U9 | `ThreeTwoPointStatement` | `p_n` is a real formula. The clause `G_n((0, ℓ_n)) = ofReal (p n)` for `n > r` links it to the prior; the paper defines `p_n` as that mass. | Equivalent |
| U10 | Scope | Not formalized: `prop:three`(a); the posterior formula of `eq:mix` (only `N_λ` is defined); "Theorem I applies" in `prop:v4` and `prop:v1`; and, in `prop:v1`, the clause "Λ1 holds with `B₁ = 1` for large `n`". T10 and T14 cover the rest. | Scope |

## 4. Status

- **Statements: audited.** The standing Fable auditor audited them on Claude Work on 12-03: report `notes/reviews/T21_StatementAudit_Fable_2026-12-03.md`, verdict CHANGES REQUIRED, one blocker.
  - Blocker F1 (`LogUniformStatement` at `r = 0`) is fixed by the hypothesis `1 ≤ r`.
  - F2 (missing list entries) is fixed by rows T17 and U1–U10 here.
  - F3 is fixed by a note in T7.
  - F4 (docstring) is fixed.
  - F5 needs no change.
  - The auditor judged every other statement faithful and true on its whole stated domain.
- **Proofs:** none. HQ froze new work on 12-03, so no proof was started. The next steps are in `notes/T21_session_2026-12-03.md`.
