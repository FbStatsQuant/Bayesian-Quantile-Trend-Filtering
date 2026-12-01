# PRE-REVIEW · Adviser 2 · T-11 feasibility

**PARTIAL.** Under the paper's assumptions A and B, the interior sampler's fixed-shape, fixed-rate Gamma prior can fail even to recover a constant median at fixed likelihood scale. Consequently it cannot deliver uniform adaptation or the published estimator's rate. A changed prior placing the raw penalty above a constant times (n^{k+1/2}), with enough mass near that scale, can recover the paper's Theorem 1. This still uses a working order (k). Every fixed (c>0), including one, already works in the deterministic theorem without knowing the variation radius.

**Confidence.** High for the negative result. The following evidence comparison proves it. High for the changed-prior upper bound, whose mixed denominator and common localization event are being written out. An adaptive rate under additional restrictions on the working likelihood is under investigation.

**Proof route**

1. Take independent uniform errors on ([-T,T]) about zero at the median, with fixed working scale one. The two margin constants can both equal (1/(2T)).
2. With probability tending to one the average check loss at zero exceeds (T/5). In a fixed small ball in the paper's loss it remains at least (T/5-O(1)).
3. The conditional prior has unit mass in the differences and polynomial volume in the flat coordinates on this ball. Its integrated likelihood is at most a polynomial times (exp[-n(T/5-O(1))]).
4. In the cube of side two about the data, the likelihood costs at most (exp(-n/2)). With raw penalty in ([1/T,2/T]), the difference-prior density costs only (exp[-n(log T+O_k(1))]). This interval has fixed positive Gamma mass.
5. Choose (T) large. The ratio vanishes exponentially. The same comparison allows a bounded nonpolynomial truth with positive bounded variation.
6. For the positive result, integrate the prior-mass lower bound on a window of theorem-sized penalties. Bound the coarse and fine score and the localization numerator using the lower endpoint for every larger penalty. Divide the two joint integrals once.
