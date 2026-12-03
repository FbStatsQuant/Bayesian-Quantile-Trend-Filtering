# E-T21 prototypes: code–method alignment register (P2, P3, P4)

Code–method alignment adviser, Engineering (OWNER_RULES E26 addendum). 2026-12-03. Not committed by the adviser; the ED head commits.

**How this was made.** Reading only. No R or Python was run and no job was submitted. The pilot summary lines were read from the
three run folders' `logs/` on NOTS (read-only). Every identity below was re-derived by hand from the code and compared with the
frozen T-11 text. No Astra check was spawned: every identity used is a displayed, PROVED item of T-11 (`prop:gibbs`, `tab:sampler`,
`sec:sigma`, `sec:algo`), and none needed a second derivation.

**Method sources.**
- `theory/T21_Natural_Prior/rounds/R1/merged.tex` and `rulings.md` (Theorem I; Λ0, Λ1, Λ3H; H2 rulings Q1, Q3, Q5).
- `hq/T21_menu/PLAN_FINAL.md` (D4 with the learned-σ clause; §3; §4b).
- `theory/T11_Random_Lambda/WRITEUP.tex` (`cor:A1`, `cor:A1L`, `prop:P12`, `prop:tlg`, `cor:A2P4`, `prop:gibbs`, `tab:sampler`, `sec:sigma`, `sec:algo`).

**Code read.**
- Shared sampler `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` (9f2476f) and `prox_admm_metric.cpp`. Line numbers below refer to these.
- P2: `engineering/E_T21_Audit/proto1/proto1_run.R`, `proto1_read.R`, `proto1_task.sh`; `engineering/E_T21_Proto/P2/`.
- P3: `engineering/E_T21_Proto/P3/` (patched sampler, runner, reader, tests, repro; b1dc6ea, a390efb).
- P4: `engineering/E_T21_Proto/P4/` (runner, reader, powered test 9, diagnostic; e030e37, 08bcd26, d2aba41).

## 0. Result

| Label | Count | Rows |
|---|---|---|
| **MISALIGNMENT** | **0** | none |
| **type 2** | **0** | none |
| **type 1** | 17 | R1–R17 |
| Open verification gates (not theorem–code differences) | 1 open, 1 closed | G1 (P4) open; G2 (P3) closed 12-03 (TD sign-off c711fcc) |

- **No bug was found.** In all three arms the coded prior is the ruled prior, with the ruled constants reaching the sampler, and every block of the retained sweep leaves the intended posterior invariant.
- **No type-2 gap.** P4 claims the headline rate only, so its fixed β = 1 needs no threshold. Learned σ on raw λ is the accepted type-1 gap.
- **Two gates need a decision before results are used as more than pilot evidence** (§2): P4 has no clean kernel test on record (G1), and P3's new code path has no Theory sign-off yet (G2).
- **Two conditions of an accepted type-1 gap are not yet discharged in writing** (R2): the data-free units convention for y, and the statement that κ is not unit-equivariant.
- **Heads-up on results (§4; not a verdict).** From the per-chain log lines, P2 and P3 look set to fail rule 1 in the VS n = 1000 cell (MSE ratio to G about 1.13 and 1.10), and P4's smoke chain is at 1.37. These are properties of the priors against a comparator whose rate was selected on VS. They are not sampler faults.

## 1. Register of theorem–code differences

All rows are **type 1**. "All" means P2, P3 and P4.

