# T21 Phase A statement audit (rule L2), Fable, 2026-12-03

Auditor: standing independent statement auditor (Fable 5.2, high, on Claude Work).
Audited: `lean/BQTF/T21/Spec.lean` (347 lines, statements only) at `ecd6dd5`; unchanged at HEAD `b2e63ad`.
Source of truth: `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` at `15aa20a`.
Difference list: `lean/docs/T21_statements.md` (T1–T16), read after the paper and the Spec.
Standard (HQ): every difference must make a hypothesis weaker or equal, or a conclusion stronger or equal.

## (a) Verdict

**CHANGES REQUIRED.** One blocker: `LogUniformStatement` is false at `r = 0`. The fix is one hypothesis (`1 ≤ r`). Every other statement is faithful and true on its whole stated domain, including `r = 0` and `r = 1`.

Findings: 1 blocker, 0 major, 1 minor (docs), 3 nits.

## (b) Findings

### F1 (blocker). `LogUniformStatement` is false at `r = 0`

- **Spec:** `lean/BQTF/T21/Spec.lean:320–326`; the false clause is line 326.
- **Paper:** `prop:v4`, last sentence ("so Λ1 holds with any `B₁ > 0` for large `n`"), in the setting `r = k + 1 ≥ 2` (§1).
- **Argument.** The statement is quantified over every `r : ℕ`. At `r = 0`, `dn 0 n = n^(1/(2·0)) = n^0 = 1` for every `n` (Lean: `2 * 0 = 0`, `1 / 0 = 0`, `x ^ 0 = 1`). So clause 4 asks for `n₁` with `e^{−B₁} ≤ G_n([ℓ_n, κ' n^{−1/2}])` for all `n ≥ n₁`. By clause 3 (true at `r = 0`), that mass is `log(κ'/κ) / log(√n/κ)` once `n > κ²` and `κ' ≤ √n`, and it tends to 0. With `κ = 1`, `κ' = 2`, `B₁ = 1` the clause fails for every `n₁`. So the conjunction is false and the `Prop` cannot be proved.
- **Other values of `r`.** At `r = 1`, `dn = √n → ∞` and `e^{−B₁√n} ≤ log(κ'/κ)/log(√n/κ)` for large `n`: true. Same for `r ≥ 2`. Clauses 1–3 are true at every `r`, including `r = 0` (there the support is `[κ/√n, 1]` and the total mass is `log(√n/κ)/log(√n/κ) = 1`).
- **Exact fix** (line 321):

  ```lean
  ∀ (κ : ℝ), 0 < κ → ∀ r : ℕ, 1 ≤ r →
  ```

  `1 ≤ r` is weaker than the paper's `r ≥ 2`, so the statement still implies the paper's. `2 ≤ r` is also acceptable (the paper's setting). A third option is to put `1 ≤ r →` only in front of clause 4 (line 326) and leave clauses 1–3 at every `r`. Add the new hypothesis to the docstring (line 317) and to the difference list as a new row (class: weaker hypothesis than the paper's `r ≥ 2`).

### F2 (minor, docs). The difference list T1–T16 is not complete

- **Where:** `lean/docs/T21_statements.md` §3, including the sentence on line 39.
- **Classification of T1–T16:** all sixteen are correctly classified (table (e)). The gap is in completeness. The differences below are in the Spec and not in the list. All are safe (weaker hypothesis, equivalent, or scope), except U1 at `LogUniformStatement`, which is F1.

