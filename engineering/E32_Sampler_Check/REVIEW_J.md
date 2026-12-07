# E32 review: the published samplers J, I0 and G

Reviewer: Fable 5.2 (independent, read-only). Date: 2026-12-07. Reports to the ED head.

**Method.** I read every line of the five files and checked each move against the target by hand. I ran no sampler and no test suite. I ran three one-minute, single-core R checks of formulas (Appendix A). I edited nothing.

## 1. What actually produced the published numbers

This matters for every verdict, because the files named in the brief are not all the code that ran.

| Paper result | Code that ran | Relation to the file under review |
|---|---|---|
| Extreme joint tables (`paper/sections/simulations.tex:97–157`) | `experiments/extreme_quantiles/packages/Extreme_Joint_Sampler/source/Joint/Joint_Sampler_PMALA_Augmented.R` (frozen copy) | **Byte-identical to J at commit `7beb5d2`**, not to J today. I call it **J-pub**. The two kernels are unchanged since then, apart from one comment line and the E-13a `conv` flag. |
| Interior tables, air simulation, SPod | I0 at commit `63f2a56` for the air fits (the pin at `engineering/E18_Air_Refit/e18_common.R:1`). The interior rerun (`engineering/E14_Inner_Rerun/e14_run.R:59–69`) reads its commit from a run manifest that I did not see; its call still passes `lamjump`, so it is the same code generation. | Same kernels as I0 today. The only code removed since is the `lamjump` move, which those runs had switched off (its default was `FALSE`). |
| Growth figure (`paper/sections/data_application.tex:58, 65`) | **Not G.** The paper says "Each level is fitted independently" and the settings table gives b₀ = √G, 6,000/1,000 sweeps. | G produced only `applications/Growth/results_joint_k2/`. The E32 README line "G: the published growth figures" is not right. |

J today differs from J-pub in the start, the warm-up solver, the λ hold, the σ guard, the z formula, and the default interweaving subspace (spline cycle today; null space of D in J-pub). `engineering/E30_Joint/VALIDATION_PLAN.md:43` already says the OLD arm is not the October 7 sampler. I reviewed both versions; where they differ, I say which one a finding concerns.

## 2. Verdicts

| Sampler | Verdict | One-line reason |
|---|---|---|
| **J** (HEAD, the OLD arm of E30) | **works-with-fixes** | Every kernel leaves the stated joint target invariant. It mixes badly when adjacent levels touch (R1), and one factorisation has no fallback (R2). |
| **J-pub** (what the joint tables used) | **problem** | Not a wrong target. The stored diagnostics of the published runs show chains that have not mixed (R1), so the tabulated joint MSEs depend on the run length. It also carries the old z draw (C1), whose effect is negligible. |
| **I0** | **works** | Exact as published, up to the three approximations the paper already states (z clipping, whole-run adaptation, residual floor). |
| **G** | **works-with-fixes** | Its differences from J-pub are correct. It carries the old z draw (C1). Its stored run (`applications/Growth/results_joint_k2/*/sampler_diagnostics.csv`) has box-exit rates of at most 0.04 and θ ESS medians of 90–129 per 20,000 draws, but λ ESS of only 9–44. It is not in the paper. |

**Does anything make a published number wrong?**
- I found **no wrong target, wrong ratio, wrong density or non-invariant move** in I0 or in the box P-MALA, λ, interweaving, σ or sweep logic of J, J-pub or G.
- **C1** is a wrong-conditional draw in J-pub and G, but it fires about 0.01 times per published joint run. It cannot move a table entry.
- **The joint tables are the numbers at risk**, for a robustness reason (R1): they are correct outputs of the stated procedure, but they are not converged estimates of the posterior mean under the joint target.
- The interior, air and SPod numbers: nothing found.

## 3. Findings, ranked by effect on published numbers

