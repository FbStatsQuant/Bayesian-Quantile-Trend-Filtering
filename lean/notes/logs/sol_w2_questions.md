# Sol-W2 questions

## Quadratic shift, `quad_shift` (appendix Lemma `pf:lem:qshift`)

The density-shift comparison and Jensen step are elementary. The proposed
one-coordinate conditioning does give the neighbor-shift lower bound. It
does not by itself give the two comparisons used after integrating out the
remaining coordinates. For fixed values of those coordinates, a section
can be centered at a nonzero value of the free coordinate. Evenness after
integration only compares opposite shifts.

A single specialized classical input suffices. For any finite-dimensional
linear map A, product Laplace law Q with rate λ > 0, and target Euclidean
norm, put H(b,s) = Q{x | ‖Ax + b‖₂ ≤ s}, for s > 0. For shifts b₀,b₁, radii s₀,s₁ > 0
and 0 < t < 1, require

    H((1−t)b₀+t b₁, (1−t)s₀+t s₁) ≥ H(b₀,s₀)^(1−t) H(b₁,s₁)^t.

The codomain and domain dimensions are arbitrary, including rank-deficient
A. This is Prékopa–Leindler specialized to an exponential of the negative
ℓ¹ norm times the indicator of a linear ball constraint, with no general
log-concave-measure API required. Symmetry gives H(b,s) ≤ H(0,s) by taking
opposite shifts and t = 1/2. This bounds the conditioned marginal by its
central value and gives the lower bound on the central slice at ϱ/4 from
the full small-ball probability. Restricting to b = 0 and taking logs
gives the concavity in radius needed for the dimension-free slope bound.
Neither the one-coordinate neighbor translation nor ordinary Jensen
supplies this radius comparison.

The pinned Mathlib has product and section integration
(`Measurable.lintegral_prod_right`, `lintegral_prod`, `Measure.pi`),
convexity of norms, and Jensen (`ConvexOn.map_integral_le`,
`ConcaveOn.le_map_integral`). It has no Prékopa–Leindler, Brunn–Minkowski,
or log-concave marginal theorem. The existing integration and convexity
lemmas support the setup and the Jensen step. The missing step compares
integrals of three different slice functions.

Estimate: 4–7 focused days to prove the specialized input in Lean using a
one-dimensional Prékopa–Leindler proof and product induction, then 1–2
days for the remaining shift proof. If an explicit assumption is approved,
the proposed minimal interface is the specialized H inequality above
(or its two consequences, central-slice maximality and centered radius
log-concavity). The frozen theorem and its dependencies are untouched.
The appendix's numerical constant follows from the stated integral once
K ≥ 0. I found no paper correction to propose for this lemma.