| # | Where (Spec line) | Undocumented difference | Class |
|---|---|---|---|
| U1 | Forms (192–237), `FalseTwoPointStatement` (261), `FalseMixStatement` (275), `LogUniformStatement` (321), `P2DefaultMassStatement` (341) | `r` ranges over all of `ℕ`, including 0 and 1. The paper has `r = k + 1 ≥ 2`. | Weaker hypothesis; true everywhere except F1 |
| U2 | Forms (a)–(d), (f) (193, 199, 207, 215, 230) | `H` is any real number. The paper has `H ∈ [0, ∞)`. Only (e) keeps `0 ≤ H`. | Weaker hypothesis |
| U3 | Forms (a)–(f) | `κ` is any real number (the paper fixes `κ > 0`). For `κ ≤ 0` the set `(0, ℓ_n)` is empty and each statement is trivially true. | Weaker hypothesis |
| U4 | `EvidenceIdentityStatement` (99) | `τ` is any real number in C1. | Weaker hypothesis |
| U5 | Envelope statements (129, 144) | `θ*` is any vector. In the paper it is the vector of true `τ`-quantiles. | Weaker hypothesis |
| U6 | `FlatIntegralStatement` (117–120) | C3 is stated as an equality, for every centre and every `r` including 0. The paper uses it as an upper bound at one centre. | Stronger conclusion (a proof step, not a paper statement) |
| U7 | `twoPoint`, `twoPointMix`, `twoPointP`, `p2Default` (242–253, 285–287, 334–336) | These are defined at every `n`, also `n ≤ r`. T13 records this for `logUniform` only. `FalseMixStatement` clause 2 (line 277) is stated at every `n`, as the paper's "every `n`". | Equivalent |
| U8 | `EvidenceEnvelopeStatement` (141–143) | "`N` an orthonormal basis of `ker D`" is written `Nᵀ * N = 1` plus `∀ θ, Dθ = 0 ↔ ∃ c, θ = N c`. "`DS = I_m`" is written `∀ u, D(S u) = u`. | Equivalent |
| U9 | `ThreeTwoPointStatement` (301) | `p_n` is a real formula; the clause `G_n((0, ℓ_n)) = ofReal (p n)` for `n > r` links it to the prior. The paper defines `p_n` as that mass. | Equivalent |
| U10 | Scope | Not formalized: `prop:three`(a); the posterior formula of `eq:mix` (only `N_λ` is defined); "Theorem I applies" in `prop:v4` and `prop:v1`; in `prop:v1`, the clause "Λ1 holds with `B₁ = 1` for large `n`". T10 and T14 cover the rest. | Scope |

- **Line 39** says "Every hypothesis Lean carries (`κ > 0`, `r ≥ 2`, `0 < τ < 1`, `n > r`) is in the paper's setting". The list is short of `1 ≤ k`, `0 < λ`, `0 ≤ b`, `0 ≤ H` in (e), `0 ≤ D₀` in the second case of R2.2, `Nᵀ N = 1`, `IsProbabilityMeasure Q` and `0 < a` in C3. All of them are in the paper's setting or weaker. Also, only `ThreeTwoPointStatement` carries `r ≥ 2`.
- **Fix:** add rows for U1–U10 and for the new `1 ≤ r` of F1, and correct line 39. No Spec change.

### F3 (nit). T7 does not cover `SoftFloor` as a conclusion

- **Where:** `lean/docs/T21_statements.md` row T7; Spec lines 177–178, 223, 304.
- T7 says that, as a conclusion, Λ3S is given only with `C_R ∈ {0, 1/e, 1}`. But the existential `SoftFloor` is also a conclusion: in `FormsEStatement` (line 223, direction →) and in the first case of `ThreeTwoPointStatement` (line 304).
- This is safe. If `SoftFloorWith` holds with `C_R < 0`, then `p_n = 0` from `n_S` on (the factor `ofReal (exp …)` is positive and finite), so it also holds with `C_R = 0`. Hence `SoftFloor κ H D₀ r G` is equivalent to the paper's Λ3S(H) with `C_R ∈ [0, ∞)`.
- **Fix:** add that sentence to T7.

### F4 (nit). Docstring of `ProjectedCheckLossStatement` names a variable that is not there

