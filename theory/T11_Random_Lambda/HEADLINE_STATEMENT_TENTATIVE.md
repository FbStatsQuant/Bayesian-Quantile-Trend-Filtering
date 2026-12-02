# T-11 headline theorem: tentative statement · PRE-REVIEW

**Status: matches the REVIEWED text (review cycle closed, R7 clean, 2026-12-04, WRITEUP cf5d81e).** First written from 671e0c6, then brought up to date with the R2–R6 corrections listed in §6 and in the update note below. Labels are the WRITEUP's `\label` names. Every result here may change after review. Proofs are in the WRITEUP (§9); this note adds nothing.

**Update after R2 (2026-12-03).** R2 upheld 17 claims, none fatal, and no displayed inequality failed. Two of its fixes change this note: the onset (§6, first bullet) and the calibration threshold (§6, second bullet). The WRITEUP itself is being revised (R4 adviser phase), and round R3 follows.

## 1. Model and notation (sec:setting)

- **Data.** Fix τ ∈ (0,1), a working order k ≥ 1, r = k+1, and n > r. The y_i are independent, with distribution functions F_i and τ-quantiles θ*_i on an equally spaced grid.
- **Differences.** D = D^(r) is the r-th forward difference matrix, m = n − r. V* = n^{r−1}‖Dθ*‖₁ = TV^(r)(θ*).
- **Loss.** H(z) = min{|z|, z²} and Δ_n²(v) = n⁻¹ Σ_i H(v_i).
- **Working likelihood (ALD).** p_{θ_i,σ}(y_i) = τ(1−τ)σ⁻¹ exp{−ρ_τ(y_i − θ_i)/σ}, with ρ_τ(u) = u(τ − 1{u<0}).
- **Prior.** Given λ ~ G_n, the m coordinates of Dθ are iid Laplace with density (λ/2)e^{−λ|u|}. The polynomial (null-space) coordinates are flat. The posterior of θ is a mixture over λ (eq:mix).
- **Scale.** Either *fixed*, σ = σ₀ > 0 (the headline), or *learned*, σ ~ IG(a_σ, b_σ) independent of λ (cor:A1L).
- **Fixed-scale reduction (sec:sigma).** Dividing by σ₀ reduces any fixed σ₀ to σ₀ = 1. The margins become (L/σ₀, σ₀f̲, σ₀f̄), V* becomes V*/σ₀, and λ becomes σ₀λ. Statements below are in these unit-scale coordinates unless they say otherwise.
- **Floor.** ℓ_n = κ n^{r−1/2} for a user constant κ > 0. At k = 2 this is κn^{5/2}.

## 2. Assumptions on the noise (sec:setting)

- **A and B.** There are fixed L, f̲ > 0 and f̄ < ∞ such that for all n, i and |z| ≤ L:
  f̲|z| ≤ |F_i(θ*_i + z) − F_i(θ*_i)| ≤ f̄|z|.
  (These imply P(y_i = θ*_i) = 0, and they allow atoms elsewhere.) Nothing else is assumed: no moments, no tails, no ALD.
- **Class.** V* ≤ V̄ at the working order k, as in the paper's Theorem 1.

## 3. Conditions on the prior for λ (sec:Lambda; thm:A, cor:A1)

- **L1.** For every n > r, G_n is a data-free probability law on (0, ∞).
- **L3 (floor).** For some fixed κ > 0, G_n([ℓ_n, ∞)) = 1, with ℓ_n = κn^{r−1/2}. A floor alone supplies no window mass.
- **Floor-order window (cor:A1(a)).** G_n([ℓ_n, κ′n^{r−1/2}]) ≥ e^{−B₁n^{1/(2r)}} for some fixed κ′ ≥ κ and B₁ ≥ 0.

  thm:A states this at a general comparison penalty λ*, as the oracle window G_n([λ*/q, λ*]) ≥ e^{−Bne_o²}. Here e_o² = (λ*)^{−1/r} + min_g{n⁻¹‖θ* − g‖² + n⁻¹(λ*)²‖Dg‖²}. Below the target it adds L4: when K(ℓ_n) > Ax, either (L4a), a prior tail, or (L4b), σ₀f̲ > τ(1−τ). At the floor order L4 is not needed.

## 4. Statements

**thm:A (Version 2: general noise, fixed scale, floor).** Assume A/B and V* ≤ V̄, and Version 2's Λ (L1, the oracle window, L3, and L4 when triggered). Assume also 1 ≤ ne_o² and (1+B)ne_o² ≤ Υn^{1/(2r)} for a fixed Υ. Then for n ≥ n₀,
  E Π(Δ_n²(θ−θ*) > M₀(1+B)e_o² | y) ≤ C₀/(ne_o²).
M₀ and C₀ depend only on (k, L, f̲, f̄, q, A, C_G). Label: PROVED under (L4a) or when (L4) is vacuous; CONDITIONAL under (L4b).

**cor:A1(a) (the headline rate).** Assume A/B, V* ≤ V̄, L1, L3 and the floor-order window. Then
  E Π(Δ_n²(θ−θ*) > M n^{−1+1/(2r)} | y) ≤ C n^{−1/(2r)}.
This is the rate of the paper's Theorem 1: n^{−5/6} at k = 2. It is an upper bound that holds for n ≥ n₀(κ); see §6 for the onset. L4 is not needed. For the point mass λ = cn^{r−1/2}, it is the paper's Theorem 1. Label: **PROVED**.
- cor:A1(b): if Dθ* = 0, the bound holds for *every* G_n satisfying L1 and L3, with no window needed.

