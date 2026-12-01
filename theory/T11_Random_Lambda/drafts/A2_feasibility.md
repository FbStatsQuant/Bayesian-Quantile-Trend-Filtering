# PRE-REVIEW · Adviser 2 · T-11 feasibility

**PARTIAL.** A conjugate Gamma hyperprior on the rate of the Gamma penalty gives genuine smoothness adaptation when the ALD is correctly specified, including with the original inverse-Gamma prior on the unknown common scale. One fit achieves the Theorem 1 exponent for every true derivative-BV order up to the chosen working order. It reaches the Padilla estimator exponent on the smaller Sobolev class with square-integrable working-order derivative. Under margins A/B alone this unrestricted hierarchy can be inconsistent.

**Confidence.** Full proofs appear in Claims 5–7b of the independent draft, pending project review. The correctly specified theorem uses neither the true smoothness, its radius, nor an upper bound on the unknown noise scale. Under misspecification a separate result covers sufficiently conservative fixed working scales for errors with a uniform exponential moment. The original fixed-rate Gamma gives the slower squared order $(b_0/n)^{1/(r+1)}$ under exact ALD.

**Proof route**

1. Put a Gamma prior on the raw Gamma rate. Every candidate smoothing window has enough prior mass, and one additional scalar Gamma draw preserves the sampler.
2. Approximate the true curve at the resolution allowed by its smoothness. The integrated Laplace small-ball and quadratic-shift bounds give a denominator of at least $\exp(-Cne^2)$ up to polynomial volume.
3. Under exact ALD, expected likelihood-ratio integrals on a data event equal prior-predictive integrals on that event. Polynomial coordinates are integrated with their correct flat measure.
4. Independent contrasts on disjoint blocks reject penalties so small that they would leave the trend too rough.
5. At the remaining penalties, within-block departures from polynomial trends and projected ALD noise have exponential bounds in the paper's loss.
6. Absolute raw differences on disjoint stencils identify the common scale to accuracy $O(e)$, including away from the median. The joint estimated trend then contracts at squared radius $O(e^2)$.
7. A single fixed knot gives a matching lower bound for the adaptive priors. Small penalties produce too much spread; large penalties assign exponentially little mass to a contrast across the knot. Thus these priors cannot deliver the literal Padilla exponent on the full BV class, even at correct ALD. Under A/B alone, bounded-noise examples also disprove consistency.