| ID | Severity | Where | Finding | Affects |
|---|---|---|---|---|
| R1 | ROBUSTNESS (high) | `method/joint/Joint_Sampler_PMALA_Augmented.R:356, 465–468`; `method/joint/prox_box_metric.cpp:420` | Step size is set by box exits, not by the Metropolis–Hastings test. Published joint chains have θ ESS of 2–24 per 20,000 draws. | J, J-pub; the joint tables |
| C1 | CORRECTNESS (known, negligible size) | `applications/Growth/Growth_Joint_PMALA_k2.R:179–189`; frozen copy `…/Extreme_Joint_Sampler/source/Joint/Joint_Sampler_PMALA_Augmented.R:198–208` | Old inverse-Gaussian formula returns x ≤ 0 for tiny residuals, so z lands on the 10⁴ clamp. | J-pub, G |
| R2 | CORRECTNESS (finite precision; frozen, report only) for the mismatch, ROBUSTNESS for the stop. Re-classified 12-07, see Addendum 1 | `method/joint/prox_box_metric.cpp:417`; `method/individual/prox_admm_metric.cpp:194, 250, 265` | The metric factorisation has no ridge retry (run stops), and its noise factor is not the matrix the Hastings norms use. | J, J-pub, I0, G |
| R3 | ROBUSTNESS | `Joint_Sampler…R:194`; `Individual_Sampler…R:195` | Metric cap 10⁸: valid, but above λ ≈ 8,165 the step size must shrink like (8,165/λ)². | J, I0 (air, S signal) |
| R4 | ROBUSTNESS (environment) | `Joint_Sampler…R:72–99`; `Individual_Sampler…R:55–70` | The Windows fallback build does not bind `prox_admm_metric_conv`, so the warm-up errors at sweep 1. | J, I0 on a PC without Rtools |
| N1 | NIT | `applications/Growth/Growth_Joint_checks.R:114–147` | Checks G3/G4 compare G with J at HEAD and can no longer be bitwise equal. | G |
| N2 | NIT | `paper/sections/appendix_pmala.tex:130, 132, 179` | Three paper statements do not match the earlier joint code. | Writing |
| N3 | NIT | `Joint_Sampler…R:132, 330` | The default `asis_q = "auto"` is not the published joint move. | provenance |
| N4 | NIT | `Joint_Sampler…R:396`; `Individual_Sampler…R:327` | Slice sampler returns the current point if the bracket shrinks below 10⁻¹⁰. | J, I0, G |
| N5 | NIT | `Joint_Sampler…R:467` | δ can reach its floor 10⁻⁸ with no flag. | J |

### R1. The step size is exit-limited, and the published joint chains did not mix

**Mechanism.** The first two points are the code. The third is my reading of the stored numbers; I did not measure it (test T-J4 would).
- A proposal that leaves the box B_j is rejected (`Joint_Sampler…R:356`; kernel `:420`). That is correct.
- The adaptation counts that rejection as α = 0 and still aims at total acceptance 0.5 (`:465–468`).
- When level j presses against a neighbour, the gap along the contact region is much smaller than the posterior scale along the wall. Proposals then leave the box about half the time over a wide range of δ.
- The recursion can then reach 0.5 only by making δ so small that almost every in-box proposal is accepted. If a level's exit rate stays above 0.5, δ falls toward its floor 10⁻⁸ and the level freezes. No error is raised.

**Evidence, from files already in the repository (I ran nothing).**
- `experiments/joint_upper_levels/runs/VS_upper6_100seeds_Rdefaults_b001_20261002/analysis/interpretation_20261002/diagnostics.csv` (the VS campaign that the October 7 run reproduces with identical code, data and seeds):
  - acceptance 0.484–0.496, box-exit rate 0.388–0.494, so in-box acceptance is 0.81–0.95;
  - median δ 0.002–0.005 at τ = 0.96–0.98 and 0.014–0.022 at τ = 0.99, against a start of 0.2;
  - **coverage of the 95% intervals 0.32–0.50.**
