import BQTF.Spec

/-!
# T21 Phase A: specification (statements only)

Source: `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` at commit 15aa20a, which the round-2 judge
declared SETTLED. Rule L2: this module states the results and proves none of them. Every
statement below is a `Prop` definition; the proofs go in separate modules after the statement
audit. `docs/T21_statements.md` maps each statement to the paper and lists every difference.

This module is new. It imports `BQTF.Spec` only to reuse the check loss `checkLoss` and the
difference operator `diffOp`, and it changes nothing there (rule L1).

All statements are in the paper's unit-scale coordinates (§1, "Unit-scale coordinates"): `y`,
`θ`, `θ*` are divided by `σ₀`, and `G n` is the law of the unit-scale penalty `λ = σ₀ λ_raw`.

## Scope (HQ order of 12-03, in priority order)

1. The evidence envelope, Lemma `lem:ev`, with its steps C1 (evidence identity),
   C2 (projected check-loss inequality) and C3 (flat-coordinate integral).
2. Lemma `lem:forms` (a)–(f): the forms of the soft floor.
3. Proposition `prop:false` (R2.3): the mass computations of the two-point counterexamples.
   Also the two-point priors of Proposition `prop:three`(b) (R2.2).
4. Stretch: the menu mass computations of Proposition `prop:v4` (log-uniform window) and the
   exact default mass of Proposition `prop:v1` (P2 at `a₀ = b₀ = 1`, `κ' = 4κ`).

## Conventions (see `docs/T21_statements.md` §1)

* Vectors are `Fin n → ℝ`. Every Euclidean norm is the explicit `eucNorm`, never Mathlib's
  sup norm on `Fin n → ℝ`.
* Matrices act by `Matrix.mulVec` (`N *ᵥ c`).
* Prior masses are `ℝ≥0∞`-valued. A condition the paper writes as `−log p_n ≥ X`, with the
  convention `−log 0 = ∞`, is written `G n (Ioo 0 ℓ_n) ≤ ofReal (exp (−X))`. The two are
  equivalent for every `p_n ∈ [0, ∞)`, and the form avoids `Real.log 0 = 0`.
* `n > r` is written `r < n` and is carried explicitly wherever the paper's `n > r` is implicit.
-/

open MeasureTheory Filter Topology Finset
open scoped ENNReal Matrix

noncomputable section

namespace BQTF.T21

/-! ## §1 Notation -/

/-- `a_τ = min(τ, 1 − τ)`. -/
def aTau (τ : ℝ) : ℝ := min τ (1 - τ)

/-- `d_n = n^{1/(2r)}`. -/
def dn (r n : ℕ) : ℝ := (n : ℝ) ^ ((1 : ℝ) / (2 * (r : ℝ)))

/-- The floor level `ℓ_n = κ n^{r − 1/2}`. With `κ'` in place of `κ` it is the upper end
`κ' n^{r − 1/2}` of the window `W`. -/
def floorLvl (κ : ℝ) (r n : ℕ) : ℝ := κ * (n : ℝ) ^ ((r : ℝ) - 1 / 2)

/-- The Euclidean norm `‖v‖₂ = (∑ v_i²)^{1/2}`. -/
def eucNorm {m : ℕ} (v : Fin m → ℝ) : ℝ := Real.sqrt (∑ i, v i ^ 2)

/-- `V_r`, the Lebesgue volume of the Euclidean unit ball of `ℝ^r`, written in coordinates. -/
def ballVol (r : ℕ) : ℝ := (volume {c : Fin r → ℝ | ∑ i, c i ^ 2 < 1}).toReal

/-- `Q_y(θ) = ∑_i ρ_τ(y_i − θ_i)` (proof of `lem:ev`). -/
def checkSum {n : ℕ} (τ : ℝ) (y θ : Fin n → ℝ) : ℝ := ∑ i, checkLoss τ (y i - θ i)

/-- `Q* = ∑_i ρ_τ(Z_i)` with `Z_i = y_i − θ*_i`: the check loss of the data at the truth. -/
def Qstar {n : ℕ} (τ : ℝ) (y θs : Fin n → ℝ) : ℝ := ∑ i, checkLoss τ (y i - θs i)

