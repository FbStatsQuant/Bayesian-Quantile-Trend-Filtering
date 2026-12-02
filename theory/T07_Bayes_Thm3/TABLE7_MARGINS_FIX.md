# Table 7 margins and Appendix B wording: Theory's fix (2026-12-03)

**Prompted by:** HQ Adviser A (Astra) audit, `hq/audit_2026-12-02/astra.md`, finding 7 and the "practical scale" item.
**Verified by:** the Theory head, by hand. No compute was run.
**Owner of the paper edit:** Writing, on HQ's instruction. The replacement text below was sent to Writing directly.

## 1. What is wrong

Table 7 (`tab:ass:margins`) reports the grid extrema (2,000 values of u) of the chord ratio |F_u(q_τ(u) + δ) − F_u(q_τ(u))|/|δ|, rounded to the nearest printed digit. The prose calls them "admissible values". A grid with nearest rounding cannot certify extrema over u ∈ (0, 1], and four cells are verifiably below the true supremum.

**Beta noise.** F_u(x) = 1 − (1 − x)^b on [0, 1], with b = 11 − 10u ∈ [1, 11) and q = 1 − (1 − τ)^{1/b}.
- The density b(1 − x)^{b−1} is nonincreasing because b ≥ 1. So at fixed u, the chord on δ ∈ [−q, 0) is the average density over [q − |δ|, q], which increases with |δ|.
- For δ < −q the chord is τ/|δ| < τ/q.
- For δ > 0 the chord is at most f(q) ≤ τ/q.
- Hence sup over δ of the chord is τ/q(b), provided q ≤ L. That proviso holds for τ ≤ .5, since q ≤ .062 < L = .1.
- τ/q(b) increases in b, so the supremum over u ∈ (0, 1] is the limit as b → 11, which is not attained:

| τ | q at b = 11 | sup chord = τ/q | printed f̄ | corrected f̄ (rounded up) |
|---|---|---|---|---|
| .05 | .0046522 | 10.7477 | 10.74 | **10.75** |
| .25 | .0258139 | 9.6847 | 9.68 | **9.69** |
| .50 | .0610691 | 8.1875 | 8.18 | **8.19** |

**Mixed-normal noise.**
- At u = 1 the law is the single component N(−0.2, variance 0.5). Its density at its median is 1/√(2π·0.5) = 1/√π = 0.564190, which exceeds the printed 0.564. The point u = 1 is in the design, since u_n = n/n.
- So at τ = .50 the mixed-normal f̄ must be at least 0.5642; print **0.565**.
- The global density bound of the family is max over u of the mixture density, which is at most 1/√π (each component's maximum). Print **0.5642 (= 1/√π)**, not 0.564.

**Not verified** (no compute): every other cell, including the Beta cells for τ ≥ .75 (where q > L) and every f̲ entry. A nearest-rounded f̲ can exceed the true infimum.

## 2. The fix: certify admissibility analytically, and report the grid values as estimates

The theorem only needs some constants L, f̲ > 0, f̄ < ∞. These are proved without any grid:
- **f̄ (upper margin).** The chord is an average of the density, so it is at most the density's supremum.
  - Gaussian: 1/(0.25·√(2π)) = 1.5958, at s = 1/4.
  - Beta: 11.
  - Mixed-normal: 1/√π = 0.5642.
- **f̲ > 0 (lower margin).** For each family and level, the chord ratio extends continuously to the compact set u ∈ [0, 1], 0 < |δ| ≤ L, with its δ → 0 limit equal to the density at the quantile. It is positive everywhere: densities are positive at the quantile, and outside the support the Beta chord is τ/|δ| ≥ τ/L. So its infimum is positive.

The table's numbers then describe the magnitude of the constants; they are not what certifies them. A generator with outward rounding (f̲ rounded down and f̄ rounded up, with interval enclosures or the monotonicity above) would turn every cell into a certified bound. It needs compute, so it goes through Engineering, with HQ's OK.

## 3. Other Appendix B and §3.4 wording (same audit)

1. **Assumption B (appendix_assumptions.tex:10).** B bounds chords **from the quantile**. It is not a pointwise density bound near the quantile: an integrable density spike at a point within L of, but not at, the quantile is allowed.
2. **Levels (line 15).** Uniform margins do not exclude a level that depends on n. They exclude levels that approach 0 or 1. A sequence confined to an interior interval is allowed.
3. **Atoms (line 15).** A/B exclude an atom or a flat stretch **at** the quantile, which rules out purely discrete or rounded data. They do not exclude atoms away from the quantile.
4. **V\* limit (lines 58, 80).** The limit ∫|(f + q_τ)'''| uses f + q_τ. "16π²" is the S limit for Gaussian noise only, where q_τ is quadratic. Boundedness of V\* in n follows from smoothness of f + q_τ; the n = 500 and 16,000 values illustrate it.
5. **"Exponentially small mass" (line 25).** This holds on the proof's good-data event, whose complement has its own probability bound.
6. **Practical scale (theory.tex:122).** "S(θ)/n is close to σ̄_n when the average is finite and positive" is false in general. Astra's array has a uniform law with ±n outliers of probability 1/(2n) each: the mean check loss tends to 3/4, while S(0)/n tends to 1/4 with probability about e^{−1}. It needs a law of large numbers for the check losses, for example uniform integrability of ρ_τ(y_i − θ\*_i), together with θ close to θ\* (ρ_τ is 1-Lipschitz, so |S(θ) − S(θ\*)|/n ≤ ‖θ − θ\*‖₁/n).