- **Spec:** lines 107–109. The docstring says "for every `v`, `w`, `c`" and "the paper takes `w = Su` and `v = y − Su`". The statement binds `y`, `w`, `c` and uses `y - w`.
- **Fix:** "for every `y`, `w`, `c`"; "the paper takes `w = Su`, so `y − w` is its `v`". The statement is correct.

### F5 (nit). `FormsEStatement` restricts `H` and the other parts do not

- **Spec:** lines 223–224. (e) has `0 ≤ H`; (a)–(d) and (f) take every real `H`.
- (e) matches the paper exactly as written, so no change is needed. Its second conjunct and the direction → are also true for every real `H`. If uniformity is wanted, drop `0 ≤ H` there; keep it in the direction ← (as a hypothesis it is the weaker form).

## (c) Statement by statement

Relation is Lean against the paper. "≤ hyp" means the Lean hypothesis is weaker or equal; "≥ concl" means the Lean conclusion is stronger or equal.

| Lean `Prop` (line) | Paper | Hypotheses | Conclusion | True on the stated domain? |
|---|---|---|---|---|
| `EvidenceIdentityStatement` (98) | `lem:ev` proof, first display | ≤ hyp (any `τ`, `N`, `S`, probability `Q`) | equal | Yes: change of variables for `Measure.map` with a measurable integrand, then Tonelli on `Leb_r ⊗ Q` |
| `ProjectedCheckLossStatement` (110) | second display | ≤ hyp (any `w`) | equal | Yes: `ρ_τ(z) ≥ a_τ |z|`, `‖·‖₁ ≥ ‖·‖₂`, `‖Nᵀx‖₂ ≤ ‖x‖₂` |
| `FlatIntegralStatement` (117) | end of proof | ≤ hyp | ≥ concl (equality) | Yes, also at `r = 0` (both sides are 1) |
| `EvidenceEnvelopeGeneralStatement` (126) | `lem:ev` | ≤ hyp | equal | Yes: C1, C2, C3; positivity because the integrand is positive and `Leb_r ⊗ Q ≠ 0` |
| `EvidenceEnvelopeStatement` (139) | `lem:ev` | equal (`τ ∈ (0,1)`, `k ≥ 1`, `n > r`, `N`, `S`, `λ > 0`); `θ*` arbitrary | equal | Yes; instance of the general form. Not vacuous: such `N` and `S` exist |
| `FormsAStatement` (192) | (a) | ≤ hyp | equal (`C_R = 0`) | Yes |
| `FormsBStatement` (198) | (b) | ≤ hyp | equal (`C_R = 1/e`) | Yes (`v e^{−v} ≤ 1/e`, `d_n > 0`) |
| `FormsCStatement` (206) | (c) | equivalent form of the liminf | equal | Yes |
| `FormsDStatement` (214) | (d) | ≤ hyp (T7) | equivalent form of the liminf | Yes, for every real `D₀` (the term `(H − H')n` dominates `|D₀| d_n`) |
| `FormsEStatement` (221) | (e) | equal | equal | Yes |
| `FormsFStatement` (229) | (f) | equivalent form of the limit | equal | Yes |
| `FalseTwoPointStatement` (260) | `prop:false`(a), masses | equal (`κ > 0`); every `r` | equal on the masses; scope T10 | Yes |
| `FalseMixStatement` (274) | `prop:false`(b), masses | equal; every `r` | equal on the masses; scope T10 | Yes |
| `ThreeTwoPointStatement` (295) | `prop:three`(b) | equal (`κ > 0`, `b ≥ 0`, `r ≥ 2`) | ≥ concl (limit; every `D₀`; every `D₀ ≥ 0`) | Yes |
| `LogUniformStatement` (320) | `prop:v4` | ≤ hyp (every `r`) | equal | **No, false at `r = 0` (F1)** |
| `P2DefaultMassStatement` (340) | `prop:v1`, default mass | equal; every `r` | equal; scope T14 | Yes |

