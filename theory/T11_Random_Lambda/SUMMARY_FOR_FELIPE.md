# T-11 in plain language: a prior on λ for Bayesian quantile trend filtering

**Status.** The review cycle closed on 2026-12-04, when round R7 was clean: the blind reviewers' claims left 0 substantiated issues after the judge's rulings. The reviewed text is `WRITEUP.tex` at commit **cf5d81e** (154 pages, full proofs). Round by round, the substantiated issues numbered 8, 17, 3, 1, 3, 5 and 0. All of them were fixed.

**What the verdict covers.** Every claim filed in R1–R7 was ruled on and checked against the text, and the reviewers re-derived the proofs across the rounds. Not re-derived anywhere in this cycle:
- the constants quoted from the paper's own appendix (facts F3, F4, F6);
- the Lean files;
- the mixed-normal and Beta columns of the calibration table.

Line references below are to the reviewed text.

## The question
Can the penalty λ of quantile trend filtering get a prior, in place of the paper's deterministic λ = c·n^{k+1/2}, while keeping the guarantee of the paper's Theorem 1 under its weak noise assumptions (A and B: a local density bound at the quantile, nothing else)? And does a random λ adapt where the deterministic one needs oracle information (Meng's question)?

## The main result (Theorem A, Corollary A1, Proposition P12)
Fix the working scale σ₀. Assume only A and B on the noise, and the paper's class condition V* ≤ V̄ at the working order k. Put three conditions on the prior for λ:
1. it is a proper law that does not look at the data;
2. it lives above a **floor** κ·n^{k+1/2}, for any κ > 0 you like;
3. it puts some mass near the floor, i.e. not all of it far above.

**Then the posterior of the trend contracts at the rate of the paper's Theorem 1, n^{−5/6} at k = 2.** Two concrete priors meet the conditions:
- **P1:** the sampler's current Gamma(a₀, b₀), cut off below the floor;
- **P2:** the same with rate b₀·n^{−(k+1)}.

At a polynomial truth, any prior above the floor works, even without condition 3.

**With σ learned, as the algorithm does,** the same rate holds under one extra, mild noise condition (M): a little more than a first moment, e.g. E|y − θ*|^{1+1/(2r)} bounded. All three paper designs satisfy it. Without any moment condition, learning σ can fail (Proposition B1).

**The honest caveat: this is an asymptotic statement.** With the constants of the proof, which are sufficient and were never optimised, it starts only at about n ≈ 2.5×10⁹ for κ = 10⁻⁴. The same step gives the paper's own Theorem 1 an onset of about n ≈ 2.4×10⁴ at c = 1. So the theorem says nothing quantitative at n = 500, and −5/6 is the slope of an upper bound.

## Faster rates (Corollary A2): conditional
P2 also gets faster upper bounds on smoother truths within order k: the Sobolev rate n^{−6/7}, a rate that improves with smaller V*, and near-parametric rates at polynomials. These hold only under a calibration of the fixed scale, σ₀·f̲ > τ(1 − τ). On the paper's designs that means **σ₀ above about 0.32 (Gaussian) or 0.46 (mixed-normal)**, whereas the sampled σ settles near 0.13. So **only the n^{−5/6} result describes the algorithm as it is run.** P1, which is concentrated at the floor, gets nothing faster than the deterministic rule at any truth of the class (Proposition B).

## Is the floor needed?
Some control of small λ is necessary under A and B. For every constant c there is a bounded noise law on which every prior with non-negligible mass near c is inconsistent, and consistency uniform over the class forces zero mass below a_r·log n (Propositions C and D). The floor n^{k+1/2} is sufficient. **The minimal floor, somewhere between log n and n^{k+1/2}, is open.**

## If the likelihood is exactly right (Theorem V1)
If the data are exactly ALD at the fitted τ, no floor and no moment condition are needed. The beta-prime (two-level Gamma) prior, at both of its tested settings, then **adapts to every smoothness order up to the working order**, with σ learned: one fit gets each order's rate without knowing it. A deterministic λ is not proved to do this. The current fixed Gamma(a₀, b₀) without a floor does not: its rate is the slower (b₀/n)^{1/(k+2)}, exactly (Proposition fg). A Gamma prior whose shape grows faster than n^{1/(2k+2)} does not adapt either: it stays at the Theorem 1 rate even at polynomials (new Lemma grow(c)).

## Meng's story: partly true
- **True,** under an exactly specified likelihood, for a working order chosen too large: a suitable random λ adapts, and a deterministic one is not proved to.
- **Not true as to k,** under general noise with a floor: the guarantee still assumes V* ≤ V̄ at the working order, as Theorem 1 does. The prior uses k (through the floor's exponent, and P2's rate) but uses no V*, margin or noise constant.
- **Saturation** beyond order k is not proved. Only the upper bound is.
- **The paper's actual configuration** (σ learned, plain Gamma, no floor, Gaussian, mixed-normal or Beta noise): nothing is proved; it remains open.

## What the simulations say so far (small pilots; directional only)
- The default deterministic constant c = 1 over-smooths by about three orders of magnitude in λ at the paper's sample sizes. Tuned with the true roughness V (oracle information), it reaches the learned priors' error. P2 and beta-prime, which do not use V, match it, and P2 is slightly better on S.
- Under exact ALD noise the learned σ recovers the true scale in every cell.
- For the sampler at large n, the number of exact line draws must grow with the effective dimension K(λ) = n·λ^{−1/(k+1)}. Doing so restored θ mixing at n = 4000 (about 9× more effective samples per core-hour). Two confirmation fits are running.

## Open, and next
- **Open:** the minimal floor (O5); truths rougher than the working order under A and B (O4); the paper's unfloored configuration (O2).
- **Candidate results checked by the judge but parked** (owner rule T21): the unfloored growing-shape Gamma with σ sampled may get the Theorem 1 rate on the paper's designs (R3, A2). This is your call.
- **The natural-prior search (T21)** starts after your sign-off of this first attempt.