/-- `L̂(δ) = ∑_i {ρ_τ(Z_i − δ_i) − ρ_τ(Z_i)}` with `Z_i = y_i − θ*_i`. -/
def Lhat {n : ℕ} (τ : ℝ) (y θs δ : Fin n → ℝ) : ℝ :=
  ∑ i, (checkLoss τ ((y i - θs i) - δ i) - checkLoss τ (y i - θs i))

/-- The product Laplace law `Q_λ` of `u = Dθ ∈ ℝ^m`: independent coordinates with density
`(λ/2) e^{−λ|u|}` (§1, "Working model", in unit-scale coordinates). -/
def laplaceProd (m : ℕ) (lam : ℝ) : Measure (Fin m → ℝ) :=
  Measure.pi fun _ => volume.withDensity fun u => ENNReal.ofReal (lam / 2 * Real.exp (-(lam * |u|)))

/-- `ν`: the image of `Leb_r ⊗ Q` under `(c, u) ↦ N c + S u` (§1, the posterior as a mixture).
With `Q = Q_λ` this is the paper's `ν_λ`. -/
def nuMeasure {n r m : ℕ} (N : Matrix (Fin n) (Fin r) ℝ) (S : Matrix (Fin n) (Fin m) ℝ)
    (Q : Measure (Fin m → ℝ)) : Measure (Fin n → ℝ) :=
  ((volume : Measure (Fin r → ℝ)).prod Q).map fun p => N *ᵥ p.1 + S *ᵥ p.2

/-- `N_λ(B) = ∫_B e^{−L̂(θ − θ*)} dν_λ(θ)` (eq. `eq:mix`), with `ν` in place of `ν_λ`. -/
def evidence {n : ℕ} (τ : ℝ) (y θs : Fin n → ℝ) (ν : Measure (Fin n → ℝ))
    (B : Set (Fin n → ℝ)) : ℝ≥0∞ :=
  ∫⁻ θ in B, ENNReal.ofReal (Real.exp (-(Lhat τ y θs (θ - θs)))) ∂ν

/-- The constant `C_ev = r! V_r a_τ^{−r}` of `lem:ev`. -/
def Cev (τ : ℝ) (r : ℕ) : ℝ := (r.factorial : ℝ) * ballVol r * (aTau τ)⁻¹ ^ r

/-! ## Item 1: the evidence envelope (`lem:ev`) and its steps C1–C3 -/

/-- **C1, the evidence identity** (first display of the proof of `lem:ev`):
`N(ℝⁿ) = e^{Q*} ∫ {∫_{ℝ^r} e^{−Q_y(Nc + Su)} dc} dQ(u)`.
Stated for any matrices `N`, `S` and any probability measure `Q`; the paper's instance is
`Q = Q_λ`. -/
def EvidenceIdentityStatement : Prop :=
  ∀ (τ : ℝ) (n r m : ℕ) (N : Matrix (Fin n) (Fin r) ℝ) (S : Matrix (Fin n) (Fin m) ℝ)
    (Q : Measure (Fin m → ℝ)), IsProbabilityMeasure Q →
    ∀ y θs : Fin n → ℝ,
      evidence τ y θs (nuMeasure N S Q) Set.univ =
        ENNReal.ofReal (Real.exp (Qstar τ y θs)) *
          ∫⁻ u, (∫⁻ c : Fin r → ℝ,
            ENNReal.ofReal (Real.exp (-(checkSum τ y (N *ᵥ c + S *ᵥ u))))) ∂Q

/-- **C2, the projected check-loss inequality** (second display of the proof of `lem:ev`): if `N`
has orthonormal columns (`Nᵀ N = I`), then for every `y`, `w`, `c`,
`Q_y(Nc + w) ≥ a_τ ‖Nᵀ(y − w) − c‖₂`. The paper takes `w = Su`, so that `y − w` is its `v = y − Su`. -/
def ProjectedCheckLossStatement : Prop :=
  ∀ (τ : ℝ), 0 < τ → τ < 1 → ∀ (n r : ℕ) (N : Matrix (Fin n) (Fin r) ℝ), Nᵀ * N = 1 →
    ∀ (y w : Fin n → ℝ) (c : Fin r → ℝ),
      aTau τ * eucNorm (Nᵀ *ᵥ (y - w) - c) ≤ checkSum τ y (N *ᵥ c + w)