**Quantifier order.** In every Forms statement `n_S` is chosen after `(κ, H, D₀, r, G)`, as in the paper, and `C_R` is the paper's explicit value. In (e), `n_S` is chosen after `H`, which is the paper's `n_S = n_S(H)`. In the envelope statements there is no constant to choose. The domain `n > r` is carried as `r < n` in `Lambda0`, `Window`, `HardFloor`, `SoftFloorWith` and in every mass clause. The "eventually" hypotheses do not need it.

**Check at `r = 0` and `r = 1`** (by hand).

| Statement | `r = 0` (`d_n = 1`, `ℓ_n = κ/√n`) | `r = 1` (`d_n = √n`) |
|---|---|---|
| C1, C2, C3, general envelope (`r` is the dimension of `c`) | true | true |
| `EvidenceEnvelopeStatement` | not in the domain (`r = k + 1`, `1 ≤ k`) | not in the domain |
| Forms (a)–(f) | true: (b) `e^{−1} ≤ e^{−1}/1`; (c), (f) `ηn ≥ const` eventually; (d), (e) the term in `n` dominates a constant | true: `√n = o(n)` |
| `FalseTwoPointStatement` | true (`e^{−1} ≤ 1/2`; `ℓ_n > 0` for `n ≥ 1`) | true |
| `FalseMixStatement` | true (`p_n → 1/2` because the weight of `E` is `e^{−n²}`) | true |
| `ThreeTwoPointStatement` | excluded by `2 ≤ r` | excluded by `2 ≤ r` |
| `LogUniformStatement` | **false** (F1) | true |
| `P2DefaultMassStatement` | true (`β ℓ_n = κ n^{−1/2}` at every `r`) | true |

`2 ≤ r` in `ThreeTwoPointStatement` is needed and is enough. At `r = 1` the first case fails for `D₀ ≥ 1` (the residual is `½ e^{(D₀ − 1)√n}`). At `r = 0` the second case fails (`d_n = 1`, so `C_R = ½ e^{D₀}` satisfies the condition).

## (d) Definitions and totalization traps

**Is each definition the paper's object?**

| Definition (line) | Paper object | Verdict |
|---|---|---|
| `laplaceProd` (75) | `Q_λ`, product of `(λ/2)e^{−λ|u|}` | Yes. A probability measure for `λ > 0`. For `λ ≤ 0` it is the zero measure (if `m ≥ 1`); never used there |
| `nuMeasure` (80) | `ν_λ`, image of `Leb_r ⊗ Q_λ` under `(c,u) ↦ Nc + Su` | Yes. The map is measurable, so `Measure.map` is the true image, not the default 0. `ν` need not be σ-finite for general `N`; C1 does not need it |
| `evidence` (85) | `N_λ(B)` of `eq:mix` | Yes. `L̂(θ − θ*) = Q_y(θ) − Q*`. The integrand is measurable (the `if` in `checkLoss` is on a measurable set), so `∫⁻` is the true integral |
| `ballVol` (61) | `V_r` | Yes. Open unit ball in coordinates; finite volume, so `toReal` is exact. `ballVol 0 = 1` |
| `twoPointMix` (251) | `(1 − e^{−n²})(½δ_{ℓ_n/2} + ½δ_{ℓ_n}) + e^{−n²}E` | Yes. Both weights are non-negative, so `ofReal` is exact and they sum to 1 |
| `expLaw` (246) | `E`, exponential with mean one | Yes |
| `p2Default` (334) | `Gamma(1, n^{−r})` given `λ ≥ ℓ_n` | Yes, in the rate parametrization. The paper's exact mass `1 − exp(−3κ n^{−1/2})` confirms that `n^{−r}` is a rate. For `n > r` the normalizer is `e^{−κ n^{−1/2}} ∈ (0, 1)`, so `⁻¹` is finite and non-zero |
| `Window` (160) | Λ1 with constants `(κ', B₁, n₁)` | Yes. Closed interval; `κ' ≥ κ`, `B₁ ≥ 0` inside |
| `SoftFloor` (177) | Λ3S(H) | Yes; equivalent to the paper's, see F3 |
| `SoftFloorInf` (182) | Λ3S^∞ | Yes. `−log p_n/n → ∞` (with `−log 0 = ∞`) iff for every `A`, eventually `p_n ≤ e^{−An}` |

