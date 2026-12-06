# λ in the code: the authoritative description for the paper

**Author:** ED head, 2026-12-06. Read-only: no compute, no code changes.

**Sources:**
- `H` = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`, the sampler of the E31 selection and of the cycle (sha256 0f6cc26d…, last changed at 60e8aa5).
- `HP` = `engineering/E_T21_Harness/harness_priors.R`.
- `HR` = `engineering/E_T21_Harness/harness_run.R`.
- `SS` = `engineering/E_T21_Harness/SELECTION_SPEC.md` (v1.3, frozen).
- `J` = `method/joint/Joint_Sampler_PMALA_Augmented.R`.
- `K` = the H01 kernel, `prox_admm_metric.cpp` (sha256 ce4cf22c…; repo copy of the line-draw and square-root code at `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp`).
- Paper: `paper/sections/methodology.tex` (`M`) and `paper/sections/appendix_pmala.tex` (`A`), working tree of 2026-12-06.

Notation: k = 2 (`order`), r = k + 1 = 3, m = n − k − 1, D = (k+1)-th differences.

## 1. Prior on λ

### 1.1 The paper's prior as the code implements it (arm P2)

| Item | Value | Code |
|---|---|---|
| Scale | Raw λ, prior p(θ ∣ λ) ∝ λ^m exp(−λ‖Dθ‖₁); σ does not scale the penalty (`prior_scale = "none"`) | HR:84; H:9–12, 99 |
| Family | Gamma(a₀, b₀ n^{−r}) restricted to [ℓ_n, ∞), i.e. a hard floor on λ | H:647–649, 653, 675 |
| a₀, b₀ | a₀ = 1, b₀ = 1, so the rate is n^{−3} | HP:14; H:675 |
| Floor | ℓ_n = κ n^{r − 1/2} = κ n^{5/2}, κ = 10^{−4} | HP:7–8; H:502, 673 |
| Data dependence | None. The prior depends on n only. | — |
| σ prior | IG(0.1, 0.1), σ learned | HR:81; H:110 |

### 1.2 Status: P2 is the paper's choice, but the selection is still open

The paper now states P2 (M:24–27). The E31 selection that picks the "running horse" has not yet produced `RESULT.md`. It is on hold while SMC uses NOTS. The arms (SS §2; HP:10–24) are:

| Arm | λ prior | Role |
|---|---|---|
| G | Gamma(1, 10^{−3}) on VS and Gamma(1, 5·10^{−4}) on S, no floor | Comparator |
| G3 | Gamma(1, 10^{−3}) on S | Secondary comparator; base of P1 |
| P1 | Gamma(1, 10^{−3}) restricted to [ℓ_n, ∞) | Conditional arm (SS §4) |
| **P2** | Gamma(1, n^{−3}) restricted to [ℓ_n, ∞) | **The paper's current text** |
| P3 | Two-level: λ ∣ b ~ Gamma(1, b), b ~ Gamma(1, 1000), floor on the joint law (marginal: beta-prime on [ℓ_n, ∞)) | H:16–20, 644, 650–652 |
| P4 | K = n λ^{−1/r} ~ Gamma(v = 1, β = 1), truncated to λ ≥ ℓ_n | H:501–504; HP:21 |
| P5 | Gamma(a_n, a_n/(2ℓ_n)), a_n = n log(en), no floor | HP:15–17 |
| P6 | Ramp-Pareto: g(λ) ∝ λ^{−1} min{(λ/ρ)^{a_n}, (λ/ρ)^{−α}}, ρ = 2ℓ_n, α = 1, no hard floor | H:21–28, 548–550 |

- **σ:** σ is learned in every arm. The P5/P6 fixed-σ fallback is not needed, because E32 passed (HR:72–74).
- **κ:** κ = 10^{−4} is ruled (HP:2), not open.
- **If the selection picks an arm other than P2:**
  - §1.1 and the Block 3 / ASIS lines of §3 change as in §3.6.
  - P5 and P6 also add the M1 roughness move (HP:15, 22; H:357–391, 767–773).
  - The paper text would then need to change.

### 1.3 Per-level λ_j in the joint sampler

- **In the code now (J):**
  - Independent λ_j, each with the same law Gamma(a₀, b₀) and **no floor** (J:5–8, 453).
  - The default b₀ is 10^{−2}, the paper's joint extreme VS value; runners pass their own (J:110).
- **Planned (E30 brief §3.1, `engineering/E30_Joint/E30_LEAD_BRIEF.md`):**
  - The selected prior, applied independently per level, with the same law and the same ℓ_n at every level (all levels share n).
  - Block 3 becomes the harness update, and the ASIS step is floored inside the box.
  - **This port is not built.** E30 has not started, because it waits on the selection.

## 2. Posterior treatment

- **Full conditional (P2):**
  λ ∣ θ, y ~ Gamma(a₀ + m, b₀ n^{−3} + ‖Dθ‖₁) restricted to [ℓ_n, ∞).
  It depends on θ only, not on σ or z (H:781, 786, 675).
- **How λ is treated:** it is sampled, not collapsed. It is updated by a conjugate (sufficient-parameterisation) draw, then interweaved by an ASIS-type move (H:786, 791–797). It is **not** collapsed out of θ's update, and z is not augmented with respect to λ.
- **One exception, the line draws (§3.4):** these integrate out z, not λ, and run at fixed (λ, σ).
- **Where σ enters λ's updates.** Because the scale is raw, σ never appears in λ's conjugate conditional. It reaches λ only through:
  - the weights w_i = 1/(ω²_τ σ z_i) in the ASIS density (H:792, 345) and in the metric (H:308–310);
  - the line-draw target exp{−σ^{−1}Σρ_τ − λ‖Dθ‖₁} (K:393; H:778).
- **The effective penalty** on the check-loss scale is λσ (M:68–71).
- **The σ conditional** has no λ term: IG(a_σ + 3n/2, b_σ + Σ{z_i + (y_i − θ_i − ψz_i)²/(2ω²z_i)}) (H:283–287, 800–801, with `lambda_SD = 0`, `m = 0`).

## 3. Sampling (individual harness, the settings of every selection fit)

### 3.1 One sweep, in order (H:744–825)

1. **θ block** (H:751–757):
   - Sweeps t ≤ H = 200 (warm-up): a proximal-point step instead (H:746–750).
   - Otherwise: one P-MALA move (K = 1), at λ_eff = λ.
2. **M1 roughness move:** P5 and P6 only; off for P2 (H:767–773).
3. **Collapsed exact line draws** on θ, with z integrated out, at the current (λ, σ) (H:777–778).
4. **z** ~ its inverse-Gaussian conditional (H:780).
5. **λ conjugate draw**, truncated (H:782–790). It runs only for t > hold = 200: λ is **held at λ^(0) through the warm-up** (H:269–273, 742, 782).
6. **ASIS-type move** on (λ, θ), for t > max(warm, hold) = 200 (H:791–797).
7. **σ** ~ IG (H:799–801). During burn-in only, a draw above 10σ⁽⁰⁾ is reset to σ⁽⁰⁾ (H:268, 802–803).
8. **δ adaptation** (Robbins–Monro, gain t^{−0.6}, target 0.5, δ ∈ [10^{−8}, 100]):
   - only for warm < t ≤ burn-in, so **δ is frozen after burn-in** (`adapt_all = FALSE`; HR:85; H:113–117, 126–130, 805–808);
   - at t = burn-in, the line-draw count is set once and frozen (H:817–822; §3.4).

**Run length:** 30,000 sweeps with 10,000 burn-in. The pre-registered extension is 60,000 with 20,000 (SS §2, §6.1). There are 4 chains.

### 3.2 The truncated λ draw: `rtgamma_lower` (H:505–517), exact

The draw is from Gamma(A = a₀ + m, R = b₀n^{−3} + ‖Dθ‖₁) on [ℓ_n, ∞).

- **When A > 1 and R·ℓ_n − (A − 1) ≥ √(A − 1)** (the floor at least about 1 sd past the mode): rejection sampling.
  - Proposal: x = ℓ_n + Exp(s), with s = R − (A − 1)/ℓ_n.
  - Acceptance: log u < (A − 1)(log x − log ℓ_n) − (A − 1)(x − ℓ_n)/ℓ_n.
- **Otherwise:** inverse CDF on the log upper tail, x = Q(log S(ℓ_n) + log U).
- **A rounding miss (x < ℓ_n):** x is nudged to ℓ_n(1 + 10^{−12}) while log S(ℓ_n) > −700. Beyond that the run stops with an error.

### 3.3 The ASIS-type move with the floor (H:326–356, 791–797)

- **Subspace:** `asis_q = "fixed"` (HR:85), so the held subspace cycles through q ∈ {10, 20, 40}, one per sweep (H:455–466, 692, 792).
  - P_q is the orthogonal projection onto q cubic B-splines with equally spaced knots on i/n (H:400–418).
  - This is **not** the null space of D (q = k + 1 is the `"poly"` option, which is not used).
- **Move:** with p = P_qθ and v = θ − p, a new λ′ = e^η gives θ(λ′) = p + (λ/λ′)v.
- **Slice target in η** (H:343–345):

  log f(η) = (a₀ + q − k − 1) η − b e^η − ‖e^η Dp + λ Dv‖₁ − ½ Σ_i w_i {θ_i(e^η) − r_i}², on **η ≥ log ℓ_n** (−∞ below).

  Here b = b₀n^{−3} under P2, the w_i and r_i come from the **new** z and the current σ, and for q > k + 1, Dp ≠ 0, so this is a generalised Gibbs (group) move.
- **Slice sampler** (H:346–355):
  - initial width 1;
  - at most 30 stepping-out steps, split at random between the two ends;
  - shrinkage, leaving the state unchanged if the interval shrinks below width 10^{−10}.
- **After the move,** θ ← θ(λ′), and ‖Dθ‖₁ is recomputed (H:795–796).

### 3.4 Metric and line draws: where λ enters

- **P-MALA metric:** P = diag(w) + κ_M (λ²/2) DᵀD, with κ_M = 3 and λ_eff = λ (H:119–120, 217–219, 745).
  - **The metric is uncapped:** the cap is ∞ when `metric_sqrt = TRUE` (H:310; HR:86).
  - It is factorised in square-root form by Givens rotations of [diag(√w); √c D] (K:117–149; the kernel `pmala_move_sqrt`).
  - The 10^8 cap exists only on the non-square-root path, which no harness fit uses.
- **Line draws** (`line_q = 40`, `line_c = 1.1`; HR:86):
  - **Directions (fixed):** the k + 1 orthonormal polynomial null-space vectors of D, then the next smoothest eigenvectors of DᵀD (H:481–493).
  - **Draw:** along each direction u, t is drawn exactly from the piecewise-exponential conditional of θ + tu under exp{−σ^{−1}Σρ_τ(y − θ) − λ‖Dθ‖₁} (K:392–420).
  - **Where λ enters the draw:** the λ term contributes slope drops 2λ|(Du)_j| at its breakpoints.
  - **How many directions:**
    - 40 during burn-in;
    - at the end of burn-in, q_L = min(n − r − 1, max(k + 2, ⌈1.1 · n · λ̃^{−1/r}⌉)), where λ̃ is the **median λ over the second half of the post-hold burn-in**, sweeps w₀ + (burn − w₀)/2 + 1, …, burn with w₀ = 200 (H:495–500, 680–682, 817–822);
    - q_L is then frozen, so the retained chain is a fixed composition of invariant kernels.
  - **Place in the sweep:** after P-MALA and before z (H:777–780).
  - **Data dependence:** q_L depends on the data through λ̃. That is the only data-dependent λ choice, and it is set once in burn-in.

### 3.5 Initialisation (HR:76, 84; H:707–712, 728)

- **θ⁽⁰⁾** is the data pilot fit (`init = "data"`; H:122, 259–265):
  - the running median of y, with window max(5, 2⌊n/40⌋ + 1);
  - plus the empirical τ-quantile of the residuals.
- **σ⁽⁰⁾** is the mean check loss of θ⁽⁰⁾.
- **z⁽⁰⁾** ~ its conditional given (θ⁽⁰⁾, σ⁽⁰⁾).
- **λ⁽⁰⁾ = μ_c ℓ_n** for chain c, with μ = (1.01, 10, 100, 1000) for chains 0–3 (HP:28–30; HR:76).
  - The floored priors clamp the start to ≥ 1.01ℓ_n (H:728). With these μ_c the clamp never binds.
  - λ is then held at λ⁽⁰⁾ for the 200 warm-up sweeps.
- **δ⁽⁰⁾ = 0.2.**
- **Warm-up step:** the θ step is the proximal point with γ_w = 10⁴. It uses ADMM to a relative tolerance of 10^{−6} within 300 iterations, and otherwise the interior-point solver (H:131–132, 266–267, 275–280, 746–750).
- **Chain seeds** are paired across arms (HR:77–80).

### 3.6 Block 3 under the other candidates (for the case that the selection does not pick P2)

| Arm | Block 3 | ASIS prior term | Code |
|---|---|---|---|
| G, G3, P5 | Gamma(a₀ + m, b₀ + ‖Dθ‖₁), untruncated | a₀η − b₀e^η, unrestricted | H:790, 794 |
| P1 | as P2, with rate b₀ = 10^{−3} (not rescaled) | as P2 | H:675, 786 |
| P3 | truncated draw at the current b, then b ∣ λ ~ Gamma(α + a₀, β + λ) | conditional on b, η ≥ log ℓ_n | H:786, 794, 798, 469–470 |
| P4 | independence MH: propose Gamma(m − v/r, ‖Dθ‖₁) on [ℓ_n, ∞) and accept with w(λ′)/w(λ) | the P4 log prior, η ≥ log ℓ_n | H:518–526, 783–784 |
| P6 | exact two-kernel mixture | the ramp-Pareto log prior, unrestricted | H:605–619, 788 |

### 3.7 Joint sampler, current code (J:402–476)

- **Sweep:** levels j = 1, …, J are updated in order, and each level finishes all its blocks before the next.
  - θ_j: box P-MALA.
  - z_j.
  - **λ_j ~ Gamma(a₀ + m, b₀ + ‖Dθ_j‖₁), untruncated**, held until the warm-up ends (J:452–453).
  - ASIS restricted to the box (J:376–399, 455–461).
  - σ_j.
  - δ_j.
- **ASIS:**
  - **Subspace:** the default `asis_q = "auto"` resolves to the q ∈ {10, 20, 40} spline cycle, the same as the individual sampler (J:132, 319–330, 412–413).
  - **Range of η:** the box interval only (J:381–385). There is **no floor**.
- **Metric:** capped at 10^8 with the assembled Cholesky (J:192–194). There are **no line draws** (J has no `line_q`).
- **δ adaptation:** δ_j adapts for the whole run by default (`adapt_all = TRUE`, J:407).
- **Start:** each λ_j starts at m (J:421), and the θ_j start from the per-level pilot fit (J:418–419).

## 4. Where the paper differs from the code

Each item quotes the paper, then states what the code does. Items 1–7 concern the individual sampler as run in the selection. Items 8 and 9 concern the joint sampler and the settings table.

1. **λ during the warm-up.**
   - A:75: "The blocks $z$, $\lambda$ and $\sigma$ are drawn as usual during the warm-up; the interweaving step and the step-size adaptation start after it."
   - Code: λ is **held at λ⁽⁰⁾** for the 200 warm-up sweeps (H:269–273, 742, 782). Only z and σ are drawn.
2. **Initialisation.**
   - M:111 (Algorithm 1): "Initialize $\theta^{(0)} = \by$ …".
   - A:73: "starts at $\theta^{(0)} = \by$, with $\sigma^{(0)} = 1$, $z_i^{(0)} = \sigma^{(0)}$".
   - A:86: "$\sigma^{(0)} = 1$".
   - Code: θ⁽⁰⁾ is the pilot fit, σ⁽⁰⁾ is its mean check loss, and z⁽⁰⁾ is drawn from its conditional (§3.5). That is the start the paper currently attributes to the "interior version" (A:115).
   - The λ⁽⁰⁾ = μ_c ℓ_n statement is correct.
3. **Step-size adaptation after burn-in.**
   - A:77: "The adaptation continues after burn-in, because $\lambda$ can still drift slowly in the retained sweeps …".
   - M:120: "Update $\log\delta$ by a Robbins--Monro step toward acceptance $0.5$ if $t > H$", with no end point.
   - Code: δ adapts only during burn-in and is **frozen after it** (`adapt_all = FALSE`, HR:85; H:126–130, 805). The retained chain is therefore a fixed MH kernel, and the diminishing-adaptation and containment caveat no longer applies.
4. **Interweaving subspace.**
   - A:54: "Let $Q \in \R^{n\times(k+1)}$ be an orthonormal basis of the null space of $D$ … $p = QQ^\top\theta$". A:56 (eq. asis_density): "$\log f(\eta) = a_0\eta - b_0 n^{-(k+1)} e^\eta - \frac12\sum_{i=1}^n w_i\{\theta_i(e^\eta) - r_i\}^2, \ \eta \ge \log(\kappa n^{(2k+1)/2})$".
   - M:95: "rescales the component of $\theta$ outside the null space of $D$".
   - Code: the held subspace is the **cubic B-spline span with q cycling through 10, 20 and 40** (§3.3), and the density carries (a₀ + q − k − 1)η and the term ‖e^η Dp + λDv‖₁, on η ≥ log ℓ_n.
   - The paper describes this move only for the "interior version" (A:117–121). That description has the right form, but it uses b₀ and no floor, whereas the code uses b₀n^{−3} and η ≥ log ℓ_n.
   - Suggested fix: make A:117–121's move, with rate b₀n^{−(k+1)} and the floor, the main algorithm's step.
5. **Line-draw count.**
   - A:79: "each sweep also updates $\theta$ along a fixed set of directions (an orthonormal basis of the null space of $D$, then the next smoothest eigenvectors of $D^\top D$)".
   - The paper does not give the number of directions. Code: 40 in burn-in, then q_L = min(n − r − 1, max(k + 2, ⌈1.1 n λ̃^{−1/r}⌉)), frozen at the end of burn-in, with λ̃ the median λ over the second half of the post-hold burn-in (§3.4). This is the only data-dependent λ choice, and the paper should state it.
6. **Warm-up solver and burn-in σ reset.**
   - A:75: "approximated by $300$ iterations of the ADMM".
   - A:123 puts "a draw of $\sigma$ larger than $10\sigma^{(0)}$ is replaced by $\sigma^{(0)}$" in the interior version only.
   - Code: ADMM to tolerance 10^{−6}, else the interior-point solver; and the burn-in σ reset is on in the harness (H:266–268, 275–280, 802–803). Neither affects the retained chain.
7. **Residual floor in safeguard (i).**
   - A:79: "$|y_i - \theta_i|$ is floored at $10^{-10}$".
   - Code: 10^{−100} (H:249). A:123 gives 10^{−100} for the interior version only.
8. **The joint sampler does not yet implement the paper's joint prior.**
   - M:186: "the penalties $\lambda_1,\ldots,\lambda_J$ are independent under the prior, each with the prior \eqref{eq:hyperpriors}" (the truncated Gamma).
   - M:209: "the penalty stays in the support of its prior".
   - M:268: "$\lambda_j'$ is at least the lower bound of \eqref{eq:hyperpriors}".
   - A:66: "The slice update targets \eqref{eq:asis_density}, on its range".
   - Code (J), which is what every joint result so far used:
     - an untruncated Gamma(a₀, b₀) per level, with no floor in Block 3 or in the ASIS (J:453, 381–386);
     - a metric capped at 10^8, against A:79 "(ii) The metric … is not capped";
     - no line draws, against Algorithm 1's line draws, which the joint section says it inherits;
     - δ adapted over the whole run;
     - λ_j⁽⁰⁾ = m (J:421), against A:73 "the other parameters start as in the individual sampler";
     - θ_j⁽⁰⁾ from the pilot fit, against A:73 "$\theta_j^{(0)} = \by + s_y\{\Phi^{-1}(\tau_j) - \ldots\}\mathbf 1$";
     - the spline-cycle ASIS, against the null-space ASIS of M:263.
   - The floored joint sampler is E30's deliverable and is not built. Until it is, M:186–268 describe a sampler that does not exist. Algorithm 2 also inherits items 1–5.
9. **Settings table.** A:99–101 labels the extreme-quantile rows (individual and joint) "Version: Sec.~\ref{sec:methodology}". Those runs used the untruncated Gamma(1, b₀) prior with the old kernel: capped metric, no line draws, δ adapted throughout. They do not match the algorithm Section 2 now states, so either the label or the rows need to change once the refit lands.

**What already matches:**
- the truncated conditional (M:90–95; A:13);
- the prior and ℓ_n (M:24–27);
- λ⁽⁰⁾ ≥ ℓ_n and the dispersed μ_c;
- the uncapped square-root metric (A:18, 79);
- the line draws placed after P-MALA and before z (M:116–117);
- the sweep order θ → z → λ (+ interweaving) → σ → δ;
- κ_M = 3, 150 ADMM iterations, IG(0.1, 0.1).