/-- **C3, the flat-coordinate integral** (end of the proof of `lem:ev`): for `a > 0` and every
centre `w ∈ ℝ^r`, `∫_{ℝ^r} e^{−a‖c − w‖₂} dc = r! V_r a^{−r}`. -/
def FlatIntegralStatement : Prop :=
  ∀ (r : ℕ) (a : ℝ), 0 < a → ∀ w : Fin r → ℝ,
    ∫⁻ c : Fin r → ℝ, ENNReal.ofReal (Real.exp (-(a * eucNorm (c - w)))) =
      ENNReal.ofReal ((r.factorial : ℝ) * ballVol r * a⁻¹ ^ r)

/-- **Lemma `lem:ev`, the evidence envelope, general form.** For every `τ ∈ (0,1)`, every `N`
with orthonormal columns, every `S`, every probability measure `Q` on `ℝ^m`, every data vector `y`
and every truth `θ*`: `0 < N(ℝⁿ) ≤ C_ev e^{Q*}`. No event and no law of `y` is involved.
The paper's statement is the instance `Q = Q_λ` (`EvidenceEnvelopeStatement`). -/
def EvidenceEnvelopeGeneralStatement : Prop :=
  ∀ (τ : ℝ), 0 < τ → τ < 1 → ∀ (n r m : ℕ) (N : Matrix (Fin n) (Fin r) ℝ), Nᵀ * N = 1 →
    ∀ (S : Matrix (Fin n) (Fin m) ℝ) (Q : Measure (Fin m → ℝ)), IsProbabilityMeasure Q →
    ∀ y θs : Fin n → ℝ,
      0 < evidence τ y θs (nuMeasure N S Q) Set.univ ∧
        evidence τ y θs (nuMeasure N S Q) Set.univ ≤
          ENNReal.ofReal (Cev τ r * Real.exp (Qstar τ y θs))

/-- **Lemma `lem:ev`, the evidence envelope, as in the paper.** Setting of §1: `τ ∈ (0,1)`,
`k ≥ 1`, `r = k + 1`, `n > r`, `D = D^{(r)}` (`diffOp r n`), `m = n − r`; `N` an orthonormal basis
of `ker D` (orthonormal columns whose span is `ker D`); `S` with `D S = I_m`; `Q_λ` the product
Laplace law. For every `λ > 0`, every data vector `y` and every truth `θ*`:
`0 < N_λ(ℝⁿ) ≤ r! V_r a_τ^{−r} e^{Q*}`. -/
def EvidenceEnvelopeStatement : Prop :=
  ∀ (τ : ℝ), 0 < τ → τ < 1 → ∀ (k n : ℕ), 1 ≤ k → k + 1 < n →
    ∀ (N : Matrix (Fin n) (Fin (k + 1)) ℝ), Nᵀ * N = 1 →
      (∀ θ : Fin n → ℝ, diffOp (k + 1) n θ = 0 ↔ ∃ c, θ = N *ᵥ c) →
    ∀ (S : Matrix (Fin n) (Fin (n - (k + 1))) ℝ), (∀ u, diffOp (k + 1) n (S *ᵥ u) = u) →
    ∀ (lam : ℝ), 0 < lam → ∀ y θs : Fin n → ℝ,
      0 < evidence τ y θs (nuMeasure N S (laplaceProd (n - (k + 1)) lam)) Set.univ ∧
        evidence τ y θs (nuMeasure N S (laplaceProd (n - (k + 1)) lam)) Set.univ ≤
          ENNReal.ofReal (Cev τ (k + 1) * Real.exp (Qstar τ y θs))

/-! ## The conditions on the prior (Definition `def:Lambda`)

`G : ℕ → Measure ℝ` is the sequence `(G_n)` of laws of the unit-scale penalty. The data play no
part in `G`; this is the "does not depend on the data" clause of `Λ0`, by construction. -/

/-- `Λ0`: for every `n > r`, `G_n` is a probability law on `(0, ∞)`. -/
def Lambda0 (r : ℕ) (G : ℕ → Measure ℝ) : Prop :=
  ∀ n, r < n → IsProbabilityMeasure (G n) ∧ G n (Set.Iic 0) = 0