**Traps.**

| Trap | Where it could bite | Result |
|---|---|---|
| `Real.log 0 = 0` | `−log p_n` | Avoided: all conditions are written `p_n ≤ ofReal (exp (−X))`. `Real.log` appears at lines 282, 303, 314, 325 only, with positive arguments: `log 2`; `p n > 0`; `√n/κ > 1` under `κ² < n`; `κ'/κ > 1` |
| `x / 0 = 0` | `dn` at `r = 0`; `C_R / dn`; `−log(p n)/n` at `n = 0` | `dn 0 n = 1`: harmless except in F1. `dn r n ≥ 1` whenever `n > r`, so `C_R / dn` is a true quotient. The value at `n = 0` does not affect a limit |
| `ofReal` of a negative | `C_R < 0` (line 173); weights (252, 286–287); masses (325, 345) | `C_R < 0`: T7 and F3, safe. Weights and masses are non-negative on the stated domains |
| `toReal` of ∞ | `ballVol`; line 278 | Both measures are finite |
| `∫⁻` of a non-measurable function | `evidence`; C1; C3 | All integrands are measurable. In C1 the inner integral is measurable in `u` (Tonelli) |
| rpow at 0 | `dn r 0`, `floorLvl κ r 0` | `floorLvl κ r 0 = 0` for every `r`, and `dn r 0 = 0` for `r ≥ 1`. Every clause that uses them has `r < n`, so `n ≥ 1`. The "eventually" and `Tendsto` clauses ignore `n = 0`. `FalseMixStatement` clause 2 at `n = 0`: the prior is `E`, and the clause holds |
| Nat subtraction `n − (k+1)` | `EvidenceEnvelopeStatement` | `k + 1 < n` is a hypothesis, so `n − (k+1) = m ≥ 1`. The types of `diffOp (k+1) n` and of `S` agree |
| `⁻¹` of 0 or ∞ in `ℝ≥0∞` | `p2Default` | Only at `n ≤ r` (for example `n = 0`), which no clause uses |

**Vacuity.** No statement is vacuous or true by a definition.
- `SoftFloorWith` with `C_R < 0` reads "`p_n = 0` from `n_S` on"; see F3.
- `logUniform` at small `n` (`n ≤ κ²` or `n ≤ r`) is `δ_{ℓ_n}`; Λ0 and Λ3H hold there for `n > r`, as in the paper's fix X2.
- `nuMeasure` is a true image measure.
- In `ThreeTwoPointStatement`, `∀ p ∈ {p₁, p₂}` unfolds to `p = p₁ ∨ p = p₂`; the `let` bindings are plain definitions. The negative clause is a real claim: it fails for `D₀ < 0`, so `0 ≤ D₀` is needed, and the paper's `D₀` is positive.
- The hypotheses of `EvidenceEnvelopeStatement` can all hold: `ker D` has dimension `k + 1`, and `D` is onto, so it has a right inverse.

## (e) T1–T16 check

