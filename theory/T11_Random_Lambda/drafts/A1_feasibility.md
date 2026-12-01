# T-11 feasibility verdict, Adviser 1 (Fable): PRE-REVIEW

*2026-12-01. First written before the full draft; updated the same day to match `A1_fable.tex` (compiled, 19 pages). Nothing here is audited. Labels are those of the draft. Where this note and the draft differ, the draft wins.*

## (1) Verdict: PARTIAL

**Can a prior on λ give the Padilla-Thm-3-type guarantee without the oracle information?**

- **YES above a floor (PROVED, Cor A1).** Any prior supported on λ ≥ κn^{(2k+1)/2} with non-negligible mass at that order gives the rate of Theorem 1, n^{−(2k+1)/(2k+2)}, with no knowledge of V* and no further condition. σ is fixed as in Theorem 1; a working scale mismatched to the noise changes constants only.
- **YES for adaptation above the floor, with one extra condition (Thm A, Cor A2, A3).** If the prior also has a polynomial right tail, the posterior of λ moves to the truth's own best penalty. It attains V*^{1/(k+1)}n^{−(2k+1)/(2k+2)} without knowing V*, and Padilla's exponent n^{−(2k+2)/(2k+3)} when the (k+1)th differences are square-summable. The extra condition (L4) is one of:
  - (L4a) the prior penalises the effective dimension nλ^{−1/(k+1)} exponentially (PROVED);
  - (L4b) the working scale is not too small for the noise, σ₀f̲ ≥ f_*(k) (CONDITIONAL; f_* from the proof is far from sharp).
- **NO for the method's own prior, Gamma(a₀, b₀) with fixed hyperparameters and no floor (FALSE, Props C and D).** There are laws satisfying A, B and V* = 0 under which the posterior puts mass ≤ e^{−cn} near θ*; Theorem 1 holds for those laws.
  - (i) σ fixed: uniform noise wider than the working scale (for k = 2: uniform on [−40, 40], τ = ½, σ = 1).
  - (ii) σ learned: a clustered noise law at extreme τ (τ ≤ 2^{−(k+5)}). The mechanism is excluded at the median.
- **NO for the deterministic λ = c·n^{(2k+1)/2} on smoother truths (PROVED, Prop B).** Its posterior spread is at least c₀n^{−(2k+1)/(2k+2)} for every truth, so it gains nothing from extra smoothness.
- **OPEN:** Padilla's exponent over the whole class V* ≤ V̄ (C3; the earlier version of this note said NO, but I proved the spread bound at the floor order only); the floor theorem with σ learned (C2); truths rougher than the working order (C4); the sharp form of (L4b) (C1).

**Meng's story is partly true.** First half true: the deterministic λ is tied to the class with bounded V* at the working k and to the constant c. Second half false for the method's prior as it stands, true above a floor with a polynomial right tail under (L4).

**Sampler.** All candidate priors keep the θ block (P-MALA) and the z and σ blocks unchanged. Floor Gamma, scaled Gamma with floor, and two-level Gamma with floor keep a truncated-Gamma draw for λ. The Gamma prior on the effective dimension loses the Gamma form and needs one more slice draw of the kind ASIS already uses. Full conditionals are in Section 5 of the draft.

## (2) Confidence

| Claim | Confidence | Rests on |
|---|---|---|
| Rate of Theorem 1 for a prior above the floor (Cor A1) | high | full proof in the draft; reuses the paper's Lean-verified lemmas |
| Counterexample, σ fixed (Prop C) | high | full elementary proof |
| Counterexample, σ learned (Prop D) | high | full elementary proof; rewritten once, rechecked line by line |
| No adaptation at the floor order (Prop B) | medium-high | full proof; rests on a new reverse small-ball lemma |
| Oracle inequality and adaptation (Thm A, Cor A2, A3) | medium | full proof, long, with many explicit constants; most in need of audit |

## (3) Stored λ values (one paragraph)

The n^2.5 lead is dropped. For VS (V* ≈ 7283, k = 2) the stored posterior λ is 2.2 to 3.0 times n^{5/2}/V* at both n = 500 and n = 2000, which is the oracle penalty λ* ≍ n^{(2k+1)/2}/V* of Cor A3. So the stored values agree with the theory in order, and a floor κn^{2.5} binds on VS unless κ ≲ 3/V*. This is two points on one design: consistent with the theory, not a test of it. "Posterior mean of λ ≈ n/‖Dθ‖₁" is the Gibbs identity E[λ(b₀ + ‖Dθ‖₁) | y] = a₀ + m and by itself shows no adaptation.

## (4) Proof route

1. Write the random-λ posterior as a mixture: Π(B | y) = ∫G_n(dλ)N_λ(B) / ∫G_n(dλ)N_λ(ℝⁿ), with N_λ the numerator of Theorem 1's proof.
2. Denominator: Jensen and Chebyshev on the mixed prior restricted to a window below the target penalty λ*; the cost is the smoothing-spline bias at λ* plus the window mass.
3. Localization: the paper's proof is uniform in λ above the floor.
4. Over-smoothing and near-target penalties: the paper's shell bound, with the score term split by a spline projection.
5. Under-smoothing penalties between the floor and the target: either the prior tail in the effective dimension (L4a), or a reverse small-ball bound plus the calibration condition (L4b).
6. Counterexamples: compare the evidence near θ* with the evidence of fits that follow the data at λ ≈ n/‖Dy‖₁.