- `…/seed1_chain_screen.csv` (seed 1, 20,000 retained draws): **θ ESS minimum 1.9–10.0, median 7.8–24.3**. The two half-chain posterior means differ by an RMS of 0.039–0.113, against an RMSE of about 0.10–0.37 for the same fits.
- `experiments/extreme_quantiles/tables_4lev_20261023/inputs/joint6_oct7_per_task_metrics.csv` (the 600 published tasks): the worst level's exit rate has median 0.489 on VS and exceeds 0.5 in 21 of 300 VS tasks; minimum acceptance 0.467. All 600 tasks finished, so no level froze completely and no run crashed.
- `engineering/E30_Joint/VALIDATION_PLAN.md:69` reports the same thing for J today: acceptance 0.00–0.16 at τ ≥ 0.93 by sweep 700.

**Why it matters.**
- The joint MSEs in `simulations.tex:97–157` are averages of chain means with an effective sample size near 10. They are reproducible, but a longer run would give different values (the campaign's own note in `experiments/extreme_quantiles/packages/Extreme_Joint_Sampler/config.R:13–15` says the 10k/3k run "stopped while interior-level lambda was still falling").
- The claim "the joint sampler has a smaller MSE than the individual sampler in 35 of the 36 configurations" (`simulations.tex:166`) compares such values.
- The appendix reports diagnostics for the interior runs only (`appendix_pmala.tex:181`). It reports none for the joint runs.

**Not a target error.** Rejecting outside the box and adapting with a vanishing gain are both valid. This is a mixing failure. E30's sampler changes exactly the parts involved (in-box line draws, uncapped metric, δ frozen after burn-in), so no fix to J is proposed; J is frozen.

### C1. The old z draw (known: E13 DIAGNOSIS §4)

**What.** J-pub and G compute the smaller inverse-Gaussian root as μ + μ²y/(2λ) − (μ/2λ)√(4μλy + μ²y²). For a tiny residual the subtraction cancels, x ≤ 0 comes out, and `pmin(pmax(1/v, 1e-8), 1e4)` puts z on 10⁴. That is not a draw from the conditional of z. J and I0 at HEAD use the stable form and are not affected.

**Size (Appendix A, check B; 2·10⁶ draws per value of |e|).**

| \|e\| | P(z on the clamp), τ = 0.98, σ = 0.03 | τ = 0.5, σ = 0.10 | τ = 0.5, σ = 1.9 (Growth scale) |
|---|---|---|---|
| ≥ 10⁻⁶ | 0 | 0 | 0 |
| 10⁻⁷ | 0 | 0 | 0.025 |
| 10⁻⁸ | 8.5·10⁻⁶ | 0.009 | 0.26 |
| 10⁻⁹ | 0.092 | 0.23 | 0.45 |
| 10⁻¹⁰ (the floor) | 0.36 | 0.45 | 0.44 |

- Expected events per 30,000-sweep run, from these rates and the density of the residual at zero (my estimate, not a measurement): about 0.01 for the published joint design, about 0.1 for an interior J = 4 run, about 1 for Growth.
- One event gives a σ spike that lasts about 5 sweeps. With n = 500 the spike is about 37 at τ = 0.90, 87 at τ = 0.96 and 337 at τ = 0.99.
- In that spike state the metric is close to singular, so R2 can follow: either the run stops, or the factorisation is inaccurate (Appendix A, check A: 0.4–2% error in the Hastings term).

**Why it matters.** A handful of sweeps in 20,000 cannot move a posterior mean. All 600 published joint tasks finished, so no spike crashed one. The paper calls this draw "its standard form" (`appendix_pmala.tex:179`) without saying it is inexact below 10⁻⁸. The older individual sampler of the extreme rows used the same formula; that file is outside my scope.

### R2. Metric factorisation: no fallback, and a small mismatch

- **Stop.** `band_chol(Mc, "metric P")` has no ridge retry (kernel `:417`; individual kernel `:194`). When a/c falls below about 10⁻¹⁴ the run stops with "not positive definite". This is E13 DIAGNOSIS §2. It ends a run; it does not corrupt one.
- **Mismatch.** The noise is L̃⁻ᵀξ with the computed factor L̃, but both Hastings norms use the exact quadratic form Σ dᵢvᵢ² + c‖Dv‖² (kernel `:421–425`). The proposal's true covariance is δ(L̃L̃ᵀ)⁻¹, not δM⁻¹, so the ratio is exact only as far as L̃L̃ᵀ = M.
  - Measured (check A, n = 500, k = 2): ‖L̃⁻¹ML̃⁻ᵀ − I‖₂ is 10⁻¹¹ to 2·10⁻⁹ in healthy states, including c at the cap. It is 3·10⁻⁶ with σ inflated 100 times, and 0.4–2% with σ inflated 10⁴ times.
  - So the published chains are exact to about 10⁻⁹ per move in normal states. The error is material only inside a σ spike.
- Paper: safeguard (iii) reads as if every banded factorisation had the ridge (`appendix_pmala.tex:130`). In the earlier versions the metric factor does not.

### R3. The capped metric

- c = min(κλ²/2, 10⁸) is a function of λ only, so the kernel stays valid (`Joint_Sampler…R:194`).
- Above λ ≈ 8,165 the noise along rough directions is too large by the factor λ√1.5/10⁴. Acceptance is restored only by shrinking δ by about (8,165/λ)², which slows the smooth directions by the same factor.
- It may contribute to the slow mixing the paper reports for the air-quality fits (`appendix_pmala.tex:181`): with a₀ = n the conditional mean of λ is (n + m)/(b₀ + ‖Dθ‖₁), which is above 8,165 whenever ‖Dθ‖₁ is below about 0.11 at n = 500 and below about 2.1 at n = 8,640. I did not read the stored λ draws, so this is a possibility, not a finding.

### R4. The fallback build is incomplete

- `load_box_cpp` (`Joint_Sampler…R:72–99`) and `load_prox_cpp` (`Individual_Sampler…R:55–70`) fall back to a mingw DLL when `Rcpp::sourceCpp` fails. Neither binds `prox_admm_metric_conv`, and the individual one does not bind `prox_box_metric` either. `prox_admm_metric.cpp` has no `C_prox_admm_metric_conv` entry point.
- Scenario: on a PC without Rtools, `warm_prox` (`:241`) fails at sweep 1 with "could not find function". The joint test T1 fails the same way.
- For the test helpers: confirm that the loader returned `"sourceCpp"` before reading any failure as a sampler bug. G's own fallback is complete, because G does not call `warm_prox`.

### Nits

- **N1.** `Growth_Joint_checks.R` G3/G4 demand bitwise equality with `method/joint` at HEAD. G is a copy of J at `7beb5d2`; J has since changed its start, warm-up, z formula and interweaving. The checks need `orig_file` to point at J at `7beb5d2`.
- **N2.** Paper against the earlier joint code:
  - `appendix_pmala.tex:130, 132` say the joint sampler does not clip z. That is the new sampler. J-pub and J clip z to [10⁻⁸, 10⁴] (`Joint_Sampler…R:216`).
  - `:130` (iii): the ridge does not cover the metric factor (R2).
  - `:179`: the "standard form" draw is inexact below 10⁻⁸ (C1).
- **N3.** `asis_q = "auto"` resolves to the spline cycle {10, 20, 40} (`:132, 330`). The published joint tables used the null space of D. Reproducing them needs the frozen copy, or `asis_q = "poly"` plus the old start and warm-up, which HEAD no longer offers.
- **N4.** A bracket narrower than 10⁻¹⁰ returns the current point. The probability is negligible; the paper states it (`appendix_pmala.tex:77`).
- **N5.** Nothing reports that δ has hit 10⁻⁸. A frozen level would show only as acceptance near 0 in the output.

## 4. What I verified as correct, and how

All by reading the code against a hand derivation, unless a check is named.

**Joint target and sweep (J `:429–476`; G `:319–361`).**
- The box is `theta[, j-1]` (already written this sweep at `:472`) and `theta[, j+1]` (previous sweep), `:431–432`. It is fixed through level j's trend and interweaving moves. Because level j−1 was updated inside [θ_{j−2}, θ_j], lower ≤ upper always holds.
- Each level runs θ_j → z_j → λ_j → interweaving → σ_j. Each move is a conditional of 1{ordered}∏π_j, so the composition leaves the target invariant.

**Box P-MALA (J `:343–363`; kernel `:400–440`).**
- Proposal: θ* = T_B(θ) + √δ·L⁻ᵀξ with M = LLᵀ, so θ* ~ N(T_B(θ), δM⁻¹). M depends on (z, λ, σ) only.
- Ratio: log α = U(θ) − U(θ*) + {‖θ* − T_B(θ)‖²_M − ‖θ − T_B(θ*)‖²_M}/(2δ). The code has exactly this (`:358`, with `q_fwd`, `q_rev` from kernel `:428, 434`). The same M both ways, so the normalisers cancel.
- Outside the box: target density zero, rejected, reverse map skipped (`:356`; kernel `:430`). No truncation constant is needed, because the proposal is not truncated.
- Reverse map: same `A0`, same box, same `ctrl`, same rule (kernel `:412, 431`). T_B is a deterministic function of its input: cold-start ADMM with a fixed budget (`admm_tol = 0`), a feasibility test on that output (`:278`), otherwise the interior-point solve started from the clipped ADMM output (`:286`), with stopping rules that depend only on the iterates.
- The clip (`:288`) acts on the proposal mean only. The state is never clipped.
- Non-finite paths: a NaN map output passes the feasibility test, gives a NaN proposal, a NaN ratio, and a rejection (`:359`). The same pair is rejected in both directions, so the kernel stays reversible.

**Interior-point solver (kernel `:117–262`).** I re-derived the reduced Newton system from the six Newton equations: matrix Q + Dᵀ W_t D + W₃ + W₄ with W_t = 4W₁W₂/(W₁+W₂), right-hand side −r_θ − Dᵀc_t − W₃ρ₃ + W₄ρ₄, and the back-substitutions for Δt, Δy, Δs. They match the code line by line, and they match `appendix_pmala.tex:44–54` (start, thresholds, stall rule, 0.99 step, cubic centring). Its accuracy affects efficiency only.

**λ_j (J `:452–453`).** Gamma(a₀ + m, b₀ + ‖Dθ_j‖₁), with m = n − k − 1 from the factor λᵐ of the prior. The indicator involves Θ only, so it adds nothing.

**Interweaving in the box (J `:368–399`; I0 `:314–330`).**
- The map (λ, θ) → (eᵗλ, p + e⁻ᵗv) is a group. Its Jacobian is eᵗ·e^{−t(n−q)} for a projector of rank q.
- Coefficient of η: (a₀ + m − 1) + 1 − (n − q) = a₀ + q − k − 1. The code has this. For q = k + 1 it is a₀, as in J-pub and G.
- λ′‖Dθ(λ′)‖₁ = ‖λ′Dp + λDv‖₁. The code has this, and drops it correctly when Dp = 0.
- Interval: `asis_scale_domain` intersects, over i, the interval of s = λ/λ′ with endpoints (lower_i − p_i)/v_i and (upper_i − p_i)/v_i, starting from (0, ∞); it handles v_i = 0 and infinite bounds. η ∈ [log λ − log s_hi, log λ − log s_lo].
- The density is −∞ outside the interval, and the rebuilt trend is re-checked against the box (`:383–385`).
- If rounding puts the current point outside the interval, the current density is −∞ and the state is left unchanged (`:389`). That loses a move; it does not bias.
- The `moved` flag is a log entry only. It never feeds back into the chain.
- The slice sampler is Neal's stepping-out with the 30 steps split at random, then shrinkage.

**z_j (J `:204–218`).** Completing the square gives GIG(½, e²/(ω²σ), 1/{2τ(1−τ)σ}), so 1/z is inverse Gaussian with mean 1/{τ(1−τ)|e|} and shape 1/{2τ(1−τ)σ}. I checked the identity ψ²/ω² + 2 = 1/{2τ(1−τ)}. The stable root μ/(1 + w + √w·√(w+2)) equals the textbook root. Check B: the stable form never hit the clamp.

**σ_j (J `:246–250`).** IG(a_σ + 3n/2, b_σ + Σ{z_i + (y_i − θ_i − ψz_i)²/(2ω²z_i)}): the exponents n/2 and n are right.

**Warm-up, λ hold, σ guard (J `:435–439, 452, 463–464`).** All three act only for sweep ≤ burn-in: the warm step for sweep ≤ 200, the hold until sweep 200, the guard under `it <= gibbs_burn`. Interweaving starts at sweep 201. None touches a retained sweep.

**δ adaptation (J `:465–468`; I0 `:498–501`).** log δ ← log δ + t^{−0.6}{min(1, α) − 0.5}, clipped to [10⁻⁸, 100], for the whole run (`adapt_all = TRUE`). The paper says the same for both earlier versions and states that containment is assumed, not verified (`appendix_pmala.tex:171`). The gain at the retained sweeps is at most 0.004.

**I0 (`:409–522`).** Order θ → z → λ → interweaving → σ → δ. Same kernels as above without the box. With the published settings (`prior_scale = "none"`, `asis_q = "fixed"`, `block = 0`, `K = 1`, `lamjump` off) every conditional and move is exact, apart from what the paper states: z clipped to [10⁻⁸, 10⁴], residual floored at 10⁻¹⁰⁰, whole-run adaptation. The paper's description of this version (`appendix_pmala.tex:173–177`) matches the code.

**G against J-pub.** The only differences are:
- per-slot aggregation `agg_ar` (`:162–167`): Σ_i a_i(θ_{g_i} − r_i)²/2 = Σ_s A_s(θ_s − R_s)²/2 + a constant free of θ and λ, so the ratio and the slice density are unchanged;
- z and σ per child (`:340, 350`), with shape a_σ + 3N/2;
- the start from per-slot means (`:309–313`).

All three are correct. m = n − k − 1 with n the number of slots is right, because the prior is on the slot grid.

**Paper against J-pub.** Start θ_j = y + s_y{Φ⁻¹(τ_j) − median Φ⁻¹(τ)}1 with σ = 1, z = 1, λ = m; 300 ADMM iterations in the box; z, λ, σ drawn during the warm-up; floor 10⁻¹⁰; no σ reset; null-space interweaving with b₀ and no lower bound; cap 10⁸; banded Cholesky; no line draws; whole-run adaptation with target 0.5; 30,000/10,000 sweeps; b₀ = 10⁻² (VS), 10⁻³ (S). All match the frozen copy and its `config.R`. The published MSEs match `joint6_oct7_summary.csv` (for example 0.0188, 0.01317, 0.1240, 0.0940).

**Not verified.** The numbers quoted in the paper's exactness paragraph (`appendix_pmala.tex:194`), since I ran no suite. Containment of the adaptation. The older individual sampler of the extreme rows.

## 5. Proposed tests (for the Opus helpers)

| ID | What it runs | Pre-registered gate | Cost |
|---|---|---|---|
| T-J1 | Full `gibbs_joint_pmala` (J at HEAD, `asis_q = "poly"`, Gamma(1, b₀) with no floor, σ learned) at n = 8, k = 0, J = 2, τ = (0.3, 0.6), on E30 test b2's data, against E30's `ref_joint` reference with the floor removed. Statistics: θ means and sds, E‖Dθ_j‖₁, E λ_j, E σ_j, P(min gap < its reference median). Two arms: `adapt_all` TRUE and FALSE. | Correct: max \|z\| < 4. WRONG controls, each > 8, in a test copy: (a) box omitted in the interweaving step; (b) level 2's lower bound taken from the previous sweep; (c) coefficient of η set to a₀ + 1. | about 20 min, 4 cores |
| T-J2 | The same, with J-pub (`git show 7beb5d2:method/joint/…`). This is the published sweep, including the old start and z draw. | Same gate. | about 20 min |
| T-J3 | Exact identity on the compiled kernel: for 1,000 calls of `pmala_box_move` at n = 500 with sampler-like (a, λ), check q_fwd/δ against ξᵀξ. Repeat with σ inflated 100 and 10⁴ times. | Healthy states: \|q_fwd/δ − ξᵀξ\| ≤ 10⁻⁶·ξᵀξ. WRONG control (norms with c replaced by 1.01c): violated in every call. The inflated-σ states are reported, not gated; expect up to 2%. | under 1 min |
| T-J4 | Mixing of the published design at toy size: J-pub, n = 100, the six published levels, VS Normal, b₀ = 10⁻², 30,000/10,000, 4 chains with different seeds. Report per level: exit rate, δ, in-box acceptance, split-R̂ and bulk ESS of 10 θ coordinates. | E30 gate D1: split-R̂ ≤ 1.05 and ESS ≥ 400. I expect a FAIL; that confirms R1 at toy size. Positive control: the same levels fitted one at a time (J = 1) must give exit rate 0. | about 15 min, 4 cores |
| T-G1 | `Growth_Joint_checks.R` G3/G4 with `orig_file` pointed at J at `7beb5d2`. | Bitwise identity of θ, λ, σ and the final RNG state. Against J at HEAD the same check must fail. | a few minutes |
| T-Z | Already exists: `engineering/E13_Joint_b0/e13b_zdraw_test.R`. My check B reproduces its conclusion for the old formula. | none new | — |

T-J1 and T-J2 fill the one real gap in the existing suite: tests T2, T3 and T3b fix z and the box and test one level, and T4 checks only the ordering. No existing test compares a full multi-level sweep of the old joint sampler with an exact joint reference.

## Appendix A. The three checks I ran (R 4.6.1, one core, under a minute each)

**Check A (R2).** n = 500, k = 2. z ~ Exp(σ) clipped as in `draw_z`, a = 1/(ω²σz), M = diag(a) + cDᵀD. L̃ from the same banded Cholesky recurrence as `band_chol_try`. G = (S L̃⁻ᵀ)ᵀ(S L̃⁻ᵀ) with S = [diag(√a); √c D], which uses the exact factor of M.

| State | c | min a | ‖G − I‖₂ |
|---|---|---|---|
| τ = 0.5, λ = 500 | 4·10⁵ | 2.0 | 1.4·10⁻¹¹ |
| τ = 0.5, λ = 2,000 | 6·10⁶ | 1.9 | 2.0·10⁻¹⁰ |
| τ = 0.5, cap | 10⁸ | 1.7 | 1.3·10⁻⁹ |
| τ = 0.98, λ = 2,000 | 6·10⁶ | 1.5 | 1.5·10⁻¹⁰ |
| τ = 0.98, cap | 10⁸ | 1.7 | 1.9·10⁻⁹ |
| τ = 0.98, σ × 100, cap | 10⁸ | 1.2·10⁻⁴ | 3.0·10⁻⁶ |
| τ = 0.98, σ × 10⁴ | 6·10⁶ | 2.0·10⁻⁸ | 4.4·10⁻³ |
| τ = 0.98, σ × 10⁴, cap | 10⁸ | 1.8·10⁻⁸ | 2.0·10⁻² |

**Check B (C1).** For each |e| ∈ {10⁻⁴, …, 10⁻¹⁰}: 2·10⁶ draws of y = ν², the old and the stable root with the same y and the same uniform, then the clamp. Results in the C1 table. The stable form gave P(z on the clamp) = 0 in every row.

**Check C (R1).** A summary of `joint6_oct7_summary.csv` and `joint6_oct7_per_task_metrics.csv`; results quoted in R1.

## Addendum 1 (2026-12-07): HQ's question on R2

**Question (ED, for HQ).** Does J's Hastings ratio use the exact density of the noise actually drawn?

**Answer: no. The ED's reading is correct, and I re-classify the mismatch part of R2 as CORRECTNESS (finite precision; frozen, report only).** The stop on a failed factorisation stays ROBUSTNESS.

**The code.**
- Noise: `band_chol(Mc, "metric P")` then `band_solve_Lt(Mc, z)` (`method/joint/prox_box_metric.cpp:417`), so the draw is θ* = T_B(θ) + √δ·L̃⁻ᵀξ with the *computed* factor L̃. Its law is N(T_B(θ), δ(L̃L̃ᵀ)⁻¹).
- Norms: `pnorm2` (`:421–425`) returns Σ dᵢvᵢ² + c‖Dv‖², the quadratic form of the *assembled* P. `q_fwd` (`:428`) and `q_rev` (`:434`) both use it.
- So the ratio is the one for N(T, δP⁻¹), and the draw is from N(T, δ(L̃L̃ᵀ)⁻¹). The determinants still cancel, because the same L̃ serves both directions.
- One correction to the line numbers: in `method/individual/prox_admm_metric.cpp` the same pattern is in `pmala_move` at `:194` (factor) and `:200–204` (norms). Lines `:240–250` are `prox_admm_metric_conv` and `minv_sqrt_noise`; the latter is used only on the `mh = FALSE` path. I0 and G share the defect through these kernels.

**The error in one move.** With E = P − L̃L̃ᵀ and G = L̃⁻¹PL̃⁻ᵀ,

log α(code) − log α(exact for the draw) = ½ ξᵀ(G − I)ξ − (θ − T_B(θ*))ᵀ E (θ − T_B(θ*)) / (2δ).

The first term has mean ½ tr(G − I). The second is of the same order, because θ − T_B(θ*) is of the size of the noise. G − I is concentrated in a few directions (the null space of D, where P equals diag(a) alone), so the trace norm is the right measure, not n times the spectral norm.

**Size (Appendix A, check A: n = 500, k = 2).**

| State | ‖G − I‖₂ | Σ\|eig(G − I)\| | Error in log α per move, order |
|---|---|---|---|
| Normal, c below the cap (λ = 500 to 2,000) | 1.4·10⁻¹¹ to 2.0·10⁻¹⁰ | 2·10⁻¹⁰ to 1.7·10⁻⁹ | 10⁻¹⁰ to 10⁻⁹ |
| Normal, c at the cap 10⁸ | 1.3·10⁻⁹ to 1.9·10⁻⁹ | 1.0·10⁻⁸ to 1.1·10⁻⁸ | 10⁻⁸ |
| σ spike × 100, cap | 3.0·10⁻⁶ | 1.2·10⁻⁵ | 10⁻⁵ |
| σ spike × 10⁴ | 4.4·10⁻³ to 2.0·10⁻² | 6.0·10⁻³ to 3.6·10⁻² | 0.3% to 2% |

- **Normal states:** the ratio is wrong by about 10⁻⁸ or less per move. Even multiplied by an autocorrelation time of 10⁴ sweeps, the effect on the invariant law is far below the Monte Carlo error of any published number.
- **σ spikes:** up to a few per cent per move, for about 5 sweeps per event, with about 0.01 events per published joint run under the old z draw (C1). Beyond a/c ≈ 10⁻¹⁴ the factorisation fails and the run stops instead.
- **Verdict on published numbers:** unchanged. No table entry can move from this.

**Limits of this estimate.** Check A re-implements the kernel's banded recurrence in R; it did not call the compiled kernel, and a compiler that contracts to FMA can change the rounding. I measured the forward term's matrix and bounded the reverse term by the same order; I did not measure the reverse term. Proposed test T-J3 measures q_fwd/δ − ξᵀξ on the compiled kernel and would replace these figures with direct ones.

**Why the current samplers are not affected.** The harness sampler and E30 use one square-root factor for the noise and for both norms (`appendix_pmala.tex:130`, safeguard (ii)), so their ratio is exact for the draw whatever the factor's accuracy. For Writing: the paper's description of the earlier versions (`appendix_pmala.tex:171`) says M "is factorized by a banded Cholesky factorization" but not that the norms use the assembled M, so the exactness claim for those versions holds only up to the factor error above.
