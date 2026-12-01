# T-11 feasibility verdict, Adviser 1 (Fable): PRE-REVIEW

*2026-12-01. Written before the full draft `A1_fable.tex`. Nothing here is audited. "Sketched" means I have the argument line by line but it is not yet typeset; "T06" means proved in the earlier Theory notes for k = 2 and audited there, not re-derived by me yet.*

## (1) Verdict: PARTIAL

**Can a prior on λ give the Padilla-Thm-3-type guarantee without the oracle information?**

- **YES, if the prior keeps λ at or above the order n^{(2k+1)/2}.** Example: λ = c·n^{(2k+1)/2} with c drawn from any fixed law on [c₀, ∞), heavy tails allowed. The hierarchical posterior then has the rate of Theorem 1, n^{−(2k+1)/(2k+2)}, with no knowledge of V*. σ fixed as in Theorem 1.
- **NO for the method's own prior, λ ~ Gamma(a₀, b₀) with fixed hyperparameters, as a theorem over the class of Theorem 1.** There are laws satisfying A, B and V* = 0 for which the random-λ posterior puts mass ≤ e^{−cn} near θ*: it interpolates the data. Theorem 1 itself holds for those laws.
  - (i) σ fixed: this happens whenever the working scale is too small for the noise spread (e.g. uniform noise on [−40, 40], τ = ½, σ = 1, k = 2).
  - (ii) σ learned: the scale mismatch disappears, but a counterexample remains at τ = 0.05 (T06, `astra_noFloor.md`). It cannot occur at the median, and the paper's designs pass the necessary condition with margin.
- **NO for Padilla's exponent n^{−(2k+2)/(2k+3)} over the whole class.** At penalty λ the posterior spread is at least of order λ^{−1/(k+1)} whatever the truth, and the worst-case bias then caps the rate at n^{−(2k+1)/(2k+2)}. A prior on λ does not change that exponent in the worst case.
- **Adaptivity is only partly available.** Above a floor, and when the working scale is calibrated (σ·f̲ at least a constant depending on k), the posterior of λ moves to the truth's own best penalty: smoother truths get faster rates, up to n^{−(2k+2)/(2k+3)} on a Sobolev-type subclass. The deterministic λ cannot do this. So random λ replaces knowledge of the smoothness by knowledge of the noise scale; it is not free of side information.

**Meng's story is therefore partly true.** First half true: λ = c·n^{(2k+1)/2} is tied to the class with bounded V* at the working k, gains nothing on smoother truths, and has no guarantee on rougher ones. Second half false as a blanket statement, true under a floor and a calibration condition.

## (2) Confidence

| Claim | Confidence | Rests on |
|---|---|---|
| Rate of Theorem 1 with a prior on [c₀n^{(2k+1)/2}, ∞) | high | sketched: every numerator bound in the Lean-verified proof is monotone in λ |
| Counterexample, σ fixed | high | short elementary proof (evidence comparison), sketched in full |
| Counterexample, σ learned | high | T06, audited there; I re-derived the two bounds |
| Spread ≥ c·λ^{−1/(k+1)} for every truth | medium-high | sketched (new reverse small-ball bound + Anderson); T06 has it for k = 2 |
| Adaptation above the floor under calibration | medium | sketched; the proof is long and not written |
| Constant b₀ gives posterior λ far below n^{(2k+1)/2} | medium-high | sketched (prior tail e^{−b₀λ} against evidence gain e^{Cn^{1/(2k+2)}}); the repo records a measured slope 0.745 for k = 2 (ALIGNMENT_MEMO line 311), which matches n^{3/4} |

On the two empirical leads: "draws of order n^{2.5}" matches the earlier records only at n = 500 or with b₀ scaled like n^{−5/2}, not as a growth law under constant b₀. "Posterior mean of λ ≈ n/‖Dθ‖₁" is the exact Gibbs identity E[λ(b₀ + ‖Dθ‖₁) | y] = a₀ + m; it holds for every data set and by itself shows no adaptation.

## (3) Proof route

1. Write the random-λ posterior as a mixture: Π(B | y) = ∫π(dλ)N_λ(B) / ∫π(dλ)N_λ(ℝⁿ), with N_λ the numerator of Theorem 1's proof.
2. Numerator: the shell bound and the localization bound of Theorem 1 only improve as λ grows (the Laplace factor ∏(1 − 4t_j²/λ²)⁻¹ and the Gamma tail), so they hold uniformly on [c₀n^{(2k+1)/2}, ∞). Integrate over π by Tonelli.
3. Denominator: Jensen and Chebyshev on the mixed prior restricted to a band [c₀, c₁]·n^{(2k+1)/2}. The prior needs mass ≥ e^{−Cn^{1/(2k+2)}} there, which any fixed law of c gives.
4. Adaptation: an upper bound N_λ(ℝⁿ) ≤ vol·e^{−c·nλ^{−1/(k+1)}} for under-smoothing λ. Inside the ball use Cauchy–Schwarz, the exact Laplace moment generating function and a reverse small-ball bound; outside it, the shells. The sign of c needs the calibration condition; that is where the proof stops for the uncalibrated case.
5. Counterexamples: compare the evidence near θ* (≤ e^{−n·q}) with the evidence of fits that follow the data at λ ≈ n/‖Dy‖₁.
