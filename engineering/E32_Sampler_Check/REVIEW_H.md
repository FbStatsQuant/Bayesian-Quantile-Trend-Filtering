# E32 review of H, the individual harness sampler

**Reviewer:** Fable 5.2 (independent, read-only), 2026-12-07. Reports to the ED head.

**Files reviewed** (frozen; nothing was edited):
- `H` = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R` (sha256 0f6cc26d…, md5 a8b888f0…, the md5 the NOTS check logs record);
- `HR` = `engineering/E_T21_Harness/harness_run.R`; `HP` = `engineering/E_T21_Harness/harness_priors.R`;
- `K` = `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp` (H01, sha256 ce4cf22c…, md5 408cf0b5…, the md5 the smoke results record). I checked how H calls it, not its internals.
- Targets: `LAMBDA_SPEC_FOR_PAPER.md`, `PAPER_FACTS_W20.md`, `paper/sections/methodology.tex` (`M`), `paper/sections/appendix_pmala.tex` (`A`), `SELECTION_SPEC.md` (`SS`).

**Compute used:** two single-core R scripts on the PC (4 s and 19 s), formulas only. No sampler run, no NOTS.

## 1. Verdict: **works**

- I found **no CORRECTNESS finding** on the production path (P2, P1, G) or in the other arms (P3, P4, P5, P6).
- Every kernel of the retained sweep leaves the stated posterior invariant, and the retained sweep is a fixed composition of those kernels.
- The runner wires priors, seeds and settings as SS §2 states.
- There are 3 ROBUSTNESS items and 7 NITs. None changes the target, and none needs a change before the selection is read.
- One combination is still verified by derivation and component tests only, not by a test of H itself (finding H-1). I propose the test in §5.

## 2. Findings, ranked

| ID | Severity | Where | Finding |
|---|---|---|---|
| H-1 | ROBUSTNESS (test gap) | H:338–356, 786, 791–797, 817–822 | No test runs H with the hard floor, the spline-cycle ASIS (q > k+1) and the line rule together. |
| H-2 | ROBUSTNESS | H:487–492; A:112 | The "next smoothest eigenvectors" are not resolved by the dense eigensolver for n ≳ 1000. The directions stay valid, but they are not the ones the paper describes, and they depend on the BLAS. |
| H-3 | ROBUSTNESS (ops) | H:738; HR:61–68; `harness_batch.slurm`:5–6 | The 60,000-sweep extension at n = 4000 probably exceeds the 4 GB request (estimate, not measured). |
| H-4 | NIT | H:343, 354 | The ASIS move can return λ′ one rounding unit below ℓ_n. |
| H-5 | NIT | H:513–514 | `rtgamma_lower` silently replaces a non-finite quantile by ℓ(1 + 1e-12). |
| H-6 | NIT | H:353 | The slice sampler's "interval below 1e-10" exit is not an exact slice transition. |
| H-7 | NIT | H:817–821 | n_dir is set from a λ̃ that can still be drifting. Efficiency only. |
| H-8 | NIT | H:392, 472 | `null_basis` is defined twice; the second silently replaces the first. |
| H-9 | NIT (known) | H:251 | The z clamp. HQ has ruled on it; logged only. |
| H-10 | NIT | H:206–208, 343–345; K:470–475 | Floating-point resolution of Dθ limits the usable λ to about 1e12. Not reached. |

### H-1 (ROBUSTNESS, test gap): floor × spline-cycle ASIS × line rule is untested in H

- **What:** PAPER_FACTS_W20 §4 already states the gap. Test 11 has the floor with the polynomial subspace (Dp = 0). FS-03 and 15B have the spline subspace and the line rule without a hard floor.
- **Why E30 does not close it for H:** E30's J = 1 tests run `Joint_Sampler_Floored.R`, which has its own ASIS code. H's `asis_step` with `eta_lo` (H:343) and a non-zero `Dp` term (H:345) is a different code path.
- **Failure scenario it would catch:** a wrong interaction between the floor and the term ‖e^η Dp + λDv‖₁, for example a floor applied to the wrong variable or a Jacobian that is right only when Dp = 0. I derived the density by hand (§3.4) and found it correct, so I expect the test to pass.
- **Why it matters:** this is exactly the configuration of every P1–P3 selection fit and of the paper's Algorithm 1. Test T-H1 in §5.

### H-2 (ROBUSTNESS): the line-draw directions are not the eigenvectors the paper states, for n ≳ 1000

- **Where:** `line_basis`, H:487–492. It takes the q eigenvectors of the dense DᵀD with the smallest computed eigenvalues, overwrites the first k + 1 with the polynomial basis, and sets W = DV.
- **What happens:** the smallest positive eigenvalues of DᵀD are of order (jπ/n)⁶. For n ≳ 1000 they fall below the eigensolver's absolute resolution (about 1e-14, since ‖DᵀD‖ = 64). The solver then returns an arbitrary orthonormal basis of the cluster "polynomials + smoothest eigenvectors". The code drops three of those vectors and inserts the exact polynomials.
- **Evidence** (my check, same construction as H:487–492, k = 2, q = 40):

  | n | Computed eigenvalues 1–5 | Largest polynomial content of columns 4, 5, 6 | Largest off-diagonal of UᵀU |
  |---|---|---|---|
  | 500 | −1.5e-15, −1.4e-15, 6.6e-16, 3.9e-12, 4.5e-11 | 1e-3, 4e-5, 8e-6 | 1e-3 |
  | 1000 | −1.8e-15, 2.9e-16, 8.4e-16, 5.7e-14, 7.0e-13 | 0.064, 4e-3, 4e-4 | 0.064 |
  | 1500 | −7.0e-15, −3.0e-15, −1.3e-15, −4.6e-16, 5.7e-14 | 0.42, 0.086, 0.011 | 0.42 |

  At n = 1500 a fourth eigenvalue is already at rounding level. By my estimate about 9–13 columns are affected at n = 4000 (not run: the decomposition takes about 5 minutes there).
- **Why it is not a correctness problem:**
  - the directions depend on (n, k) only, never on the state, so each line draw is an exact conditional draw;
  - W is computed from the columns actually used (H:492), so the kernel's Dθ bookkeeping matches the move. The residual mismatch is at most λ|t|·m·3e-17 in the log density, about 1e-4 at λ = 1e8, |t| = 10 and n = 4000;
  - U stayed full rank in every case I ran.
- **Failure scenarios that do matter:**
  1. **Reproducibility.** Vectors inside a degenerate cluster depend on the LAPACK/BLAS build and CPU dispatch. The same task and seed can give a different (equally valid) chain on a different node type or on the PC. Any bit-for-bit check that involves H at n ≳ 1000 (a rerun of a failed task, an E30 J = 1 regression against H) must run on the same machine and BLAS, or it will fail for this reason alone.
  2. **Paper wording.** A:112 says "an orthonormal basis of the null space of D, then the eigenvectors of DᵀD with the smallest positive eigenvalues". For n ≳ 1000 the first non-polynomial directions are mixtures of polynomials and smooth eigenvectors, and they are not orthogonal to the polynomial columns. The span is essentially the same; the basis is not.
- **Suggested handling:** no code change for the selection. Tell HQ about the reproducibility caveat. W-side: soften A:112 to "a fixed set of smooth directions computed once from the eigendecomposition of DᵀD". Test T-H2 in §5 measures it at n = 2000 and 4000.

### H-3 (ROBUSTNESS, ops): memory of the 2× extension at n = 4000

- **Where:** H:738 allocates `theta_s` as (iter − burn) × n doubles. HR:61–68 then calls `apply` on it three times and `coda::effectiveSize`, each of which copies the matrix. `harness_batch.slurm`:5 requests 4 GB.
- **Estimate (not measured):** 30,000 sweeps at n = 4000 keeps 0.64 GB, with a peak near 2.3 GB. The SS §6.1 extension keeps 40,000 × 4000 doubles = 1.28 GB; three live copies plus the eigen cache are about 4.1–4.3 GB.
- **Failure scenario:** Slurm kills the task. Nothing is written, because the kill is not an R error (HR:57 never runs). The reader's completeness gate reports the chain missing, so it fails safe, but the arm then fails the design for an operational reason.
- **Also:** the 2-hour limit (slurm:6) is tight for a 2× run of G at n = 4000 (PAPER_FACTS §1: 4,276 s per 30,000 sweeps).
- **Suggested handling:** check `sacct` MaxRSS and State for any `_x2` n = 4000 task; request 8 GB and a longer limit for those.

### H-4 (NIT): λ′ one rounding unit below ℓ_n after ASIS

- H:343 tests `eta < eta_lo`, and H:354 returns `exp(eta1)`. At n = 2000, `exp(log(ell)) < ell` is TRUE in double precision (difference −7e-12 on 17,888.5), and 22% of η within 4e-15 above log ℓ map below ℓ. At n = 500 and 4000 the rounding goes the other way.
- Probability about 1e-15 per sweep. If it happened, `share_below_ell` (HR:76) would be non-zero for one draw, and the next sweep's truncated draw would restore λ ≥ ℓ. The E30 sampler compares λ′ with ℓ_n directly; H does not need a change.

### H-5 (NIT): silent nudge on a non-finite quantile

- H:513–514: if `qgamma` returns a non-finite value while log S(ℓ) > −700, the draw becomes ℓ(1 + 1e-12) with no log entry. A NaN rate fails loudly earlier (H:506), and an infinite rate means a non-finite θ, which stops the run at H:809. So this is reachable only through a `qgamma` failure.
- My round-trip check at shapes 498, 1,998 and 3,998 (ℓ from 3 sd below to 0.99 sd above the mode, two scales, 6e5 quantiles) gave no non-finite value, no value below ℓ, and a largest log-probability error of 3e-7.

### H-6 (NIT): slice exit below width 1e-10

- H:353 keeps the current η if the shrinking interval falls below 1e-10. That replaces a slice transition by "stay" on an event of negligible probability. Same in `rough_step` (H:388).

### H-7 (NIT): n_dir from a drifting λ̃

- H:817–821 sets n_dir from the median λ over sweeps 5,101–10,000. The smoke shows a burn-in ratio of 1.24 for P2 on VS at n = 2000, so λ was still moving in that window. The count is frozen before the first retained sweep, so exactness holds; only the number of directions is affected. Chains 2 and 3 start at 100ℓ_n and 1000ℓ_n and were not in the smoke, so the selection's `burn_ratio` and `lambda_burn` are worth reading for them.

### H-8 (NIT): two definitions of `null_basis`

- H:392 (uncentred index) and H:472 (centred). The second wins at run time for the projector and for the line basis. Both span the same space, so nothing changes.

### H-9 (NIT, known): z clamp

- H:251 clamps z to [1e-8, 1e4]. My rough rate for the lower clamp is 1e-7 per draw at τ = 0.5, σ = 0.15, which agrees with the ED's 5e-8. The upper clamp never binds. HQ ruled it unchanged for the selection. Nothing to add.

### H-10 (NIT): resolution of Dθ at very large λ

- Third differences of a stored θ are known only to about 8·eps·|θ| ≈ 4e-15. The log target is therefore noisy by about λ·4e-15·√m, which is 1e-6 at λ = 4.7e6 (the largest median in the smoke) and reaches order 1 near λ = 1e12–1e13.
- P2's conjugate ceiling is (n − 2)n³ = 2.6e14 at n = 4000, reachable only if ‖Dθ‖₁ ≈ 0. Largest observed median: 4.7e6 at n = 2000. No action.

## 3. What I verified as correct, and how

All of this is by reading the code line by line and re-deriving the formulas, unless a check is named.

### 3.1 Target and sweep order (H:744–808)

- The target is M:53–60 with `prior_scale = "none"` (HR:48), b = b₀n⁻³ under "p2" (H:675), ℓ_n = κn^{5/2} (H:502, 673).
- Order after the warm-up: P-MALA (H:754) → line draws (H:777–778) → z (H:780) → λ (H:786) → ASIS (H:791–797) → σ (H:800) → δ (H:805–808). This matches M:117–130.
- **Collapsed block:** nothing between the line draws and the z redraw reads z (H:779 is a counter). So "line draws on θ ∣ λ, σ, then z ∣ θ, σ" is one valid partially collapsed block. The M1 move of P5/P6 conditions on z and sits before the line draws (H:767–773), which is the right side.

### 3.2 Full conditionals

- **z** (H:239–253): I re-derived GIG(1/2, e²/(ω²σ), 1/(2τ(1−τ)σ)), so 1/z is inverse Gaussian with mean 1/(τ(1−τ)|e|) and shape 1/(2τ(1−τ)σ), as H:250 has. The rewritten root x = μ/(1 + w + √(w(w+2))) equals the textbook root because (1 + w)² − (w² + 2w) = 1. No overflow for |e| ≥ 1e-100.
- **λ** (H:786): Gamma(a₀ + m, b + ‖Dθ‖₁) on [ℓ_n, ∞), with ‖Dθ‖₁ taken after the line draws (H:781). No σ or z enters.
- **σ** (H:283–287): the powers σ^{−n/2}, σ^{−n} and σ^{−a_σ−1} give shape a_σ + 3n/2; the rate is b_σ + Σ{z_i + (y_i − θ_i − ψz_i)²/(2ω²z_i)}. `lambda_SD = 0` and `m = 0` on this path (H:801).

### 3.3 P-MALA (H:305–324; K:260–290)

- **Call:** H:317 passes (θ, a, r, λ, γ, d, c, k, ρ, iters, tol, ξ, δ) in the order of K:260–261. γ = δ/2 (H:307), d = a, c = κ_Mλ²/2 with no cap when `sqrtm` is TRUE (H:310, 219), ρ = 0.1(mean(d) + c)/γ (H:311), 150 iterations, tol 0.
- **Proposal:** K:271–275 gives θ* = T(θ) + √δ L⁻ᵀξ with P = LLᵀ, so θ* ~ N(T(θ), δP⁻¹).
- **Ratio:** K:279–288 returns q_fwd = ‖Lᵀ(θ* − T(θ))‖² and q_rev = ‖Lᵀ(θ − T(θ*))‖² from the same factor that made the noise. H:319 forms U(θ) − U(θ*) + (q_fwd − q_rev)/(2δ), which is log π(θ*)/π(θ) + log q(θ ∣ θ*)/q(θ* ∣ θ). The determinant of P cancels because P depends on (z, λ, σ) only.
- **Reverse map:** same factor of the ADMM system (K:265, 277), same ρ, γ and iteration count, cold start from (Dθ*, 0) (K:175), no RNG and no state carried over. T is a deterministic function of its input.
- **Non-finite ratio:** rejected (H:320).

### 3.4 ASIS on the cycled spline spaces (H:338–356, 791–797)

- **Density:** for (λ, θ) → (e^tλ, p + e^{−t}v) the Jacobian is e^t·e^{−t(n−q)}. Multiplying the conditional λ^{a₀+m−1}exp{−bλ − λ‖Dθ‖₁ − ½Σw_i(θ_i − r_i)²}1(λ ≥ ℓ_n) gives the exponent a₀ + m − 1 + 1 − (n − q) = a₀ + q − k − 1 and the term ‖e^ηDp + λDv‖₁. H:344–345 has exactly this. It equals A:66–72.
- **Floor:** `eta_lo = log(p4ell)` (H:794), and −∞ below (H:343). For G, `p4ell = 0` gives no floor.
- **w and r:** from the newly drawn z and the current (not yet updated) σ (H:792).
- **Held quantity:** p = P_qθ and λv. P_q = B(BᵀB)⁻¹Bᵀ (H:415–416) is an orthogonal projection of rank q = `ncol(B)`, the value used in the exponent.
- **Cycle:** q ∈ {10, 20, 40}, index `(it − 1) %% 3 + 1` (H:792), built once (H:692). A fixed scan.
- **Slice sampler:** H:346–353 is Neal's stepping-out (limit 30, split at random) and shrinkage, started at the current η. The density depends on the orbit only, so this is an ordinary invariant update of the orbit coordinate.

### 3.5 Line draws (H:485–500, 777–778, 817–822; K:464–477)

- **Call:** H:778 passes (θ, y, τ, σ, λ, k, U, W) in the order of K:464. U is n × q and W = DU is (n − 3) × q with exact zeros in the polynomial columns.
- **Target:** exp{−σ⁻¹Σρ_τ(y_i − θ_i) − λ‖Dθ‖₁}, which is M:63–66. I checked the slopes in K:403–406: τ|u|/σ or (1 − τ)|u|/σ at −∞, drops of |u_i|/σ and 2λ|w_j|.
- **Count:** 40 until sweep 10,000, then min(n − k − 2, max(k + 2, ⌈1.1nλ̃^{−1/3}⌉)) with λ̃ the median over sweeps 5,101–10,000 (H:498–499, 818–821). It is set after sweep 10,000 completes and never again. This matches A:119–123. The smoke values agree (for example λ̃ ≈ 2,005 at n = 500 gives 44).

### 3.6 Warm-up, hold, adaptation, guard

- Sweeps 1–200: proximal-point step only (H:746–750); z and σ drawn; λ held, since `hold = 200` (H:273, 742, 782).
- From sweep 201: P-MALA, line draws (H:777 `it > warm`), λ draws, ASIS (H:791), δ updates.
- δ: updated for 200 < it ≤ 10,000 only (H:805, `adapt_all = FALSE` at HR:49), with gain it^{−0.6}, target 0.5 and bounds [1e-8, 100]. Frozen afterwards.
- σ guard: only for it ≤ burn (H:802).
- Warm-up solver: H:276 and H:278 match the signatures of `prox_admm_metric_conv` (K:309) and `prox_box_metric` (`method/joint/prox_box_metric.cpp`:374–376); `warm_ipm_ctrl` reads as interior-point only, 200 iterations, tolerance 1e-8.

### 3.7 `rtgamma_lower` (H:505–517)

- **Envelope branch:** with s = R − (A − 1)/ℓ > 0, target over proposal is proportional to x^{A−1}e^{−(A−1)x/ℓ}, which decreases on [ℓ, ∞). The acceptance rule at H:509 is that ratio divided by its value at ℓ. The entry condition keeps the acceptance rate bounded away from 0.
- **Inverse-CDF branch:** S(x) = U·S(ℓ) on the log scale; exact. Round-trip check in H-5.
- The `stop` at H:514 cannot be reached for shape > 1, because the inverse-CDF branch is used only within about 1 sd of the mode.

### 3.8 Other arms (lower depth)

- **P3:** truncated draw at the current b (H:786), ASIS with b held (H:794), then b ∣ λ ~ Gamma(α + a₀, β + λ) (H:798). Consistent with the joint-law floor.
- **P4:** the prior in λ is λ^{−v/r−1}exp(−βnλ^{−1/r}); the independence step accepts with w(λ′)/w(λ) (H:520–526); the ASIS prior term −(v/r)η − βne^{−η/r} includes the Jacobian (H:504).
- **P5:** hyper "fixed" with a₀ = a_n and b₀ = a_n/(2ℓ_n) (HP:15–16); untruncated draw (H:790); M1 with Jacobian n − q (H:372, 378).
- **P6:** the two kernels, their weights in logs, and both truncated draws (H:555–617) follow from λ^m e^{−Uλ}g(λ); the ASIS prior term is piecewise linear in η with the Jacobian included (H:553–554); no floor (`p4ell` stays 0, H:670).

### 3.9 Runner (HR, HP, manifests)

- Settings at HR:45–50 equal SS §2: raw λ, k = 2, square-root metric, `line_q` 40 and `line_c` 1.1, ASIS "fixed", warm 200, start "data", `adapt_all` FALSE, σ learned with IG(0.1, 0.1), K = 1, κ_M = 3, 150 ADMM iterations.
- Priors at HP:10–24 equal the SS §2 table. The manifests run G on VS, G5 and G on S, and P2–P6, with 576 tasks per arm (288 for G5), all "learned", 30,000 and 10,000 (`selection/sel_master.csv`, `sel_n4000.csv`).
- λ⁽⁰⁾ = μ_cℓ_n with μ = 1.01, 10, 100, 1000 (HP:30; HR:40). The runner's ℓ_n and the sampler's are bit-identical (checked for n = 500, 1000, 2000, 4000).
- Chain seeds (HR:43) do not depend on the arm, so they are paired. They do not collide over seeds 101–116, the 4 chains and all cells: two cell codes differ by at most 136, so 7 × that difference is at most 952 < 1000, and the seed and chain terms are multiples of 1000 that cannot cancel each other for seed differences below 100.
- The data come from the paper's generator (HR:28–31); the chain seed is set after the data are generated (HR:44).
- An R error is stored as a result (HR:52–58). The runner refuses a kernel without the H01 marker (HR:25).

## 4. Not covered

- The internals of K and of `prox_box_metric.cpp` (reviewer K), and the reader `harness_read.R` / `select_read.R`.
- I read "resume chain" as the Slurm job chain that skips finished tasks (HR:17). I found no state-resume runner for H in the repo. If one exists elsewhere, it must restore δ, n_dir and the sweep index, and it was not reviewed.
- The selection results themselves are on NOTS and were not read.
- Note for the test helpers: `method/individual/prox_admm_metric.cpp` on the PC is the published kernel (sha256 e5308028…), not H01. Stage the copy in `engineering/E21_Hier_Lambda/sampler/`, as `engineering/E30_Joint/sampler/stage_code.sh` does.

## 5. Proposed tests

All on the PC, at most 4 cores, measured first. H is sourced up to "# ---- Main", as HR:22–24 does. No file of H is edited; a WRONG control that needs a hook wraps the function in the global environment, as test 10(j) does (H:1363–1366).

### T-H1: floor × spline ASIS × line rule, through `gibbs_pmala_aug` (closes H-1)

**Part A (independent reference).**
- **Setting:** n = 8, k = 2, τ = 0.3, σ learned with IG(5, 2), `hyper = "p2"`, a₀ = b₀ = 1, `init = "data"`, `warm = 200`, `asis = TRUE`, `asis_q = "fixed"` (the clamp gives q = 4, cubic splines, so Dp ≠ 0), `metric_sqrt = TRUE`, `line_q = 4`, `line_c = 1.1`, `adapt_all = FALSE`.
- **Floor:** `floor_kappa` chosen so that ℓ is the posterior median of λ under the same prior without the floor, as in test 11(c).
- **Reference:** the accept–reject or importance-sampling construction of FS-03s / test 15B part B, with the λ prior replaced by the truncated P2 law.
- **Statistics:** E θ_i, sd θ_i, E λ, E log λ, E σ, with batch-means z-scores; and min λ.
- **Gates (pre-registered):**
  - correct: max |z| < 4 and min λ ≥ ℓ;
  - WRONG 1, `test_asis_unfloored = TRUE`: max |z| > 8 or min λ < ℓ;
  - WRONG 2, `asis_step` wrapped to pass `q_jac = attr(P, "q") + 1`: max |z| > 8.
- **Cost:** 3 runs of 4e5 sweeps plus the reference; about 15–25 minutes.

**Part B (the cycle).**
- **Setting:** n = 24, k = 2, `asis_q = c(4, 5, 6)` (all three survive the clamp at n/4 = 6), `line_q = 6`, otherwise as part A, floor again at the unfloored posterior median.
- **Reference:** the same sampler with `asis = FALSE` and `line_q = 0`, a longer run. Its parts are covered by tests 10 and 11.
- **Gates:** correct against reference max |z| < 4 on E λ, E log λ, E σ, sd λ and 6 coordinates of θ; the same WRONG 1 and WRONG 2 > 8.
- **Cost:** 4 runs of 4e5–8e5 sweeps; about 20–30 minutes on 4 cores.

### T-H2: the line basis at production n (measures H-2)

- **Runs:** `line_basis(n, 2, q)` for n ∈ {2000, 4000} and q ∈ {40, 80}. No kernel needed.
- **Gates (identities):**
  - max |W[, j] − D U[, j]| = 0 for j > 3, and max |D U[, 1:3]| < 1e-12;
  - smallest over largest singular value of U ≥ 1e-3, so no direction is lost.
- **Reported, no gate:** the number of computed eigenvalues below 1e-12, and the polynomial content max |Qᵀu_j| of each non-polynomial column.
- **Expected:** both gates pass; polynomial content of order 0.1–1 in the first 5–10 non-polynomial columns.
- **Cost:** about 40 s at n = 2000 and about 5 minutes and 1 GB at n = 4000, one core.

### T-H3: read-only checks on the selection outputs (no new sampling)

- **H-4:** `min_lambda_over_ell ≥ 1` and `share_below_ell == 0` in every P1–P4 result file. A value below 1 by about 1e-16 is the rounding of H-4, not a sampler error.
- **H-3:** `sacct` MaxRSS and State for the `_x2` tasks at n = 4000.
- **H-7:** `burn_ratio` and the `lambda_burn` trace for chains 2 and 3 at n = 4000.

## 6. Summary

**Verdict: works.** No correctness finding in H, its runner or its prior table.

1. H-1 (ROBUSTNESS, test gap): the floor, the spline-cycle ASIS and the line rule are not tested together in H. The derivation is correct; test T-H1 would close it.
2. H-2 (ROBUSTNESS): for n ≳ 1000 the line directions are not the eigenvectors A:112 describes, and they depend on the BLAS. Exactness is unaffected; bit-for-bit comparisons across machines are, and A:112 needs softer wording.
3. H-3 (ROBUSTNESS, ops): the 2× extension at n = 4000 probably needs more than 4 GB (estimate).
4. H-4 to H-10: NITs, logged only.