| id | Prior | Theorem statement (label) | Code | Difference | Justification and evidence |
|---|---|---|---|---|---|
| R1 | All | Theorem I (`cor:A1`(a), PROVED) fixes the scale σ₀. | Runners pass `a_sigma = .1, b_sigma = .1`, no `sigma_fixed`; Block 4 `draw_sigma` (l.270–274, call l.688–690). | σ is sampled, σ ~ IG(0.1, 0.1) independent of λ. | Accepted (PLAN_FINAL D4 learned-σ clause, §4b; rulings Q1). The bridge is `cor:A1L` under (M), stated for exactly this object: raw λ independent of σ, hard floor, floor-order window. The Gaussian design noise satisfies (M). No fixed-σ arm is run in these pilots, so the theorem's own object is not exercised here (pilot1's VAp was the last such run). |
| R2 | All | Theorem I and D4 state the prior on the unit-scale penalty σ₀λ; κ multiplies n^{r−1/2} for σ₀λ. | Floor and law on raw λ: `p4_floor` (l.489), `prior_scale = "none"` in all three runners; κ = 1e-4 passed. | Raw-λ coordinates. The default is not unit-equivariant. With σ learned the unit-scale floor is σκ, which moves with σ (σ̃ ≈ 0.133–0.139 in the logs). | Accepted as type 1 **on two conditions** (rulings Q5; D4): (1) the units of y are fixed by a stated, data-free convention; (2) the write-up says the default is not unit-equivariant. Code side: checked that neither the sampler nor any runner rescales y. **Open:** neither condition is written in the E26 README or the leads' logs. See the feedback. |
| R3 | All | The theorem is about the exact posterior (`sec:algo` D:mcmc, Q:run). | 30,000 sweeps, 10,000 burn-in, 4 chains (2 in Block B). | Finite MCMC. | Accepted. Reported through split-R̂ and ESS. δ is frozen after burn-in (`adapt_all = FALSE` passed by all three runners; l.694), so each retained kernel is exact in the sense of invariance. |
| R4 | All | The idealised sweep S1–S6 (`sec:algo`) has no warm-up device. | Warm MAP sweeps (l.637–641), λ hold (l.633, 673), σ guard (l.691–692), δ adaptation (l.694–697), data-based start `pilot_fit` (l.602–607), F8 guard at the end of warm-up (l.665). | Burn-in-only devices. | Each is gated on `it <= warm`, `it <= hold` or `it <= gibbs_burn` (hold = 200 ≤ burn). None acts on a retained sweep. The data-based start and `sigma0` affect only the start and the guard; they do not enter the stationary law. |
| R5 | All | E24 line rule; `sec:algo` S2 "fixed directions". | `line_q_rule` (l.485–487); set once at `it == gibbs_burn` from the median λ of the second half of burn-in (l.706–711); burn-in uses `line_q = 40`. | The number of line directions q is chosen from the chain's own burn-in history. | It is frozen before the first retained sweep, so the retained kernel is a fixed composition of invariant kernels (Theory ruling quoted at l.482–484). It changes mixing only. Log check: q = ⌈1.1·n·λ̃^{−1/3}⌉ reproduces the logged q (for example P2 S: λ̃ 5.2e5–5.8e5 gives 14). |
| R6 | All | `sec:algo` S5: ASIS "about a fixed subspace"; Q:inv "every retained sweep is one fixed kernel". | `asis_q = "fixed"`: the projector cycles over q ∈ {10, 20, 40}, one per sweep (l.586–587, 681). | The retained chain is a period-3 cycle of kernels, not one kernel. | Each kernel in the cycle leaves the same posterior invariant, so the cycle does too. A wording difference with the write-up; no effect on the target. |
| R7 | All | `prop:gibbs` full conditionals, unclipped (`sec:algo` D:num). | See the list under the table. | Numerical clipping and guards. | Accepted (D:num). Expected at floating-point level; nothing bounds it. No finished fit stopped on a non-finite state (every finished pilot task exits 0; the one exit 1 is the powered test's own verdict, G1). The σ-guard counts are in the result files, not in the log lines, so I did not check them. |
| R8 | All | Theorems are asymptotic, n ≥ n₀. | n = 1000, 4000. | n₀ of the proofs is far above the pilot n. | Accepted (AUDIT G-onset; `sec:algo` D:kappa). For P4 the window constant is large at the default: B₁ = 4^{−1/3}κ^{−1/3} + 1 ≈ 14.6 (`prop:v3`), so the floor-order window has prior mass about e^{−43} at n = 1000. This is a constant of the proof, not a failed hypothesis. |
| R9 | All | The theorem bounds a posterior tail of the trend loss. | Readers report MSE of the pooled posterior mean; coverage of pointwise 95% bands. | Different objects (`sec:algo` D:summary). | Accepted. Coverage is printed as "[exploratory]" in all three readers and enters no check. |
| R10 | All | One quantile level (`sec:algo` D:level). | τ = 0.5, individual sampler. | The joint (non-crossing) sampler is not covered or run. | Accepted (AUDIT G-τ). |
| R11 | All | Hard floor Λ3H at ℓ_n = κn^{r−1/2}. | Floor share = share of retained λ below 1.01ℓ_n (runners). | The floor never binds: floor share 0 in every finished task (ℓ_n = 3162 at n = 1000; λ̃ from 1.3e4 to 6.8e5). | Accepted (`sec:algo` D:kappa; AUDIT §3.1(c)). Λ3H holds formally. The consequence is that **the pilots do not exercise the floored code paths**; only the small-n kernel tests do (test 11 for P2, test 14 for P3, G1 for P4). |
| R12 | All | PLAN_FINAL §3: "well-mixed chains (split-R̂ ≤ 1.01)". | `init = theta_init` ("data"): every chain of a cell starts from the same θ₀, σ₀ and λ₀; only z₀ and the RNG stream differ (l.603–607, 622–623). | The chains are not started overdispersed, so between-chain R̂ has less power than the textbook rule assumes. Split halves still detect drift. | Accepted as part of the pre-registered design (PROTOTYPE1_SPEC §2, "data-based start"). Listed so the reading "R̂ ≤ 1.01" is not over-read. A dispersed-start check is optional and would need its own quote. |
| R13 | All | PLAN_FINAL §3: accuracy "at least as good as the current Gamma arm". | Arm G in `proto1_run.R`: `hyper = "fixed"`, Gamma(1, 1e-3) on raw λ on both designs, same E-21 kernel as the test arms. | (a) The paper's S runs use b0 = 5e-4; G uses 1e-3 on S. (b) G runs the E-21 kernel (cap fix, line rule, δ frozen), not the published one. (c) b0 = 1e-3 is the value the paper selected on VS. | Documented in PROTOTYPE1_SPEC §2 ("About the G arm") and frozen with the rule by HQ on 12-03. I found no separate HQ line that confirms (a); the ED head should confirm it. (c) matters for reading rule 1 on VS: the comparator's rate was chosen on that design, the test priors' constants were not. |
| R14 | All | PLAN_FINAL §3: "at least as good", "adequate ESS". | Readers: `MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400`. | The frozen rule adds a 5% MSE margin and sets "adequate" to pooled ESS ≥ 400 on U, log-likelihood, λ and the θ 5th percentile. | Pre-registered and frozen by HQ (12-03). All three readers implement exactly this rule (§3, item 9). |
| R15 | P4 | `tab:sampler` row P4: the λ conditional is drawn by "one more univariate slice draw, or adaptive rejection (exact)". | `p4_lambda_step` (l.506–512): independence Metropolis–Hastings from Gamma(m − v/r, U) on [ℓ_n, ∞), accept with w(λ′)/w(λ), w = exp(−βnλ^{−1/r}). | An exact-invariance MH step, not an exact draw. | The proposal is the target without w, so the Hastings ratio is exactly w(λ′)/w(λ); the step leaves the conditional invariant and needs no tuning (re-derived; agrees with P4_TEST9_NOTE). Cost is mixing only: λ-MH acceptance 0.79 in the smoke chain, λ ESS 759 per 20,000. ENG_THEORY_PLAN asks for ARS only below 20% acceptance. |
| R16 | P4 | Ruled defaults: v = 1, β = 1, κ = 1e-4 on raw λ (rulings Q1, Q5; `prop:v3` default s_K = b_K = 1). | Sampler defaults for `hyper = "p4"`: κ = 1e-2, β = log n (l.565–566). Also, `hyper = "p4"` is not refused under `prior_scale = "sigma"` (l.561), which would be a model with no theorem. | The code defaults are not the ruled defaults. | No effect on the pilot: `proto_p4_run.R` passes `p4v = 1, p4kappa = 1e-4, p4beta = 1, prior_scale = "none"` and asserts the floor and β that reached the sampler (its l.59, 62). A latent hazard for any other caller; fix when P4 is merged into the shared sampler. |
| R17 | P3 | Rulings §4.4 Q3 note for Engineering: "at the pilot sizes ℓ_n < β". `prop:tlg`(b): the window bound holds once ℓ_n ≥ β. | Runner: β = 1000, κ = 1e-4, n = 1000 and 4000. | At the E26 sizes ℓ_n = 3162 and 1.01e5, both ≥ β = 1000. The note describes the earlier n = 250 pilots, not these. | In the theory's favour: the β-free window bound of `prop:tlg`(b) applies at both pilot sizes. Listed so that the rulings' remark is not carried over to these runs. |

**R7, the numerical devices found (all in code paths the three arms use).**
- `draw_z` (l.235–240): z clipped to [1e-8, 1e4]; |y − θ| floored at 1e-100.
- `rtgamma_lower` (l.499–501): a rounding miss is nudged to ℓ(1 + 1e-12) while log S(ℓ) > −700, and stops otherwise.
- `pmala_step` (l.307): a non-finite log acceptance ratio is treated as a rejection.
- `asis_step` (l.340): if the slice interval shrinks below 1e-10 the current λ is kept. `exp(log λ)` at the floor can round one ulp below ℓ_n; the next λ draw does not depend on it.
- `line_core` (cpp l.430, 440, 444): a segment with |slope × width| < 1e-12 is treated as flat; a zero-mass segment is never returned.
- `line_basis` (l.478–479): the polynomial columns' D·u is set to exact zero.
- WRITEUP D:num also mentions "small numerical floors in the scale draw". `draw_sigma` at 9f2476f has none.

## 2. Open verification gates (not theorem–code differences)

These are about evidence that the code samples the stated posterior (`sec:algo` Q:test). They are not known defects.

| id | Prior | Status | What is missing | Proposed gate |
|---|---|---|---|---|
| G1 | P4 | WRITEUP Q:test: P4's test is **not signed off** and "P4 stays gated". The powered replacement (job 3051491) has recorded verdict **FAILED** (2 of 42 checks; ED head, 12-03), diagnosed in job 3051575 as test-design artefacts. | (a) A clean pass of a v2 test. (b) A **sampler-level** test of `gibbs_pmala_aug(hyper = "p4")` on raw λ with σ learned: test 9(c) is a hand-rolled sweep at fixed (z, σ), and its WRONG control covers only the MH weight, not the floored P4 ASIS term. P2 has test 11(c) and P3 has test 14(c); P4 has no counterpart. (c) Theory's sign-off. | P4 pilot numbers are pilot evidence only until (a)–(c). My reading: the kernel and its wiring are exact (§3, items 4, 6, 7), and the 12 correct-kernel checks at the pilot's settings (β = 1, κ = 1e-4) all pass with the WRONG control failing in the 9 powered ones. |
| G2 | P3 | Test 14 passes on the patched copy with every WRONG control failing where the floor binds (job 3051497); the repro check shows the other four `hyper` values bit-identical to 9f2476f (job 3051498); the ED head approved the diff. | Theory's Q:test sign-offs cover the P1/P2 floor and the unfloored b block separately. The combination `hyper = "p3"` is new code and has no Theory sign-off. | Route test 14's log to Theory for sign-off before P3 results are quoted as a kernel-tested arm. I found nothing wrong in the diff (§3, item 5). **CLOSED 12-03:** TD head SIGNED OFF at statement level (`theory/T21_Natural_Prior/SIGNOFFS.md`, c711fcc). b \| λ, λ \| b, θ at the current b, conditional ASIS and the joint floor all checked against prop:tlg(b); defaults as ruled. TD's note (not a gap): the window bound needs ℓ_n ≥ β, i.e. n ≳ 631 at κ = 1e-4, k = 2; it holds at n = 1000 and 4000. |

## 3. Checked and found aligned

**Priors and constants (the values that reach the sampler, not the code defaults).**
1. **P2** (`prop:P12`): `hyper = "p2"`, `a0 = 1`, `b0 = 1` so the rate is `b0·n^{−(order+1)}` = n^{−3} (l.570); `floor_kappa = 1e-4` passed and asserted equal to the default; ℓ_n = κ·n^{order+0.5} (l.489, 568); `prior_scale = "none"` enforced for floored priors (l.562).
2. **P3** (`prop:tlg`(b), `tab:sampler` row P3): `hyper = "p3"`, `a0 = 1`, `h_alpha = 1`, `h_beta = 1000`, `floor_kappa = 1e-4`. The floor is on the joint law: b | λ ~ Gamma(a + α, β + λ) unchanged (patched l.696, `draw_b_hyper`), λ | b, θ ~ Gamma(a + m, b + U) on [ℓ_n, ∞) at the current b (patched l.686). The `b0 = 1e-3` argument is only b's starting value (patched l.579). The runner refuses an unpatched sampler and asserts `fit$hyper == "p3"` and κ.
3. **P4** (`prop:v3`, `tab:sampler` row P4): K = nλ^{−1/r} ~ Gamma(v, β) capped at K(ℓ_n) is the density λ^{−v/r−1}exp(−βnλ^{−1/r}) on λ ≥ ℓ_n (re-derived; l.488–491). Runner passes v = 1, β = 1, κ = 1e-4 and asserts them. `a0`, `b0` are inert under P4 (ASIS uses `lprior`; the λ step does not use b). Headline rate only: no faster-row claim appears in the P4 folder.

**Invariance of each update.**
4. **λ draw.** `rtgamma_lower` is exact in both branches: the tangent envelope at ℓ (acceptance ≤ 1 by concavity of log; rate s > 0 exactly when ℓ is past the mode) and inversion of the log upper tail. P4's step is R15.
5. **P3 conditionals.** Given b, the joint-floored law is λ^{a−1}e^{−bλ} on [ℓ_n, ∞): the truncated Gamma of the code. Given λ, it is b^{a+α−1}e^{−b(β+λ)}: no 1/Q(a, bℓ) factor, which is what "floor on the joint law" means. Test 14's reference (truncated Beta for λ/(β + λ); IS weight (b + U)^{−(a+m)}Q(a + m, (b + U)ℓ)) matches this law, and its third WRONG control is exactly the "truncate λ | b" law.
6. **ASIS** (`asis_step`, l.325–343). With θ(λ′) = p + (λ/λ′)v the log density in η is π_η(η) + (q − k − 1)η − ‖e^η Dp + λDv‖₁ − Σa(θ(η) − r)²/2 (re-derived from the group move's Jacobian e^{t}·e^{−t(n−q)}; equals `prop:gibbs` and `tab:sampler` remark (iv)). Prior terms: P2 a₀η − b₀n^{−r}e^η; P3 a η − b e^η with b held (the conditional form of remark (iii)); P4 −(v/r)η − βne^{−η/r}. The floor enters as `eta_lo = log(p4ell)` in all three (l.683). The stepping-out limit is Neal's exact scheme.
7. **θ.** P-MALA: target U(θ | z) with a = 1/(t2 σ z), r = y − ψz; the metric depends only on (z, λ, σ); the square-root kernel uses one factor for the noise and both Hastings norms (cpp l.260–290); the ADMM map is deterministic (fixed iterations, cold start, `tol = 0`), so the correction is exact. Line draws: slopes and slope drops of the piecewise-linear log density re-derived (|u_i|/σ at e_i/u_i; 2λ|w_j| at −d_j/w_j); z is integrated out and redrawn immediately after (l.668–671); nothing between uses z. This is the order Q:inv requires.
8. **z and σ.** 1/z_i ~ InvGauss(1/(τ(1−τ)|e_i|), 1/(2τ(1−τ)σ)) re-derived from the GIG(½) kernel. σ | θ, z ~ IG(a_σ + 3n/2, b_σ + Σ[z_i + (y_i − θ_i − ψz_i)²/(2 t2 z_i)]); under `prior_scale = "none"` the code adds neither m nor λ‖Dθ‖₁ (l.689–690). Both equal `prop:gibbs`.

**Runners and readers.**
9. **The frozen rule.** All three readers compute: MSE of the mean of the per-chain posterior means (equal chain lengths, so the pooled posterior mean) ≤ 1.05 × G; BDA3 split-R̂ over 8 half-chains ≤ 1.01 for U, log-likelihood, λ, σ and the max over the 41 traced θ; pooled ESS (sum over chains) ≥ 400 for U, log-likelihood, λ and the θ 5th percentile; 4 chains in both arms and finite summaries. An NA check counts as a failure. Coverage, floor share, b (P3) and the λ-MH acceptance (P4) are printed and not judged.
10. **Same data, seeds and pairing.** The P3 and P4 grids are the proto1 grid's P2 rows (same cells, data seeds, chains); chain_seed = 30001 + 10·cell + 100000·chain in all three; the same generator file from each lead's checksummed snapshot; G is read from lead P2's folder by file-name pattern. The P4 reader also asserts identical truth and reports unpaired seeds.
11. **Sampler identity.** P2 and P4 run the unmodified 9f2476f sampler (checksums in their logs). P3 runs the patched copy; its diff against 9f2476f is the `hyper = "p3"` wiring plus test 14, and nothing else.
12. **Start inside the support.** P2, P3: λ₀ = max(m, 1.01ℓ_n) (l.623; patched l.632). P4: λ₀ = max(m, ℓ_n), on the boundary and in the support, with the F8 guard at the start and at the end of warm-up (l.622, 665).

## 4. Results seen in the logs (heads-up only; no reader was run)

Per-chain MSE, Block A, n = 1000, data seed 1 (four chains unless stated):

| Cell | G | P2 (ratio) | P3 (ratio) | P4 (ratio) |
|---|---|---|---|---|
| VS | 0.00299–0.00303 | 0.00332–0.00343 (≈ 1.13) | 0.00327–0.00331 (≈ 1.10) | 0.00411, one chain (≈ 1.37) |
| S | 0.00237–0.00240 | 0.00121–0.00123 (≈ 0.51) | 0.00131–0.00134 (≈ 0.56) | not finished |

- The chains agree closely within each arm, so the pooled ratios will be close to these. **P2 and P3 are likely to fail rule 1 in the VS n = 1000 cell.** P2's Block B ratios on VS are about 1.02 (seed 2) and 1.04 (seed 3); P3's are 1.03 and 1.04.
- The pattern is the prior's, not the kernel's: P2, P3 and P4 put λ̃ at 1.4e4, 1.4e4 and 2.1e4 on VS against G's 1.0e4. G's rate 1e-3 charges about 10 nats at λ = 1e4. P2 and P3 charge almost nothing there, and P4 rewards a larger λ: βK falls by about 10 nats from λ = 1e4 to 2e4 (R13(c)).
- The n = 4000 tasks had not finished when the logs were read.

## 5. Independent check

None spawned. Had a derivation in §3 disagreed with T-11, or had the P3 joint-floor argument rested on something not displayed in `tab:sampler`, one Astra check would have been used.