/-- `Λ1`, the floor-order window, with its constants `(κ', B₁, n₁)`:
`κ' ≥ κ`, `B₁ ≥ 0`, and `G_n([ℓ_n, κ' n^{r−1/2}]) ≥ exp(−B₁ d_n)` for every `n ≥ n₁` (and `n > r`). -/
def Window (κ κ' B₁ : ℝ) (r n₁ : ℕ) (G : ℕ → Measure ℝ) : Prop :=
  κ ≤ κ' ∧ 0 ≤ B₁ ∧ ∀ n, n₁ ≤ n → r < n →
    ENNReal.ofReal (Real.exp (-(B₁ * dn r n))) ≤ G n (Set.Icc (floorLvl κ r n) (floorLvl κ' r n))

/-- `Λ3H`, the hard floor: `G_n((0, ℓ_n)) = 0` for every `n > r`. -/
def HardFloor (κ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ) : Prop :=
  ∀ n, r < n → G n (Set.Ioo 0 (floorLvl κ r n)) = 0

/-- `Λ3S(H)` with given constants `(C_R, n_S)` and a given `D₀`:
`p_n exp{H n + D₀ d_n} ≤ C_R / d_n` for every `n ≥ n_S` (and `n > r`), `p_n = G_n((0, ℓ_n))`. -/
def SoftFloorWith (κ H D₀ C_R : ℝ) (r n_S : ℕ) (G : ℕ → Measure ℝ) : Prop :=
  ∀ n, n_S ≤ n → r < n →
    G n (Set.Ioo 0 (floorLvl κ r n)) * ENNReal.ofReal (Real.exp (H * n + D₀ * dn r n)) ≤
      ENNReal.ofReal (C_R / dn r n)

/-- `Λ3S(H)`, the soft floor at level `H`: there are `C_R < ∞` and `n_S` with
`SoftFloorWith κ H D₀ C_R r n_S G`. -/
def SoftFloor (κ H D₀ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ) : Prop :=
  ∃ (C_R : ℝ) (n_S : ℕ), SoftFloorWith κ H D₀ C_R r n_S G

/-- `Λ3S^∞`: `−log p_n / n → ∞` (with `−log 0 = ∞`), written as: for every `A`,
eventually `p_n ≤ e^{−A n}`. -/
def SoftFloorInf (κ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ) : Prop :=
  ∀ A : ℝ, ∀ᶠ n : ℕ in atTop,
    G n (Set.Ioo 0 (floorLvl κ r n)) ≤ ENNReal.ofReal (Real.exp (-(A * n)))

/-! ## Item 2: Lemma `lem:forms`, the forms of the soft floor

`D₀` is the paper's `B₁ + 4 C_D C₁'`, a fixed finite constant. The proofs of (a)–(f) use only that
it is a fixed real number, so (a)–(f) are stated for every real `D₀`. -/

/-- `lem:forms`(a): `Λ3H` implies `Λ3S(H)` for every `H`, with `C_R = 0`. -/
def FormsAStatement : Prop :=
  ∀ (κ H D₀ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ),
    HardFloor κ r G → ∃ n_S, SoftFloorWith κ H D₀ 0 r n_S G

/-- `lem:forms`(b): if `−log p_n ≥ H n + (D₀ + 1) d_n` for all large `n`, then `Λ3S(H)` holds
with `C_R = 1/e`. -/
def FormsBStatement : Prop :=
  ∀ (κ H D₀ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ),
    (∀ᶠ n : ℕ in atTop, G n (Set.Ioo 0 (floorLvl κ r n)) ≤
        ENNReal.ofReal (Real.exp (-(H * n + (D₀ + 1) * dn r n)))) →
      ∃ n_S, SoftFloorWith κ H D₀ (Real.exp (-1)) r n_S G

/-- `lem:forms`(c): if `liminf_n (−log p_n)/n > H`, that is, if there is `η > 0` with
`−log p_n ≥ (H + η) n` for all large `n`, then `Λ3S(H)` holds with `C_R = 1/e`. -/
def FormsCStatement : Prop :=
  ∀ (κ H D₀ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ),
    (∃ η : ℝ, 0 < η ∧ ∀ᶠ n : ℕ in atTop, G n (Set.Ioo 0 (floorLvl κ r n)) ≤
        ENNReal.ofReal (Real.exp (-((H + η) * n)))) →
      ∃ n_S, SoftFloorWith κ H D₀ (Real.exp (-1)) r n_S G

/-- `lem:forms`(d): `Λ3S(H)` implies `liminf_n (−log p_n)/n ≥ H`, that is, for every `H' < H`,
`−log p_n ≥ H' n` for all large `n`. -/
def FormsDStatement : Prop :=
  ∀ (κ H D₀ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ),
    SoftFloor κ H D₀ r G → ∀ H' : ℝ, H' < H →
      ∀ᶠ n : ℕ in atTop, G n (Set.Ioo 0 (floorLvl κ r n)) ≤ ENNReal.ofReal (Real.exp (-(H' * n)))

/-- `lem:forms`(e): `Λ3S^∞` holds if and only if `Λ3S(H)` holds for every `H ∈ [0, ∞)`; under
`Λ3S^∞` one may take `C_R = 1` at every `H`, with `n_S = n_S(H)`. -/
def FormsEStatement : Prop :=
  ∀ (κ D₀ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ),
    (SoftFloorInf κ r G ↔ ∀ H : ℝ, 0 ≤ H → SoftFloor κ H D₀ r G) ∧
      (SoftFloorInf κ r G → ∀ H : ℝ, 0 ≤ H → ∃ n_S, SoftFloorWith κ H D₀ 1 r n_S G)

/-- `lem:forms`(f): if `(−log p_n − H n)/d_n → ∞`, that is, if for every `A`,
`−log p_n ≥ H n + A d_n` for all large `n`, then `Λ3S(H)` holds with `C_R = 1/e`; and the
hypothesis of (c) implies this one. -/
def FormsFStatement : Prop :=
  ∀ (κ H D₀ : ℝ) (r : ℕ) (G : ℕ → Measure ℝ),
    ((∀ A : ℝ, ∀ᶠ n : ℕ in atTop, G n (Set.Ioo 0 (floorLvl κ r n)) ≤
        ENNReal.ofReal (Real.exp (-(H * n + A * dn r n)))) →
      ∃ n_S, SoftFloorWith κ H D₀ (Real.exp (-1)) r n_S G) ∧
    ((∃ η : ℝ, 0 < η ∧ ∀ᶠ n : ℕ in atTop, G n (Set.Ioo 0 (floorLvl κ r n)) ≤
        ENNReal.ofReal (Real.exp (-((H + η) * n)))) →
      ∀ A : ℝ, ∀ᶠ n : ℕ in atTop, G n (Set.Ioo 0 (floorLvl κ r n)) ≤
        ENNReal.ofReal (Real.exp (-(H * n + A * dn r n))))

/-! ## Item 3: the two-point counterexamples (`prop:false`, R2.3; `prop:three`(b), R2.2) -/

/-- The two-point prior of `prop:false`(a): `G_n = ½ δ_{ℓ_n/2} + ½ δ_{ℓ_n}`. -/
def twoPoint (κ : ℝ) (r n : ℕ) : Measure ℝ :=
  (1 / 2 : ℝ≥0∞) • Measure.dirac (floorLvl κ r n / 2) + (1 / 2 : ℝ≥0∞) • Measure.dirac (floorLvl κ r n)

/-- The exponential law `E` with mean one, density `e^{−x}` on `(0, ∞)`. -/
def expLaw : Measure ℝ :=
  volume.withDensity (Set.indicator (Set.Ioi 0) fun x => ENNReal.ofReal (Real.exp (-x)))

/-- The prior of `prop:false`(b):
`G_n = (1 − e^{−n²}) (½ δ_{ℓ_n/2} + ½ δ_{ℓ_n}) + e^{−n²} E`. -/
def twoPointMix (κ : ℝ) (r n : ℕ) : Measure ℝ :=
  ENNReal.ofReal (1 - Real.exp (-((n : ℝ) ^ 2))) • twoPoint κ r n +
    ENNReal.ofReal (Real.exp (-((n : ℝ) ^ 2))) • expLaw

/-- **`prop:false`(a), the mass computations.** For `κ > 0` and `G_n = ½ δ_{ℓ_n/2} + ½ δ_{ℓ_n}`:
`Λ0` holds; `p_n = G_n((0, ℓ_n)) = ½` for every `n > r`; the window at the prescribed floor holds,
`G_n([ℓ_n, κ n^{r−1/2}]) = G_n({ℓ_n}) ≥ e^{−d_n}` for every `n > r`; and at the floor constant `κ/2`,
`Λ3H` holds and `Λ1` holds with `κ' = κ`, `B₁ = 0`, at every `n > r`. (These are the hypotheses
under which the proof applies Theorem I; Theorem I itself is not formalized here.) -/
def FalseTwoPointStatement : Prop :=
  ∀ (κ : ℝ), 0 < κ → ∀ r : ℕ,
    Lambda0 r (twoPoint κ r) ∧
    (∀ n, r < n → twoPoint κ r n (Set.Ioo 0 (floorLvl κ r n)) = 1 / 2) ∧
    (∀ n, r < n → ENNReal.ofReal (Real.exp (-(dn r n))) ≤
      twoPoint κ r n (Set.Icc (floorLvl κ r n) (floorLvl κ r n))) ∧
    HardFloor (κ / 2) r (twoPoint κ r) ∧
    Window (κ / 2) κ 0 r 0 (twoPoint κ r)

/-- **`prop:false`(b), the mass computations.** For `κ > 0` and
`G_n = (1 − e^{−n²})(½ δ_{ℓ_n/2} + ½ δ_{ℓ_n}) + e^{−n²} E`: `Λ0` holds; `G_n((0, c)) > 0` for every
`c > 0` and every `n`; `p_n → ½`; at the floor constant `κ/2` the mass below the floor is at most
`e^{−n²}` for every `n > r`, so `Λ3S^∞` holds there; and `Λ1` holds at that floor with `κ' = κ`,
`B₁ = log 2`, at every `n > r`. -/
def FalseMixStatement : Prop :=
  ∀ (κ : ℝ), 0 < κ → ∀ r : ℕ,
    Lambda0 r (twoPointMix κ r) ∧
    (∀ (c : ℝ), 0 < c → ∀ n, 0 < twoPointMix κ r n (Set.Ioo 0 c)) ∧
    Tendsto (fun n => (twoPointMix κ r n (Set.Ioo 0 (floorLvl κ r n))).toReal) atTop (𝓝 (1 / 2)) ∧
    (∀ n, r < n → twoPointMix κ r n (Set.Ioo 0 (floorLvl (κ / 2) r n)) ≤
      ENNReal.ofReal (Real.exp (-((n : ℝ) ^ 2)))) ∧
    SoftFloorInf (κ / 2) r (twoPointMix κ r) ∧
    Window (κ / 2) κ (Real.log 2) r 0 (twoPointMix κ r)

/-- The two-point prior of `prop:three`(b): `G_n = p_n δ_{ℓ_n/2} + (1 − p_n) δ_{ℓ_n}`. -/
def twoPointP (κ : ℝ) (p : ℕ → ℝ) (r n : ℕ) : Measure ℝ :=
  ENNReal.ofReal (p n) • Measure.dirac (floorLvl κ r n / 2) +
    ENNReal.ofReal (1 - p n) • Measure.dirac (floorLvl κ r n)

/-- **`prop:three`(b): `H = b(κ)` decides nothing.** Let `κ > 0`, `b ≥ 0`, `r ≥ 2` (`r = k + 1`,
`k ≥ 1`). For `p_n = ½ e^{−bn−√n}` and for `p_n = ½ e^{−bn}`, with `G_n = p_n δ_{ℓ_n/2} + (1 − p_n) δ_{ℓ_n}`:
`Λ0` holds; `p_n = G_n((0, ℓ_n))` for every `n > r`; `Λ1` holds with `κ' = κ` and `B₁ = 1` at every
`n > r`; and `b(κ) = b`, here a limit, `−log p_n / n → b`. In the first case `Λ3S(b)` holds, for
every `D₀`. In the second case `Λ3S(b)` fails, for every `(C_R, n_S)` and every `D₀ ≥ 0` (the paper's
`D₀ = B₁ + 4 C_D C₁'` is positive). -/
def ThreeTwoPointStatement : Prop :=
  ∀ (κ b : ℝ), 0 < κ → 0 ≤ b → ∀ r : ℕ, 2 ≤ r →
    let p₁ : ℕ → ℝ := fun n => (1 / 2) * Real.exp (-(b * n) - Real.sqrt n)
    let p₂ : ℕ → ℝ := fun n => (1 / 2) * Real.exp (-(b * n))
    (∀ p ∈ ({p₁, p₂} : Set (ℕ → ℝ)),
      Lambda0 r (twoPointP κ p r) ∧
      (∀ n, r < n → twoPointP κ p r n (Set.Ioo 0 (floorLvl κ r n)) = ENNReal.ofReal (p n)) ∧
      Window κ κ 1 r 0 (twoPointP κ p r) ∧
      Tendsto (fun n : ℕ => -Real.log (p n) / n) atTop (𝓝 b)) ∧
    (∀ D₀ : ℝ, SoftFloor κ b D₀ r (twoPointP κ p₁ r)) ∧
    (∀ D₀ : ℝ, 0 ≤ D₀ → ¬ SoftFloor κ b D₀ r (twoPointP κ p₂ r))

/-! ## Item 4 (stretch): menu mass computations -/

/-- The log-uniform prior of `prop:v4` (item 4): for `n > max{r, κ²}`, density
`{λ log(√n/κ)}⁻¹` on `[ℓ_n, n^r]`; for `r < n ≤ κ²` (and, by convention here, `n ≤ r`), `δ_{ℓ_n}`. -/
def logUniform (κ : ℝ) (r n : ℕ) : Measure ℝ :=
  if κ ^ 2 < n ∧ r < n then
    volume.withDensity (Set.indicator (Set.Icc (floorLvl κ r n) ((n : ℝ) ^ r))
      fun lam => ENNReal.ofReal (1 / (lam * Real.log (Real.sqrt n / κ))))
  else Measure.dirac (floorLvl κ r n)

/-- **`prop:v4`, the log-uniform prior.** For `κ > 0` and `r ≥ 1` (the paper has `r = k + 1 ≥ 2`; at
`r = 0` the window clause is false, because `d_n = 1` there): `Λ0` and `Λ3H` hold at every `n > r`; for
`n > max{r, κ²}` and `κ < κ' ≤ √n`, `G_n([ℓ_n, κ' n^{r−1/2}]) = log(κ'/κ) / log(√n/κ)`; and `Λ1` holds
with any `B₁ > 0` for large `n`, for every `κ' > κ`. -/
def LogUniformStatement : Prop :=
  ∀ (κ : ℝ), 0 < κ → ∀ r : ℕ, 1 ≤ r →
    Lambda0 r (logUniform κ r) ∧ HardFloor κ r (logUniform κ r) ∧
    (∀ (n : ℕ) (κ' : ℝ), r < n → κ ^ 2 < n → κ < κ' → κ' ≤ Real.sqrt n →
      logUniform κ r n (Set.Icc (floorLvl κ r n) (floorLvl κ' r n)) =
        ENNReal.ofReal (Real.log (κ' / κ) / Real.log (Real.sqrt n / κ))) ∧
    (∀ κ' B₁ : ℝ, κ < κ' → 0 < B₁ → ∃ n₁, Window κ κ' B₁ r n₁ (logUniform κ r))

/-- The exponential law with rate `β > 0` (the `Gamma(1, β)` law), density `β e^{−βλ}` on `(0, ∞)`. -/
def expRate (β : ℝ) : Measure ℝ :=
  volume.withDensity (Set.indicator (Set.Ioi 0) fun x => ENNReal.ofReal (β * Real.exp (-(β * x))))

/-- P2 at its default `a₀ = b₀ = 1` (`prop:v1`): `λ ~ Gamma(1, n^{−r})` given `λ ≥ ℓ_n`, that is
the `Gamma(1, n^{−r})` law restricted to `[ℓ_n, ∞)` and divided by its mass there. -/
def p2Default (κ : ℝ) (r n : ℕ) : Measure ℝ :=
  (expRate (((n : ℝ) ^ r)⁻¹) (Set.Ici (floorLvl κ r n)))⁻¹ •
    (expRate (((n : ℝ) ^ r)⁻¹)).restrict (Set.Ici (floorLvl κ r n))

/-- **`prop:v1`, the exact default mass of P2.** For `κ > 0` and `n > r`: `Λ0` and `Λ3H` hold, and at
`a₀ = b₀ = 1`, `κ' = 4κ`, `G_n([ℓ_n, 4κ n^{r−1/2}]) = 1 − exp(−3κ n^{−1/2})`. -/
def P2DefaultMassStatement : Prop :=
  ∀ (κ : ℝ), 0 < κ → ∀ r : ℕ,
    Lambda0 r (p2Default κ r) ∧ HardFloor κ r (p2Default κ r) ∧
    ∀ n, r < n →
      p2Default κ r n (Set.Icc (floorLvl κ r n) (floorLvl (4 * κ) r n)) =
        ENNReal.ofReal (1 - Real.exp (-(3 * κ * (n : ℝ) ^ (-(1 / 2 : ℝ)))))

end BQTF.T21
