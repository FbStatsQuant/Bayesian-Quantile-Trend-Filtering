# Paper facts for W20: the current individual sampler

**Author:** ED head, 2026-12-06 (§1 timings corrected the same day). Read-only. The only compute was reading NOTS logs.

**Sources:**
- `H` = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`, the selection sampler (sha256 0f6cc26d…, commit 6dffccb).
- `HR` = `engineering/E_T21_Harness/harness_run.R`.
- `HP` = `engineering/E_T21_Harness/harness_priors.R`.
- `SS` = `engineering/E_T21_Harness/SELECTION_SPEC.md`.
- `K` = the H01 kernel (repo copy `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp`).
- `M` = `paper/sections/methodology.tex` and `A` = `paper/sections/appendix_pmala.tex`, working tree of 12-06.

## 1. Cost per sweep

**Order within one sweep, after the warm-up** (H:744–808; LAMBDA_SPEC_FOR_PAPER.md §3.1):

| Step | Cost | Code |
|---|---|---|
| P-MALA | One square-root factorisation of the metric and the ADMM system, O(n(k+1)²). Then forward and reverse proximal maps, 150 ADMM iterations each, O(n(k+1)) per iteration. | H:310, 317; K:117–149, 222–290; HR:83 |
| Line draws | n_dir directions in sequence. Each direction sorts its n + m breakpoints and inverts: O(n log n). Then the O(n + m) state update. | K:400–440, 457–471; H:777–778 |
| z | O(n) | H:780 |
| λ truncated draw | O(1), after the O(n) ‖Dθ‖₁ | H:781, 786 |
| ASIS-type move | One sparse projection O(n). Then a slice sampler with at most 30 stepping-out evaluations plus shrinkage, each O(n). | H:338–356, 792–796 |
| σ | O(n) | H:800 |

**The dense eigendecomposition of DᵀD happens once per fit, not per sweep.**
- `line_basis` builds a dense D (from `diag(n)`), computes `eigen(crossprod(D))` and caches it per (n, k) for the R process (H:484–493).
- It is first called when the fit is set up (H:690) and again, from the cache, when n_dir is fixed at the end of burn-in (H:821).
- The harness runs one fit per R process (HR:50–53), so the decomposition costs O(n³) time and O(n²) memory once per fit.
- The directions matrix (n × n_dir) is stored densely.
- A:103 says "the directions are computed once", which is true, but it doesn't state this one-off O(n³) / O(n²) cost.

**Honest one-line statement:** each sweep costs O(I·n + n_dir·n log n + S·n) operations, where I = 2 × 150 ADMM iterations and S is the number of slice evaluations. On top of that, each fit pays a one-off dense eigendecomposition of DᵀD, O(n³) time and O(n²) memory.

**Measured** (corrected 12-06; the first version quoted the smoke estimates in SS:202–205, where n = 4000 was extrapolated and the n = 2000 figure was G's).

These are the selection runs' own logged runtimes per 30,000-sweep chain:
- one core of a NOTS node, all moves on, τ = 0.5, VS and S pooled;
- source: the `harness_run.R` log line "… | <s> s | …" in the selection logs on NOTS scratch;
- 60,000-sweep `_x2` extension tasks excluded.

| Arm | n = 500 | n = 2,000 | n = 4,000 |
|---|---|---|---|
| **P2** (the paper's prior) | median 254 s (215–287), **8.5 ms/sweep** | 1,007 s (735–1,353), **34 ms/sweep** | 2,586 s (2,126–2,977), **86 ms/sweep** |
| G (comparator) | 294 s, 9.8 ms/sweep | 1,508 s, 50 ms/sweep | 4,276 s, 143 ms/sweep |

Chain counts: 71, 77 and 64 for P2; 78, 110 and 64 for G.

- **Why G is slower:** a smaller λ gives more line directions, since n_dir ∝ λ^{−1/3}. In SS:202–205, "about 1,300 s at n = 2000" is G and "about 950 s" is P2; both agree with these numbers.
- **Not a scaling test:** these runs share nodes with other jobs, so the numbers measure cost, not how cost scales with n.
- **Frozen n_dir at n = 1,000:** 14–51 (engineering/E_T21_Proto/H01/RESULT.md, "v1 impact" lines).

## 2. W19b's two sentences

### (a) The n_dir heuristic, A:109

> "Heuristically, the posterior at a penalty $\lambda$ averages over windows of order $\lambda^{1/(k+1)}$ points (Section~\ref{sec:main-result}), so $n\,\tilde\lambda^{-1/(k+1)}$ is the order of the number of such windows."

- **The formula is supported.** H:495–500 has q = min(n − r − 1, max(k + 2, ⌈c · n · λ^{−1/r}⌉)), r = k + 1. The code comment names the count "K(λ) = n λ^(−1/r)" and attributes the rule to "Theory 12-02, after D3". The same K appears as P4's K (H:106). H:817–822 sets it once from λ̃, the median over the second half of the post-hold burn-in. H:823 notes that c = 1.1 "was calibrated at sigma ~ .13-.15".
- **The "windows of order λ^{1/(k+1)} points" rationale is not in the code.** It is consistent with K(λ), since n/K = λ^{1/r} points per window. But the code only says the rule came from Theory. Ask TD to confirm that §sec:main-result actually states that window scale before the paper cites it.

### (b) Holding λ through the 200 warm-up sweeps

- **The paper gives no rationale.** M:110 and A:95 only state the hold: "$\lambda$ is held at $\lambda^{(0)}$; the draws of $\lambda$ … start at sweep $H+1$". I found no rationale sentence in either file.
- **The code comment only describes the hold** (H:269–273): "λ stays at its initial value during the warm sweeps".
- **The supported reason is in engineering/E13_Joint_b0/CHANGES.md:17 (E-13a):**

  > "a conditional MAP is sparse in Dθ, so the conjugate draw λ ~ Gamma(m + 1, b0 + ‖Dθ_MAP‖₁) pushes λ up, the next MAP is sparser, and λ runs to the ceiling (m + 1)/b0. With accurate warm solves this happens in every chain …"

  The evidence is `e13b_warm_check.R`: λ reached 1e7 at b0 = 1e-5, with acceptance 0. Holding λ for 200 more exact sweeps (`lambda_hold_extra`) "did nothing", so the default is 0 (H:271–272).
- **Suggested sentence:** "During the warm-up the trend is a conditional mode, which is sparse in $D\theta$; drawing $\lambda$ given such a trend inflates it and makes the next mode sparser still, so $\lambda$ is held fixed until exact sampling starts."

## 3. Settings of the selection runs

| Setting | Value | Code |
|---|---|---|
| Chains | 4 per (arm, design, seed), with λ⁽⁰⁾ = μ_c ℓ_n, μ = 1.01, 10, 100, 1000, and seeds paired across arms | SS §2; HP:28–30; HR:76–80 |
| Seeds | 8 per design (101–108) | SS §3 |
| Sweeps | 30,000 in total | SS §2 |
| Warm-up | 200 sweeps (λ held; optimisation step for θ), included in the burn-in | HR:84 (`warm = 200L`); H:742 |
| Burn-in | 10,000 sweeps, warm-up included. δ adapts from sweep 201 to 10,000 and is then frozen. n_dir is 40 during burn-in and is fixed at sweep 10,000. | SS §2; HR:85; H:805, 817 |
| Retained | 20,000 sweeps per chain | SS §2 |
| Extension | 60,000 sweeps with 20,000 burn-in, so 40,000 retained, for gate failures | SS §6.1 |
| Thinning of estimates | None: the posterior mean, the 95% band and the per-chain quantile grid use all retained draws | HR:96–98 |

Stored draws are thinned only for storage:
- θ every 20th draw on validation seed 101, and every 5th as well at n ≤ 500 (HP:33–36; HR:99–101);
- a θ trace at 41 coordinates, every 10th draw (HR:120).

## 4. Existing exactness tests of the current individual sampler

All of these passed. The gates are written into the test code: correct runs must have max |z| < 4 and WRONG controls max |z| > 8, unless stated otherwise.

| Test | What it checks | Gates | Job and result |
|---|---|---|---|
| **rtg check** | `rtgamma_lower`, both branches (inverse CDF, and envelope ≥ 1 sd past the mode), against the exact truncated-Gamma CDF. 45 regimes: shape 1–20,000, ℓ from 3 sd below to 5 sd above the mode. | KS p > 1e-3 and min x ≥ ℓ in every row (checks/rtg_check.R:12–21) | Job 3077561, on the patched harness sampler (563a700 = current law and RNG path): **RTG CHECK PASSED**. All 45 rows ok (min KS p 0.005), and min x/ℓ ≥ 1 everywhere. |
| **Test 11, P1/P2 floor** | (a) The truncated block against the exact CDF, with WRONG untruncated and WRONG lower-tail. (b) P1 at n = 4, ℓ = 3, floor binding (untruncated P(λ < ℓ) = 0.55): block, ASIS (polynomial subspace) and both, against an IS reference. (c) The sampler itself, `hyper = "p2"`, with the square-root metric, line draws (q = 3), δ frozen and σ learned, n = 4, against IS. | (a) KS p > 1e-3, and WRONG p < 1e-6. (b, c) max z < 4 and min λ ≥ ℓ; WRONG z > 8 or below ℓ (H:1409–1411, 1448–1449, 1484). | Same job 3077561: **passed**. (b) correct max z ≤ 2.09; WRONG unfloored ASIS z 109, untruncated z 152. (c) correct E λ z 1.18, max 1.93; WRONG unfloored ASIS z 20.3. Also passed in job 3075263 on the merged sampler. |
| **Test 10, square-root metric and line draws** | (a) The square-root factor (LL′ = P). (b) Null-space accuracy up to λ = 1e8. (c) Square-root kernel = old kernel where both are accurate. (d) Uncapped metric chain, n = 5, λ = 2e4. (e) Line draws alone. (f) Sweep order. (g) The sampler with the square-root metric and line_q = 3 against IS (λ, σ). (h) A far breakpoint against quadrature. (i) Truncated line draws [lo, hi] against quadrature. (j) Production loop counters. | (a) < 1e-13; (b) < 1e-6; (c) < 1e-6; (d)–(i) max z < 4, WRONG > 8; (j) exact line-sweep count, metric coefficient > 1e8 (H:1228–1373) | Job 3051868, on the H01 kernel (engineering/E_T21_Proto/H01/RESULT.md): **passed**. (d) WRONG sd z 94.7. (e) WRONG z 43. (f) WRONG order E λ z 12.1. (g) E λ z 0.88, E σ z 0.99. (h) z 0.81. (i) z ≤ 2.78 with 0 draws out of range. (j) coefficient reached 3.1e10, against the old cap of 1e8. |
| **Repro** | The harness sampler is bit-identical to the earlier sampler (9f2476f) on every field for fixed, gamma_rate, p1, p2 and p4, at σ fixed and learned. | `identical()` | Job 3075263: **REPRO PASS**, 11 comparisons. This carries test 10 and tests 1–9 and 12 (E-21 suite, job 3038003) over to the harness sampler. |
| **FS-03 and FS-03s** | The production flags together: data start, warm-up 200, cycled B-spline ASIS, line rule, δ frozen, plus M1, under `hyper = "fixed"` (P5 shape). σ fixed (FS-03) and σ learned (FS-03s). Checked by one-step invariance from exact states, chain against an accept–reject reference, and PITs. | correct < 4; WRONG qjac and σ–λ coupling > 8 (E31_A/LOG.md:136–139, 248–251) | Jobs 3077648 and 3082480: **all 10 gates pass in each**. Correct runs ≤ 2.9; WRONG 21–198. |
| **Tests 14, 9, 15, 15B, 15C** | P3, P4 and P6 at production flags (15B B: n = 8, k = 2, B-spline ASIS q = 4, line rule, warm-up 200; 15C with σ learned) | as pre-registered | Jobs 3075263 and 3082481: **passed**. Test 15C part C exited 1, but every gated run was as pre-registered (E31_B/LOG.md:59–110). |

**Gap for Appendix C.8, stated honestly:**
- No single test combines P2's hard floor with the **spline-cycle** ASIS (q > k + 1, Dp ≠ 0) and the line rule at k = 2.
- What is tested is:
  - the floor, with the polynomial-subspace ASIS (test 11);
  - the spline-cycle ASIS with the line rule, without a hard floor (FS-03, 15B);
  - the truncated draw itself (rtg check).
- E30's J = 1 tests, run through the box kernels with infinite bounds, will cover the combination for P2. The paper should either cite those or state that the components are tested separately.

## 5. Confirmations for Appendix C.8 (HQ, 12-06)

### C.8(b): the "0.55" belongs to test 11(b) only, and it describes the fixture; it is not a gate

C.8(b) groups two parts of test 11. Only the first has the 0.55.

**Test 11(b): a hand-written chain, not the sampler.**
- It runs `pmala_step` + `rtgamma_lower` + `asis_step` (null space, q = k + 1) at fixed z and σ.
- Setting: P1, n = 4, k = 0, ℓ = 3 (H:1413–1414, 1433–1441).
- The 0.547 comes from the **reference** computation: the probability that the untruncated conditional falls below ℓ, under the IS weights (H:1426–1427):
  > `w0 <- …; p_bind <- sum(w0 * pgamma(ell, sh, b0_ + SDg))`
  > `cat(sprintf("   (b) reference: E lambda %.4f (IS se %.4f) | the floor binds: untruncated P(lambda < ell) = %.3f\n", …))`
- It is printed and **not tested**. The gates are only (H:1448–1449):
  > `if (!startsWith(variant, "WRONG")) stopifnot(min(L1) >= ell, max(zm, zsd, zl) < 4)`
  > `else stopifnot(max(zm, zsd, zl) > 8 || min(L1) < ell)`
- Logged in job 3077561: "(b) reference: E lambda 5.1635 (IS se 0.0057) | the floor binds: untruncated P(lambda < ell) = 0.547".

**Test 11(c): the sampler-run test (`gibbs_pmala_aug(hyper = "p2")`, square-root metric, line_q = 3, δ frozen, σ learned).**
- It uses a **different** floor: ℓ is set at the untruncated posterior median of λ, so the untruncated probability below ℓ is **0.500** (H:1454, 1462–1463).
- Logged: "(c) floor at the untruncated posterior median of lambda: ell = 6.5603 (kappa 3.2802) | untruncated P(lambda < ell) = 0.500".
- Its gates (H:1484) are min λ ≥ ℓ and max z < 4 for the correct run, and z > 8 or a draw below ℓ for WRONG. Results: correct max z 1.93; WRONG unfloored ASIS z 20.25.

**Suggested C.8(b) wording:** "with a lower bound that the untruncated conditional violates with probability 0.55 (truncated draw and interweaving step) or 0.50 (the sampler)".

### C.8(c): the square-root factor is checked both ways

Test 10 (H:1225–1241; passed in job 3051868):
- **(a) Both an identity and an independent reference.** n = 200, P = diag(a) + 50 DᵀD, moderate conditioning:
  > `e1 <- max(abs(L %*% t(L) - P)) / max(abs(P)); e2 <- max(abs(L - t(chol(P)))) / max(abs(L))` … `stopifnot(e1 < 1e-13, e2 < 1e-10)` (H:1227–1228)
  - The **identity** LLᵀ = P gave 4.1e-16.
  - The comparison with R's own Cholesky factor `chol(P)`, an **independent implementation**, gave 1.2e-15.
- **(b) Extreme conditioning, where no independent factor is accurate.** c up to 1.5e16: an identity on the null space of D, uᵀLLᵀu = uᵀAu for the polynomial basis, against the directly computed QᵀAQ (H:1230–1233). Relative error ≤ 1.1e-10 against a gate of 1e-6.
- **(c) The square-root move against the earlier (assembled-Cholesky) kernel,** where both are accurate (H:1235–1241): the map T, the proposal and the Hastings norms, relative difference ≤ 5e-9 against a gate of 1e-6.

### Design record for the 200-sweep proximal-point warm-up: none that states that rationale

- **The warm-up predates the repo.** It is in the first import, ab213dc (2026-11-22). The method note only states it: `method/individual/pmala_exact_methods_note.md:24`, "200 warm sweeps use the deterministic conditional-MAP step in place of the MH move". The code comments describe it without giving a reason (H:131–132; `method/individual/Individual_Sampler_PMALA_Augmented.R:107–108`).
- **The paper's mechanism is not documented anywhere in the repo.** That is the sentence "from a rough start an exact chain barely moves … the reverse term … can make the acceptance probability negligible" (A:95).
- **Closest evidence: E-13a, on the joint sampler's old start (θ = y, σ = z = 1).**
  - Without the warm start (diagnostic W1), levels 1–3 "stay almost unsmoothed: λ ≈ 1–9 … MSE 0.37 / 0.09 / 0.07 vs about 0.007 … λ creeps up only slowly (level 1: 0.75 → 9 over 800 sweeps)" (`engineering/E13_Joint_b0/DIAGNOSIS.md:45–48`).
  - The comment on `lambda_hold_extra`, "theta does not move while delta adapts down" (H:271–272), is about exact sweeps right after the warm-up, not from a rough start.
- **Recommendation:** either cite the slow-start evidence above in neutral terms ("without the warm-up the chain left the start slowly"), or drop the mechanism sentence. As written it is unsupported.