**prop:P12 (P1 and P2 meet the conditions).** Let P1 be λ ~ Gamma(a₀, b₀) given λ ≥ ℓ_n, and P2 be λ ~ Gamma(a₀, b₀n^{−r}) given λ ≥ ℓ_n.
- (a) Both satisfy L1 and L3.
- (b) Both have the floor-order window with B₁ = 1 for large n. For P1 the window mass is at least ½. For P2 it is at least c₁n^{−a₀/2}.
- (c) Assume A/B and V* ≤ V̄, at any fixed σ₀, in the original coordinates. For P1 or P2, E Π(Δ_n² > Mn^{−1+1/(2r)} | y) ≤ Cn^{−1/(2r)}, with no L4 and no moment condition.

Label: **PROVED**.

**cor:A1L (learned σ).** Assume A/B, V* ≤ V̄, σ ~ IG independent of λ, L1, L3, and the floor-order window, at every τ. Write Q* = Σ_i ρ_τ(y_i − θ*_i).
- (a) For every fixed H, E Π(Δ_n² > Mn^{−1+1/(2r)} | y) ≤ Cn^{−1/(2r)} + P(n⁻¹Q* > H).
- (b) Under **(M)**, the right side is ≤ C′n^{−1/(2r)}. (M) says there are fixed H, C_H with P(n⁻¹Q* > H) ≤ C_H n^{−1/(2r)} for all n. It holds when sup_{i,n} E|y_i − θ*_i|^{1+1/(2r)} < ∞ (prop:moment).
- (c) Under uniformly integrable check losses, the probability tends to 0, without a rate.

Neither L4 nor (L4a′) is needed. It covers P1, P2 and P3. Label: **PROVED**. Under A/B alone, with σ learned, contraction can fail (prop:B1). So with σ learned the proved result uses a moment condition; (M) is sufficient, and whether it is necessary law by law is open (O2(iii)).

## 5. Proof idea for thm:A (sec:pf-floor)

1. **Evidence.** The smoothing-spline minimiser at λ* is a centre whose small ball has prior mass e^{−Cne_o²} for every λ in the window, so the denominator is at least e^{−C(1+B)ne_o²} (lem:den).
2. **Localization.** The floor λ ≥ κn^{r−1/2} lets the paper's argument run on one event for *all* admissible λ. This confines the posterior to a set on which ‖θ − θ*‖_∞ → 0, where A/B apply (lem:local).
3. **Numerator.** On that set the paper's shell bound handles λ with K(λ) ≤ Ax, with the score split by a spline projection (lem:shell). Smaller penalties are paid for by (L4a) or bounded by (L4b) (lem:under, lem:lr). At the floor order there are none, which is why cor:A1 needs no L4.

## 6. What the theorem does not give

- **No statement at the paper's sample sizes (R2, F1, upheld; checked by the judge and the head).** The rate is asymptotic: n₀ grows as κ decreases. With the constants of the proof, at the plan's κ = 10⁻⁴ (σ₀ = 0.15):
  - the localization step (lem:local) needs n ≳ 2.5×10⁹;
  - lem:den needs n ≥ 2.7×10⁵;
  - the learned-σ corollary (cor:A1L) needs n ≳ 10¹⁶.

  The same localization step gives the paper's own Theorem 1 an onset of n ≳ 2.4×10⁴ at c = 1, σ₀ = 0.15. The constants are sufficient, not necessary: they are proof artefacts and were not optimised. So, as proved, the headline says nothing quantitative at n = 250–4000, and −5/6 is the asymptotic slope of an upper bound.
- **The faster rows of P2 are CONDITIONAL** (cor:A2: CONDITIONAL on (L4b) where (L4) is triggered, PROVED where it is vacuous). In original units, (L4b) is σ₀f̲ > τ(1−τ), a *lower* threshold on σ₀. On the paper's designs it needs a fixed σ₀ above about 0.32 (Gaussian design) or 0.46 (mixed-normal design) at the median (R2 Fix 8; previously written "about 0.3–0.5"). The sampled σ settles near 0.13 (Gaussian noise, median). This is hand arithmetic on uncertified grid estimates of f̲ (HQ ruling 3, par:hq3). **Only the −5/6 headline (thm:A / cor:A1, with cor:A1L) describes the algorithm as run.** Separately, on VS at κ = 10⁻⁴, κV* ≈ 0.73 fails row (b) whatever σ₀ is. P1 has no faster rate than the deterministic rule at a fixed scale, at any truth with V* ≤ V̄ (prop:B, prop:P12(d)).
- **There is no statement about the posterior of λ.** The results bound the trend loss Δ_n². The targets λ* index the bounds, and nothing is asserted about where λ's posterior sits. prop:cap bounds E(λ | y) ≤ (a₀ + n − r)/b₀ under a fixed Gamma prior. That bound is asymptotic and gives no finite-n slope.
- **The minimal floor is OPEN** (O5). Nothing is proved for floors between a_r log n and n^{r−1/2} (sec:openlist (1), sec:constfloor).
- **Also not given:**
  - truths rougher than the working order (O4);
  - learned-σ faster rows for P2/P3 (O2(i));
  - the paper's actual configuration (σ learned, no floor) under A/B alone (O2). Nothing positive is proved there; prop:D gives counterexamples.