| # | Stated class | Correct? | Note |
|---|---|---|---|
| T1 | Weaker hypothesis | Yes | The proof of `lem:ev` uses only orthonormal columns and `Q` a probability |
| T2 | Equivalent | Yes | The integrand is measurable and positive, and the bound is finite |
| T3 | Equivalent | Yes | For `p_n ∈ [0, ∞)`. If `G n` is not finite the Lean hypothesis is false, which is harmless |
| T4 | Equivalent | Yes | All four reformulations checked; `d_n > 0` and `n ≥ 1` on the relevant indices |
| T5 | Weaker hypothesis | Yes | (d) and (e) stay true for negative `D₀`. The second case of R2.2 needs `D₀ ≥ 0` |
| T6 | Weaker hypothesis | Yes | Checked for arbitrary measures, also with `p_n = ∞` |
| T7 | Weaker / equivalent as used | Yes, incomplete | F3 |
| T8 | Equivalent | Yes | `G(Iic 0) = 0` with total mass 1 |
| T9 | Equivalent | Yes | |
| T10 | Scope | Yes | |
| T11 | Stronger conclusion | Yes | |
| T12 | Equivalent | Yes | `r ≥ 2` is also necessary; see (c) |
| T13 | Equivalent | Yes | The same holds for the other priors (U7) |
| T14 | Equivalent / scope | Yes | Rate parametrization confirmed by the exact mass |
| T15 | Equivalent | Yes | |
| T16 | Equivalent | Yes | `Icc ℓ_n ℓ_n = {ℓ_n}` |

Complete? No: see F2 (U1–U10).

## (f) Commands run

One Lean run, in the built copy of the project outside the repo (commit `882ec27`, which has `BQTF.Spec` but not the T21 module). The scratch file, also outside the repo, is a verbatim copy of `lean/BQTF/T21/Spec.lean` followed by the examples below. Command: `lake env lean T21Audit.lean`.

```lean
namespace BQTF.T21
open Real
-- r = 0: d_n = 1 for every n
example (n : ℕ) : dn 0 n = 1 := by simp [dn]
-- r = 1: d_n = n^(1/2)
example (n : ℕ) : dn 1 n = (n : ℝ) ^ ((1 : ℝ) / 2) := by simp [dn]
-- the floor level at n = 0 is 0, for every r
example (κ : ℝ) (r : ℕ) : floorLvl κ r 0 = 0 := by
  have hne : ((r : ℝ) - 1 / 2) ≠ 0 := by
    intro h
    have h2 : (2 * r : ℝ) = 1 := by linarith
    have h3 : 2 * r = 1 := by exact_mod_cast h2
    omega
  simp only [floorLvl, Nat.cast_zero]
  rw [Real.zero_rpow hne, mul_zero]
-- negative C_R: the right side of SoftFloorWith is 0
example (d : ℝ) (hd : 0 < d) : ENNReal.ofReal (-1 / d) = 0 := by
  apply ENNReal.ofReal_of_nonpos
  have : 0 < 1 / d := by positivity
  linarith [show -1 / d = -(1 / d) by ring]
-- at r = 0 the window clause of LogUniformStatement asks for a constant lower bound
example (κ κ' B₁ : ℝ) (n₁ : ℕ) (G : ℕ → Measure ℝ) (h : Window κ κ' B₁ 0 n₁ G) :
    ∀ n, n₁ ≤ n → 0 < n →
      ENNReal.ofReal (Real.exp (-B₁)) ≤ G n (Set.Icc (floorLvl κ 0 n) (floorLvl κ' 0 n)) := by
  intro n hn hpos
  have := h.2.2 n hn hpos
  simpa [dn] using this
#check @LogUniformStatement
end BQTF.T21
```

Output (exit code 0, no errors, no warnings):

```
LogUniformStatement : Prop
```

What this shows: the Spec copy elaborates against the built `BQTF.Spec`; `dn 0 n = 1`; `floorLvl κ r 0 = 0`; a negative `C_R` gives 0 on the right side; and at `r = 0` the window condition is a lower bound by the constant `e^{−B₁}`. The last one is the Lean half of F1. The other half, that the log-uniform window mass tends to 0, is by hand.

Everything else in this audit is by reading and hand argument. I did not build the repo's `BQTF.T21.Spec` module itself; the Lean head reports that it compiles.

## (g) Not settled by machine

- The truth of each statement on its domain is argued by hand, not proved in Lean. That is the next step under rule L2.
- C3 at general `r` rests on the standard radial formula `∫ e^{−a‖c‖} dc = r V_r Γ(r) a^{−r}`; I did not check which Mathlib lemma will carry it.
