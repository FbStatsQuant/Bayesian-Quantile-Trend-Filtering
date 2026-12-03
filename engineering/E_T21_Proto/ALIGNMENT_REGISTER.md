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

**Second pass (v2, 2026-12-03, same rules).** Scope: P2, P3 and P4 only; the soft-floor prototypes have their own reviewer and register. Read since v1:
- P4's gate tests `p4_test9_v2.R` and `p4_sampler_test.R` (7441a3e), their log (job 3051687) and the lead's record (ca271c1);
- Theory's sign-offs in `theory/T21_Natural_Prior/SIGNOFFS.md` (G2 c711fcc, G1 0743d44);
- the HQ rulings in `README.md` (bd0b7c8);
- the leads' code changes: `P2/proto1g5_run.R`, `P2/proto1_read_p2.R`, the P3 and P4 reader additions, the P4 runner's `PRIOR_SCALE`;
- the finished pilot log lines (all P3 and P4 fits; P2 with 55 of 60 result files).

Changes in v2: G1 closed with its review (§2); rows R2, R5, R12, R13, R14, R16 and R17 updated; §3 items 13–15 added; §4 rewritten on the finished runs. No row was added or relabelled.

**Third pass (v3, 2026-12-03).** Role clarified by Felipe through HQ: the reviewers advise, and the leads own their priors and decide. §6 lists the suggestions for P2, P3 and P4, each labelled "alignment" (with its type) or "improvement (advisory)", with file, function, change and expected gain. Nothing else changed.

**Fourth pass (v4, 2026-12-03): reconciliation with Astra-H.** Read: `ALIGNMENT_REVIEW_ASTRA.md` (a42a2a8) and the leads' reader fixes (9d15e3e, 0c18cf6, af169ab, 3da7fed). §7 goes through H01–H27 row by row. Ten rows are folded in as R18–R27. Three of my earlier statements are corrected in place and marked "v4": the §0 summary, R7 with §3 item 7 (the line draw), and the G1 review (the two test references).

## 0. Result

| Label | Count | Rows |
|---|---|---|
| **MISALIGNMENT** | **5** (2 open, 3 fixed) | **Open:** R18 (H01, `line_core`, all arms; latent, no effect on v1 by the bound in §7), R19 (H02, P3 test 14(b,c) reference; a validation test, not the sampler). **Fixed by the leads:** R21 (H06), R22 (H07), R23 (H09), all in the readers. Added in v4 from the Astra-H review; none was found in my passes 1–3. |
| **type 2** | **0** | none |
| **type 1** | 22 | R1–R17; from v4: R20 (H03), R24 (H08), R25 (H10), R26 (H11), R27 (H12) |
| Verification gates (not theorem–code differences) | 0 open, 2 closed | G1 (P4) closed 12-03 (tests 7441a3e/ca271c1; TD sign-off 0743d44); G2 (P3) closed 12-03 (TD sign-off c711fcc) |

- **v4 correction to the next bullet.** "No bug was found" described my passes 1–3. The Astra-H review found a real numerical defect in the shared line-draw kernel (R18) and defects in two test references and in the readers. §7 reconciles them. What still holds: the coded priors, their constants and every update's target are the ruled ones.
- **No bug was found (passes 1–3; superseded in part by v4).** In all three arms the coded prior is the ruled prior, with the ruled constants reaching the sampler, and every block of the retained sweep leaves the intended posterior invariant.
- **No type-2 gap.** P4 claims the headline rate only, so its fixed β = 1 needs no threshold. Learned σ on raw λ is the accepted type-1 gap.
- **Both gates are closed** (§2). G1: the v2 kernel test and the sampler-level test are sound and cover what G1(a) and G1(b) asked for; Theory signed off. One residual is recorded there: the sampler-level tests of P3 and P4 run at k = 0 with the polynomial ASIS projector.
- **R2's two conditions are now written** in all three leads' logs. The paper's write-up still owes the same two sentences.
- **Merge precondition (HQ, P8; R16).** Before a prior `hyper` is merged into the shared sampler, the code defaults must equal the ruled values. Five items differ today; the checklist is under the table in §1.
- **Heads-up on results (§4; not a verdict; no reader was run by me).**
  - VS n = 1000: all three test arms are above 1.05 × G on MSE (about 1.13, 1.10, 1.38).
  - VS n = 4000: all three beat G on MSE (about 0.65), but their pooled λ ESS is about 270–300, below the 400 of rule 3, and the burn-in median of λ is 1.5–1.8 times the retained median in all 12 chains.
  - S, both sizes: all three are far below G on MSE (0.25–0.56).
  - These are properties of the priors and of the kernel's known slow λ mixing at large λ. They are not sampler faults.

## 1. Register of theorem–code differences

All rows are **type 1**. "All" means P2, P3 and P4.

| id | Prior | Theorem statement (label) | Code | Difference | Justification and evidence |
|---|---|---|---|---|---|
| R1 | All | Theorem I (`cor:A1`(a), PROVED) fixes the scale σ₀. | Runners pass `a_sigma = .1, b_sigma = .1`, no `sigma_fixed`; Block 4 `draw_sigma` (l.270–274, call l.688–690). | σ is sampled, σ ~ IG(0.1, 0.1) independent of λ. | Accepted (PLAN_FINAL D4 learned-σ clause, §4b; rulings Q1). The bridge is `cor:A1L` under (M), stated for exactly this object: raw λ independent of σ, hard floor, floor-order window. The Gaussian design noise satisfies (M). No fixed-σ arm is run in these pilots, so the theorem's own object is not exercised here (pilot1's VAp was the last such run). |
| R2 | All | Theorem I and D4 state the prior on the unit-scale penalty σ₀λ; κ multiplies n^{r−1/2} for σ₀λ. | Floor and law on raw λ: `p4_floor` (l.489), `prior_scale = "none"` in all three runners; κ = 1e-4 passed. | Raw-λ coordinates. The default is not unit-equivariant. With σ learned the unit-scale floor is σκ, which moves with σ (σ̃ ≈ 0.133–0.139 in the logs). | Accepted as type 1 **on two conditions** (rulings Q5; D4): (1) the units of y are fixed by a stated, data-free convention; (2) the write-up says the default is not unit-equivariant. Code side: checked that neither the sampler nor any runner rescales y. **v2: discharged at prototype level.** Both statements are now in `P2/LOG.md` (645fb5e), `P3/LOG.md` (8611c25) and `P4/LOG.md` (7441a3e). The paper's write-up still owes them. |
| R3 | All | The theorem is about the exact posterior (`sec:algo` D:mcmc, Q:run). | 30,000 sweeps, 10,000 burn-in, 4 chains (2 in Block B). | Finite MCMC. | Accepted. Reported through split-R̂ and ESS. δ is frozen after burn-in (`adapt_all = FALSE` passed by all three runners; l.694), so each retained kernel is exact in the sense of invariance. |
| R4 | All | The idealised sweep S1–S6 (`sec:algo`) has no warm-up device. | Warm MAP sweeps (l.637–641), λ hold (l.633, 673), σ guard (l.691–692), δ adaptation (l.694–697), data-based start `pilot_fit` (l.602–607), F8 guard at the end of warm-up (l.665). | Burn-in-only devices. | Each is gated on `it <= warm`, `it <= hold` or `it <= gibbs_burn` (hold = 200 ≤ burn). None acts on a retained sweep. The data-based start and `sigma0` affect only the start and the guard; they do not enter the stationary law. |
| R5 | All | E24 line rule; `sec:algo` S2 "fixed directions". | `line_q_rule` (l.485–487); set once at `it == gibbs_burn` from the median λ of the second half of burn-in (l.706–711); burn-in uses `line_q = 40`. | The number of line directions q is chosen from the chain's own burn-in history. | It is frozen before the first retained sweep, so the retained kernel is a fixed composition of invariant kernels (Theory ruling quoted at l.482–484). It changes mixing only. Log check: q = ⌈1.1·n·λ̃^{−1/3}⌉ reproduces the logged q (for example P2 S: λ̃ 5.2e5–5.8e5 gives 14). **v2:** in the VS n = 4000 cell the window was not stationary. The burn-in median of λ is 1.5–1.8 times the retained median in all 12 test-arm chains, so q was frozen at 45–51 where the retained λ̃ gives about 52–60. This costs mixing, not exactness (§4). |
| R6 | All | `sec:algo` S5: ASIS "about a fixed subspace"; Q:inv "every retained sweep is one fixed kernel". | `asis_q = "fixed"`: the projector cycles over q ∈ {10, 20, 40}, one per sweep (l.586–587, 681). | The retained chain is a period-3 cycle of kernels, not one kernel. | Each kernel in the cycle leaves the same posterior invariant, so the cycle does too. A wording difference with the write-up; no effect on the target. |
| R7 | All | `prop:gibbs` full conditionals, unclipped (`sec:algo` D:num). | See the list under the table. | Numerical clipping and guards. | Accepted (D:num). Expected at floating-point level; nothing bounds it. No finished fit stopped on a non-finite state (every finished pilot task exits 0; the one exit 1 is the powered test's own verdict, G1). The σ-guard counts are in the result files, not in the log lines, so I did not check them. |
| R8 | All | Theorems are asymptotic, n ≥ n₀. | n = 1000, 4000. | n₀ of the proofs is far above the pilot n. | Accepted (AUDIT G-onset; `sec:algo` D:kappa). For P4 the window constant is large at the default: B₁ = 4^{−1/3}κ^{−1/3} + 1 ≈ 14.6 (`prop:v3`), so the floor-order window has prior mass about e^{−43} at n = 1000. This is a constant of the proof, not a failed hypothesis. |
| R9 | All | The theorem bounds a posterior tail of the trend loss. | Readers report MSE of the pooled posterior mean; coverage of pointwise 95% bands. | Different objects (`sec:algo` D:summary). | Accepted. Coverage is printed as "[exploratory]" in all three readers and enters no check. |
| R10 | All | One quantile level (`sec:algo` D:level). | τ = 0.5, individual sampler. | The joint (non-crossing) sampler is not covered or run. | Accepted (AUDIT G-τ). |
| R11 | All | Hard floor Λ3H at ℓ_n = κn^{r−1/2}. | Floor share = share of retained λ below 1.01ℓ_n (runners). | The floor never binds: floor share 0 in every finished task (ℓ_n = 3162 at n = 1000; λ̃ from 1.3e4 to 6.8e5). | Accepted (`sec:algo` D:kappa; AUDIT §3.1(c)). Λ3H holds formally. The consequence is that **the pilots do not exercise the floored code paths**; only the small-n kernel tests do (test 11 for P2, test 14 for P3, G1 for P4). |
| R12 | All | PLAN_FINAL §3: "well-mixed chains (split-R̂ ≤ 1.01)". | `init = theta_init` ("data"): every chain of a cell starts from the same θ₀, σ₀ and λ₀; only z₀ and the RNG stream differ (l.603–607, 622–623). | The chains are not started overdispersed, so between-chain R̂ has less power than the textbook rule assumes. Split halves still detect drift. | Accepted as part of the pre-registered design (PROTOTYPE1_SPEC §2, "data-based start"). Listed so the reading "R̂ ≤ 1.01" is not over-read. A dispersed-start check is optional and would need its own quote. **v2: HQ ruled (12-03)** that the next spec uses dispersed starts; the current pilots are not changed. The VS n = 4000 cell shows why it matters: all chains share one transient (R5). |
| R13 | All | PLAN_FINAL §3: accuracy "at least as good as the current Gamma arm". | Arm G in `proto1_run.R`: `hyper = "fixed"`, Gamma(1, 1e-3) on raw λ on both designs, same E-21 kernel as the test arms. | (a) The paper's S runs use b0 = 5e-4; G uses 1e-3 on S. (b) G runs the E-21 kernel (cap fix, line rule, δ frozen), not the published one. (c) b0 = 1e-3 is the value the paper selected on VS. | Documented in PROTOTYPE1_SPEC §2 ("About the G arm") and frozen with the rule by HQ on 12-03. I found no separate HQ line that confirms (a); the ED head should confirm it. (c) matters for reading rule 1 on VS: the comparator's rate was chosen on that design, the test priors' constants were not. **v2: HQ ruled (12-03).** The frozen comparator stays G = Gamma(1, 1e-3) on both designs; a secondary arm G5 = Gamma(1, 5e-4) runs on S, reported and not gating. Checked: `P2/proto1g5_run.R` differs from the frozen runner only in the task grid (the G rows with signal S, same cells, data seeds and chain seeds) and in `B0["G5"] = 5e-4`. |
| R14 | All | PLAN_FINAL §3: "at least as good", "adequate ESS". | Readers: `MSE_TOL <- 1.05; RHAT_MAX <- 1.01; ESS_MIN <- 400`. | The frozen rule adds a 5% MSE margin and sets "adequate" to pooled ESS ≥ 400 on U, log-likelihood, λ and the θ 5th percentile. | Pre-registered and frozen by HQ (12-03). All three readers implement exactly this rule (§3, item 9). **v2:** the P3 and P4 readers now also print the HQ spread lines and the G5 ratios. Checked: these are printed only; the verdict code still uses G, Block A, seed 1, with the same constants. The P2 reader copy has neither addition yet (feedback). |
| R15 | P4 | `tab:sampler` row P4: the λ conditional is drawn by "one more univariate slice draw, or adaptive rejection (exact)". | `p4_lambda_step` (l.506–512): independence Metropolis–Hastings from Gamma(m − v/r, U) on [ℓ_n, ∞), accept with w(λ′)/w(λ), w = exp(−βnλ^{−1/r}). | An exact-invariance MH step, not an exact draw. | The proposal is the target without w, so the Hastings ratio is exactly w(λ′)/w(λ); the step leaves the conditional invariant and needs no tuning (re-derived; agrees with P4_TEST9_NOTE). Cost is mixing only: λ-MH acceptance 0.79 in the smoke chain, λ ESS 759 per 20,000. ENG_THEORY_PLAN asks for ARS only below 20% acceptance. |
| R16 | P4 | Ruled defaults: v = 1, β = 1, κ = 1e-4 on raw λ (rulings Q1, Q5; `prop:v3` default s_K = b_K = 1). | Sampler defaults for `hyper = "p4"`: κ = 1e-2, β = log n (l.565–566). Also, `hyper = "p4"` is not refused under `prior_scale = "sigma"` (l.561), which would be a model with no theorem. | The code defaults are not the ruled defaults. | No effect on the pilot: `proto_p4_run.R` passes `p4v = 1, p4kappa = 1e-4, p4beta = 1, prior_scale = "none"` and asserts the floor and β that reached the sampler (its l.59, 62). A latent hazard for any other caller; fix when P4 is merged into the shared sampler. **v2: HQ decision (P8, 12-03), a merge precondition.** Before any prior `hyper` ("p2", "p3", "p4") is merged into the shared sampler, the code defaults must equal the ruled values, and "p4" must be refused under `prior_scale = "sigma"`. Until then every runner passes the ruled values explicitly and keeps the "none" assertion. The checklist is below the table. `proto_p4_run.R` now carries `PRIOR_SCALE <- "none"` with an assertion (7441a3e); the pilot itself ran the earlier runner, which passed "none" literally. |
| R17 | P3 | Rulings §4.4 Q3 note for Engineering: "at the pilot sizes ℓ_n < β". `prop:tlg`(b): the window bound holds once ℓ_n ≥ β. | Runner: β = 1000, κ = 1e-4, n = 1000 and 4000. | At the E26 sizes ℓ_n = 3162 and 1.01e5, both ≥ β = 1000. The note describes the earlier n = 250 pilots, not these. | In the theory's favour: the β-free window bound of `prop:tlg`(b) applies at both pilot sizes. Listed so that the rulings' remark is not carried over to these runs. **v2:** Theory concurs in its G2 sign-off: the bound holds from n ≈ 631 at κ = 1e-4, β = 1000. |

**R7, the numerical devices found (all in code paths the three arms use).**
- `draw_z` (l.235–240): z clipped to [1e-8, 1e4]; |y − θ| floored at 1e-100.
- `rtgamma_lower` (l.499–501): a rounding miss is nudged to ℓ(1 + 1e-12) while log S(ℓ) > −700, and stops otherwise.
- `pmala_step` (l.307): a non-finite log acceptance ratio is treated as a rejection.
- `asis_step` (l.340): if the slice interval shrinks below 1e-10 the current λ is kept. `exp(log λ)` at the floor can round one ulp below ℓ_n; the next λ draw does not depend on it.
- `line_core` (cpp l.430, 440, 444): a segment with |slope × width| < 1e-12 is treated as flat; a zero-mass segment is never returned. **v4:** the rising-segment mass at l.430 has a separate, avoidable cancellation. It is not a type-1 device; it is R18 (§7).
- `line_basis` (l.478–479): the polynomial columns' D·u is set to exact zero.
- WRITEUP D:num also mentions "small numerical floors in the scale draw". `draw_sigma` at 9f2476f has none.

**R16, the merge checklist: code defaults that differ from the ruled values** (HQ P8, 12-03). Line numbers are for the shared sampler at 9f2476f, with the P3 copy (`P3/sampler/Individual_Sampler_PMALA_Augmented_p3.R`, b1dc6ea) in brackets.

| # | Item | Ruled value | Code now | Where |
|---|---|---|---|---|
| M1 | `prior_scale`, the function default of `gibbs_pmala_aug` | "none" (raw λ) | "sigma" | l.538 [l.543]. The script-level setting is already "none": l.86 [l.91]. |
| M2 | `p4kappa`, the P4 floor constant | 1e-4 | 1e-2 when `NULL` | l.565 [l.574]; script-level `p4_kappa <- 1e-2`, l.93 [l.98], which the main block passes on. |
| M3 | `p4beta`, the P4 rate on K | 1 | log n when `NULL` | l.566 [l.575]; script-level `p4_beta <- NULL`, l.93 [l.98]. |
| M4 | `hyper = "p4"` under `prior_scale = "sigma"` | refused | accepted | The check at l.561–562 [l.570–571] constrains only `p4eff` and the floored Gamma priors. The refusal must leave `p4eff` reachable or retire it on purpose (M4 note below). |
| M5 | P2's rate constant `b0` | 1 (rate n^{−r}) | no P2 default | `a0` and `b0` are required arguments with no default. The script-level `b0 <- 1e-3`, l.89 [l.94], is G's value, and the main block would pass it to "p2", giving rate 1e-3·n^{−r}. `a0 <- 1` is right. |

Defaults that already equal the ruled values, for the same checklist:
- `floor_kappa = 1e-4`: l.542 [l.547].
- `p4v = 1`: l.542 [l.547]; script-level l.93 [l.98].
- P3's (α, β) = (1, 1000): `h_alpha = 1, h_beta = 1000`, l.541 [l.546]; script-level l.91 [l.96]. a is `a0` = 1. `hyper = "p3"` exists only in the P3 copy (its l.559, 568–569).

Notes for the merge:
- **M3 changes an older runner's arms.** `engineering/E21_Hier_Lambda/e21_run.R` runs its P4 arms without passing `p4beta` (its l.103), so it relies on the log n default. It passes `p4kappa` itself. Give it an explicit `p4beta` before the default changes, or its arms change silently.
- **M4 and `p4eff`.** `p4eff` (the P4 law on σλ) has no theorem (ENG_THEORY_PLAN). It requires `prior_scale = "sigma"` and has its own defaults (κ = 1e-6, l.565). HQ should say whether it stays.
- **Not prior values, so not in the table:** the kernel defaults of the function (`metric_sqrt = FALSE`, `line_q = 0`, `line_c = 0`, `asis = FALSE`, `init = "y"`, `warm = 0`) are not the pilots' settings either. Every runner passes its own.
- A third copy of the sampler now exists under `SF_RP/sampler/`. It carries the same lines (its l.93, 538, 565–566). It is outside this register's scope.

## 2. Verification gates (not theorem–code differences): both closed

These are about evidence that the code samples the stated posterior (`sec:algo` Q:test). They are not known defects. Both were closed on 12-03; the rows keep the v1 text with the closing note appended.

| id | Prior | Status | What is missing | Proposed gate |
|---|---|---|---|---|
| G1 | P4 | WRITEUP Q:test: P4's test is **not signed off** and "P4 stays gated". The powered replacement (job 3051491) has recorded verdict **FAILED** (2 of 42 checks; ED head, 12-03), diagnosed in job 3051575 as test-design artefacts. | (a) A clean pass of a v2 test. (b) A **sampler-level** test of `gibbs_pmala_aug(hyper = "p4")` on raw λ with σ learned: test 9(c) is a hand-rolled sweep at fixed (z, σ), and its WRONG control covers only the MH weight, not the floored P4 ASIS term. P2 has test 11(c) and P3 has test 14(c); P4 has no counterpart. (c) Theory's sign-off. | P4 pilot numbers are pilot evidence only until (a)–(c). My reading: the kernel and its wiring are exact (§3, items 4, 6, 7), and the 12 correct-kernel checks at the pilot's settings (β = 1, κ = 1e-4) all pass with the WRONG control failing in the 9 powered ones. **CLOSED 12-03:** (a) met and (b) met on my review below; (c) Theory signed off `hyper = "p4"` at statement level, headline rate only (`theory/T21_Natural_Prior/SIGNOFFS.md`, 0743d44). |
| G2 | P3 | Test 14 passes on the patched copy with every WRONG control failing where the floor binds (job 3051497); the repro check shows the other four `hyper` values bit-identical to 9f2476f (job 3051498); the ED head approved the diff. | Theory's Q:test sign-offs cover the P1/P2 floor and the unfloored b block separately. The combination `hyper = "p3"` is new code and has no Theory sign-off. | Route test 14's log to Theory for sign-off before P3 results are quoted as a kernel-tested arm. I found nothing wrong in the diff (§3, item 5). **CLOSED 12-03:** TD head SIGNED OFF at statement level (`theory/T21_Natural_Prior/SIGNOFFS.md`, c711fcc). b \| λ, λ \| b, θ at the current b, conditional ASIS and the joint floor all checked against prop:tlg(b); defaults as ruled. TD's note (not a gap): the window bound needs ℓ_n ≥ β, i.e. n ≳ 631 at κ = 1e-4, k = 2; it holds at n = 1000 and 4000. |

### G1 review (v2): the two P4 tests, job 3051687

**Verdict: G1(a) MET. G1(b) MET, with one residual that does not block.** Both scripts test the unmodified shared sampler loaded from the run snapshot. Their assertions were committed (7441a3e, 08:55 CT) before the job started (08:55:59 CT) and before the results commit (ca271c1).

**G1(a), `p4_test9_v2.R`: the λ kernel at fixed (m, U), n = 1000, r = 3. PASSED 21/21, 21/21, 18/18.**
- *Design.* The same seven rows and reference CDFs as v1, with fresh seeds. Only the statistics changed, as the diagnostic proposed:
  - the correct chain is judged by KS after thinning at ⌈2τ̂⌉ (at least 20), and by batch-means z for the mean and five quantile indicators;
  - the WRONG chain accepts every proposal, so its draws are iid and KS uses all 198,000 of them.
- *Sound.* The reference is the target itself on a fine grid (grid error ≤ 4e-9 in the diagnostic, far below KS resolution). The power index is the WRONG law's standardised shift, so "WRONG must fail" is asserted only where it can. The four pilot-setting rows (β = 1, κ = 1e-4) cover the floor binding and λ at the levels the pilot visits.
- *v4 qualification (H27).* The reference target calls the sampler's own `p4_logw`, so this test checks the acceptance wiring and the truncated draw, not the weight formula independently. The formula is checked independently only at r = 1 (test 9(c), and the hand-written weight of the sampler-level test) and by reading at r = 3. Writing the reference weight by hand in the script (`-be * n * exp(-e / r)`) removes the circularity.
- *One change I checked for effect.* v2 lowers the KS pass threshold from 1e-3 to 1e-4. It rescued nothing: the smallest correct-kernel p is 0.016 and the smallest rtgamma_lower p is 0.036, so the run also passes at v1's threshold. Every |z| is ≤ 2.45.
- *Covers what (a) asked:* a clean pass of the kernel test with the WRONG control failing in all 18 powered pairs.

**G1(b), `p4_sampler_test.R`: `gibbs_pmala_aug(hyper = "p4", prior_scale = "none")`, σ learned, against importance sampling. PASSED 3/3.**
- *Target, re-derived.* With z and σ integrated out, p(θ, η) ∝ (b_σ + Σρ_τ(y − θ))^{−(n + a_σ)} · exp{(m − v/r)η − Ue^η − βne^{−η/r}} on η ≥ log ℓ. This is the script's weight. E[σ | θ] = (b_σ + Σρ)/(n + a_σ − 1) is right.
- *Sound.*
  - The reference draws θ from a heavy-tailed t₃ and η from a truncated normal at the conditional mode. Its effective sample sizes are 59,753 and 139,383, and its standard errors enter every z.
  - Binding regime (ℓ at the unfloored posterior median, P = 0.50): every correct z ≤ 1.50 and min λ/ℓ = 1.0000.
  - Free regime: every z ≤ 2.34.
  - WRONG (ASIS unfloored): z from 21 to 72 and min λ/ℓ = 0.158. The floored P4 ASIS term is therefore exercised inside the real sweep.
- *Two choices I checked.*
  - v = 2.9 instead of the pilot's 1. The code uses v only through v/r (`p4_lprior_eta`, `p4_lambda_step`). **v4 correction (H03):** I wrote that the script's finite-variance claim was correct. It is not: the reference's second moment is infinite. The divergence comes only from ‖Dθ‖₁ below about e^{−144}, so it cannot affect a run of any feasible length (R20, §7), but the statement was wrong as mathematics.
  - There is no explicit WRONG control for the MH weight at this level. Test 9 v2 and test 9(c) carry it, and here βn/λ is of order 1 at the posterior, so a wrong weight would move E λ by far more than the 0.7% resolution of its z.
- *Covers what (b) asked:* the real sweep, σ learned, binding and free, with the unfloored-ASIS control.
- **Residual, recorded, not blocking.** The test runs at k = 0 (r = 1) with the polynomial ASIS projector. The pilot runs k = 2 with spline projectors q ∈ {10, 20, 40}. The same holds for P3's test 14(c). What covers the difference:
  - my reading of `asis_step` (§3, item 6);
  - test 9(a), which checks `p4_lprior_eta` at r = 3 against direct prior draws;
  - test 9 v2, which runs the λ kernel at r = 3;
  - for the spline projector with a floor, P2's test 13(c) (n = 7, k = 1, `asis_q = 4`).
  A P3 and a P4 row in the style of test 13(c) would give full parity with P2. I recommend adding them when the two priors are merged, inside `run_tests()`.

## 3. Checked and found aligned

**Priors and constants (the values that reach the sampler, not the code defaults).**
1. **P2** (`prop:P12`): `hyper = "p2"`, `a0 = 1`, `b0 = 1` so the rate is `b0·n^{−(order+1)}` = n^{−3} (l.570); `floor_kappa = 1e-4` passed and asserted equal to the default; ℓ_n = κ·n^{order+0.5} (l.489, 568); `prior_scale = "none"` enforced for floored priors (l.562).
2. **P3** (`prop:tlg`(b), `tab:sampler` row P3): `hyper = "p3"`, `a0 = 1`, `h_alpha = 1`, `h_beta = 1000`, `floor_kappa = 1e-4`. The floor is on the joint law: b | λ ~ Gamma(a + α, β + λ) unchanged (patched l.696, `draw_b_hyper`), λ | b, θ ~ Gamma(a + m, b + U) on [ℓ_n, ∞) at the current b (patched l.686). The `b0 = 1e-3` argument is only b's starting value (patched l.579). The runner refuses an unpatched sampler and asserts `fit$hyper == "p3"` and κ.
3. **P4** (`prop:v3`, `tab:sampler` row P4): K = nλ^{−1/r} ~ Gamma(v, β) capped at K(ℓ_n) is the density λ^{−v/r−1}exp(−βnλ^{−1/r}) on λ ≥ ℓ_n (re-derived; l.488–491). Runner passes v = 1, β = 1, κ = 1e-4 and asserts them. `a0`, `b0` are inert under P4 (ASIS uses `lprior`; the λ step does not use b). Headline rate only: no faster-row claim appears in the P4 folder.

**Invariance of each update.**
4. **λ draw.** `rtgamma_lower` is exact in both branches: the tangent envelope at ℓ (acceptance ≤ 1 by concavity of log; rate s > 0 exactly when ℓ is past the mode) and inversion of the log upper tail. P4's step is R15.
5. **P3 conditionals.** Given b, the joint-floored law is λ^{a−1}e^{−bλ} on [ℓ_n, ∞): the truncated Gamma of the code. Given λ, it is b^{a+α−1}e^{−b(β+λ)}: no 1/Q(a, bℓ) factor, which is what "floor on the joint law" means. Test 14's reference (truncated Beta for λ/(β + λ); IS weight (b + U)^{−(a+m)}Q(a + m, (b + U)ℓ)) matches this law, and its third WRONG control is exactly the "truncate λ | b" law.
6. **ASIS** (`asis_step`, l.325–343). With θ(λ′) = p + (λ/λ′)v the log density in η is π_η(η) + (q − k − 1)η − ‖e^η Dp + λDv‖₁ − Σa(θ(η) − r)²/2 (re-derived from the group move's Jacobian e^{t}·e^{−t(n−q)}; equals `prop:gibbs` and `tab:sampler` remark (iv)). Prior terms: P2 a₀η − b₀n^{−r}e^η; P3 a η − b e^η with b held (the conditional form of remark (iii)); P4 −(v/r)η − βne^{−η/r}. The floor enters as `eta_lo = log(p4ell)` in all three (l.683). The stepping-out limit is Neal's exact scheme.
7. **θ.** *(v4: the slopes, breakpoints and inversion below are right, but I did not check the floating-point evaluation of the segment masses. The rising-segment mass has the cancellation of R18.)* P-MALA: target U(θ | z) with a = 1/(t2 σ z), r = y − ψz; the metric depends only on (z, λ, σ); the square-root kernel uses one factor for the noise and both Hastings norms (cpp l.260–290); the ADMM map is deterministic (fixed iterations, cold start, `tol = 0`), so the correction is exact. Line draws: slopes and slope drops of the piecewise-linear log density re-derived (|u_i|/σ at e_i/u_i; 2λ|w_j| at −d_j/w_j); z is integrated out and redrawn immediately after (l.668–671); nothing between uses z. This is the order Q:inv requires.
8. **z and σ.** 1/z_i ~ InvGauss(1/(τ(1−τ)|e_i|), 1/(2τ(1−τ)σ)) re-derived from the GIG(½) kernel. σ | θ, z ~ IG(a_σ + 3n/2, b_σ + Σ[z_i + (y_i − θ_i − ψz_i)²/(2 t2 z_i)]); under `prior_scale = "none"` the code adds neither m nor λ‖Dθ‖₁ (l.689–690). Both equal `prop:gibbs`.

**Runners and readers.**
9. **The frozen rule.** All three readers compute: MSE of the mean of the per-chain posterior means (equal chain lengths, so the pooled posterior mean) ≤ 1.05 × G; BDA3 split-R̂ over 8 half-chains ≤ 1.01 for U, log-likelihood, λ, σ and the max over the 41 traced θ; pooled ESS (sum over chains) ≥ 400 for U, log-likelihood, λ and the θ 5th percentile; 4 chains in both arms and finite summaries. An NA check counts as a failure. Coverage, floor share, b (P3) and the λ-MH acceptance (P4) are printed and not judged.
10. **Same data, seeds and pairing.** The P3 and P4 grids are the proto1 grid's P2 rows (same cells, data seeds, chains); chain_seed = 30001 + 10·cell + 100000·chain in all three; the same generator file from each lead's checksummed snapshot; G is read from lead P2's folder by file-name pattern. The P4 reader also asserts identical truth and reports unpaired seeds.
11. **Sampler identity.** P2 and P4 run the unmodified 9f2476f sampler (checksums in their logs). P3 runs the patched copy; its diff against 9f2476f is the `hyper = "p3"` wiring plus test 14, and nothing else.
12. **Start inside the support.** P2, P3: λ₀ = max(m, 1.01ℓ_n) (l.623; patched l.632). P4: λ₀ = max(m, ℓ_n), on the boundary and in the support, with the F8 guard at the start and at the end of warm-up (l.622, 665).

**Added in v2.**

13. **G5 runner** (`P2/proto1g5_run.R`). Against the frozen runner it changes only the task grid and one constant: `hyper = "fixed"`, `b0 = 5e-4`, the S rows of the G grid with their cells, data seeds and chain seeds. The sampler call is otherwise the frozen one.
14. **Reader additions.** P3 and P4: the spread lines and the G5 ratios are printed after the verdict logic and do not enter it; both now assert identical truth across arms and note unpaired seeds. P2 (`proto1_read_p2.R`): the frozen reader plus the same cross-arm assertion; rule and constants unchanged.
15. **P4 runner** (7441a3e). The only change is `PRIOR_SCALE <- "none"` with an assertion, used in the sampler call. Nothing else moved.

## 4. Results seen in the logs (heads-up only; no reader was run)

v2, on the finished runs: all 24 P3 and all 24 P4 fits, and 55 of 60 P2-folder fits (one G chain at VS n = 4000 and the four G5 chains at n = 4000 were still running). Every finished fit exits 0. Numbers are **means of per-chain MSE** from the log lines; the readers' pooled values will be close, because the chains of an arm agree to within a few percent. Floor share is 0 in every test-arm fit.

| Cell | G | P2 / G | P3 / G | P4 / G |
|---|---|---|---|---|
| VS n = 1000, seed 1 | 0.00300 | 1.13 | 1.10 | 1.38 |
| VS n = 1000, seeds 2, 3 | 0.00654, 0.00398 | 1.02, 1.04 | 1.03, 1.04 | 1.13, 1.11 |
| VS n = 4000, seed 1 | 0.00215 (3 chains) | 0.65 | 0.66 | 0.65 |
| S n = 1000, seed 1 | 0.00239 | 0.51 | 0.56 | 0.45 |
| S n = 1000, seeds 2, 3 | 0.00510, 0.00287 | 0.11, 0.40 | 0.15, 0.43 | 0.10, 0.38 |
| S n = 4000, seed 1 | 0.00214 | 0.25 | 0.26 | 0.25 |

G5 on S at n = 1000 has MSE 0.00223, 0.00435 and 0.00242 for seeds 1–3, so the ratios against G5 are 7% to 18% higher than those against G and stay far below 1.

What this suggests for the frozen rule (the readers decide, not this table):
- **Rule 1 (MSE) at VS n = 1000: likely FAIL for all three test arms.** At n = 4000 on VS, and on S at both sizes, all three are well below G.
- **Rule 3 (ESS) at VS n = 4000: likely FAIL for all three test arms.** Pooled λ ESS is about 300 (P2), 270 (P3) and 278 (P4), against 400; pooled U ESS is about 410, 361 and 332. G has λ ESS near 800–1000 per chain there.
- **A shared transient at VS n = 4000.** In all 12 test-arm chains the burn-in median of λ (6.7e5–9.6e5) is 1.5–1.8 times the retained median (4.1e5–6.1e5). The chains start from the same state, so they share it. Expect split-R̂ on λ and U to be the check that decides this cell.
- So each test arm is likely to pass the two S cells and fail the two VS cells, for different reasons.


Why, as far as the logs show:
- **The pattern is the priors', not the kernel's.** At VS n = 1000 the test arms put λ̃ at 1.4e4, 1.4e4 and 2.1e4 against G's 1.0e4. G's rate 1e-3 charges about 10 nats at λ = 1e4. P2 and P3 charge almost nothing there, and P4 rewards a larger λ: βK falls by about 10 nats from λ = 1e4 to 2e4 (R13(c)).
- **The same rate works against G at n = 4000.** G's λ̃ stays near 4.6e4 on both designs, where its prior charges about 46 nats, while the test arms sit at 4e5–6e5 on VS and 2e7–3e7 on S. From n = 1000 to 4000 G's MSE falls by 10% (S) and 28% (VS); the test arms' MSE falls by 51–66%.
- **The slow λ mixing at VS n = 4000 is the kernel's known behaviour at large λ** (WRITEUP Q:run), made visible because the test priors allow λ ten times larger than G does. It is a finite-run matter (R3), not an invariance fault.

## 5. Independent check

None spawned. Had a derivation in §3 disagreed with T-11, or had the P3 joint-floor argument rested on something not displayed in `tab:sampler`, one Astra check would have been used. HQ has since added a separate Astra reviewer, blind to this register (`ALIGNMENT_REVIEW_ASTRA.md`); I have not read or edited that file, and the two are to be reconciled on the ED head's call.

## 6. Advisory suggestions (v3, 2026-12-03)

The adviser advises; the leads own their priors and decide. Each lead records what it adopts, and why, in its LOG. Nothing here is mandatory: this register has no MISALIGNMENT and no type-2 item. "Gain" says what the change should buy; where it is a hypothesis it says so. None of these changes the frozen rule or the current pilots unless a lead and the ED head decide so.

**Alignment items (all type 1).**

| id | Owner | File, function | Change | Expected gain |
|---|---|---|---|---|
| A1 | ED head, at merge | Shared sampler, `gibbs_pmala_aug` signature and l.561–566; script settings l.89, 93 | Apply M1–M5 (§1 checklist). Give `e21_run.R` an explicit `p4beta` first. | The code defaults equal the ruled values (R16; HQ precondition). |
| A2 | ED head, at merge | Shared sampler, new `test_ruled_defaults()` in `run_tests()` | Assert `formals(gibbs_pmala_aug)` against the ruled values, and assert that `hyper = "p4"` with `prior_scale = "sigma"` stops. | M1–M5 cannot regress silently (R16). |
| A3 | P2 | `P2/proto1_read_p2.R` | Add the HQ spread lines and the G5 ratios, printed after the verdict as in the P3 and P4 readers. A working-tree edit of this file is in progress. | All three readings have the format HQ ruled (R14). |
| A4 | P2, P3, P4 | Each runner, the `res` list; each reader, the cross-arm check | Store `y` in the result file and assert `identical(y)` across arms. Today the readers compare `truth`, which is the same for every noise draw. | The "same data" claim is checked on the data itself (§3, item 10). |

**Improvements (advisory).**

| id | Owner | File, function | Change | Expected gain |
|---|---|---|---|---|
| I1 | P2, P3, P4 | Each runner, the `res` list | Save a thinned burn-in trace, `lambda_burn = fit$lambda[seq(1, 10000, by = 10)]`, and the ratio `line_lambda_tilde / median(lam)`. Readers print the ratio. | **Mixing diagnosis at no compute cost.** The VS n = 4000 transient (ratio 1.5–1.8 in all 12 chains) was visible only by comparing two log fields by hand. A ratio outside about [0.8, 1.25] flags a cell before the reader is run. |
| I2 | SF-G spec owner and ED head, next spec | Each runner, the `gibbs_pmala_aug` call | Dispersed starts through the existing argument: `lambda_init = c(1.01, 10, 100, 1000)[chain + 1] * ell_n`. λ is held there for the 200 warm sweeps, so θ₀ differs too. | Split-R̂ becomes a between-chain check (R12; HQ ruled it for the next spec). The values are data-free multiples of the floor. |
| I3 | P2, P3, P4 | Each runner, `gibbs_burn` at n = 4000 | Next spec: raise burn-in at n = 4000 (for example 20,000), or keep 10,000 and let I1's ratio decide a rerun. | Removes the shared transient from the retained draws at VS n = 4000. It also sets q from a stationary window (R5): 52–60 lines instead of 45–51. |
| I4 | One lead, as a 2-chain side pilot through HQ | Runner only: `asis_q = c(25, 50, 100)` in place of `"fixed"` (= 10, 20, 40), VS n = 4000 | Test an ASIS grid that brackets the effective dimension K(λ̃) ≈ 50 of that cell. `asis_q` already accepts a numeric grid. | **Hypothesis, not a result.** λ ESS at VS n = 4000 is 43–102 per chain for the test arms against about 880 per chain for G. The fixed grid was calibrated at smaller n and all its q are below K there. Against the hypothesis: G mixes well with the same grid at K ≈ 110, probably because its prior pins λ, so the grid may not be the bottleneck. About 2 core-h would settle it. If λ ESS moves, tie the grid to K(λ̃) at the end of burn-in, as the line rule does. |
| I5 | P4, at merge | Shared sampler, Block 3 under P4 (l.674) | Repeat `p4_lambda_step` 3–5 times per sweep. Each step is O(1) at fixed ‖Dθ‖₁. | The λ block becomes nearly an exact draw, as P2's and P3's is. Small: the acceptance is already 0.79–0.96, and λ mixing is limited by the θ–λ coupling, not by this step. A composition of invariant kernels, so exactness is unchanged. |
| I6 | P3, P4, at merge | Shared sampler, `run_tests()` | Add a P3 and a P4 row in the style of test 13(c): n = 7, k = 1, `asis_q = 4`, floor at the posterior median, against importance sampling. Fold `p4_test9_v2.R` and `p4_sampler_test.R` into the suite. | Sampler-level coverage at r ≠ 1 with a spline projector, which only P2 has today (§2, residual). |
| I7 | ED head, at merge | Shared sampler, `asis_step` (l.341) | With a finite `eta_lo`, return `max(exp(eta1), exp(eta_lo))`. | A stored λ can no longer sit one ulp below ℓ_n, so `min(lambda) >= ell` assertions cannot fail on rounding (R7). |
| I8 | ED head, at merge | Shared sampler: the variable `p4ell`; the output `prior_rate`; the comment at l.90; the P4 start at l.622 | Rename `p4ell` to a neutral floor name; return `prior_rate = NA` under P4, where b is inert; list all `hyper` values in the comment; start P4 at 1.01ℓ_n like P2 and P3. | Clarity. Today the P4 result files carry `b0 = 1e-3` and `prior_rate = 1e-3` for a parameter the prior does not use. |
| I9 | ED head | `P2/`, `P3/`, `P4/` runners and readers | One parameterised runner with an arm table (as `e21_run.R` has) and one reader with ARM and comparator arguments (P4's reader is already that). | Stops drift. There are four runner copies and three reader copies, and they have already diverged: P2's reader lacks lines the other two print (A3). |
| I10 | SF-G spec owner and ED head, next spec | Readers, `rhat()` | Compute split-R̂ and ESS for λ on log λ, and add the rank-normalised split-R̂. Keep the BDA3 value alongside. | λ is right-skewed and spans decades between cells, so the plain R̂ is driven by a few large draws. This changes a judged statistic, so it belongs in the next pre-registered rule, not in the current reading. |

Not suggested: any change to a ruled constant in response to the VS n = 1000 ratios or to P4's over-smoothing. Those are the priors as ruled; a different constant goes through HQ and Theory.

## 7. Reconciliation with Astra-H (v4, 2026-12-03)

Source: `ALIGNMENT_REVIEW_ASTRA.md` (a42a2a8), H01–H27. For each row: **agree** (folded in under the id shown), **disagree** (with the derivation), or **already covered** (my row cited). Where we agree on the defect but I would label it differently, both labels are shown and the ED head decides.

**Summary.** Astra-H is right on every defect it reports. Most of its MISALIGNMENT rows are things my passes missed (H01, H02, H06–H09, H11), one I saw and did not list (H10), and one is a statement I got wrong (H03). I disagree only on labels: H03, H08, H10, H11 and H12 have no effect on a sampler target or on a verdict, and I label them type 1; H04 and H05 concern a superseded file and are already covered.

| Astra | Verdict | My row | Label (Astra → agreed or mine) | State |
|---|---|---|---|---|
| H01 | agree | R18 | MISALIGNMENT → MISALIGNMENT | **Open.** The fix is exact and complete (7.1). No effect on v1, by the bound in 7.1. |
| H02 | agree | R19 | MISALIGNMENT → MISALIGNMENT, of the test and not of the sampler | **Open.** Derivation checked. Minimal fix in 7.2. |
| H03 | agree on the mathematics, disagree on the label | R20 | MISALIGNMENT → type 1 (mine) | Formally infinite variance; immaterial at any feasible run length. Cheap fix in 7.3. |
| H04, H05 | already covered | R14, A3 | MISALIGNMENT → no separate row | The legacy `proto1_read.R` predates HQ's ruling. The lead reader has both items since 8262fad. Add a "superseded" line to the legacy file's header. |
| H06 | agree | R21 | MISALIGNMENT → MISALIGNMENT | Fixed, af169ab. |
| H07 | agree | R22 | MISALIGNMENT → MISALIGNMENT | Fixed, 9d15e3e, 0c18cf6, af169ab. |
| H08 | agree on the defect | R24 | MISALIGNMENT → type 1 (mine) | Fixed in all three readers. |
| H09 | agree | R23 | MISALIGNMENT → MISALIGNMENT | Fixed in all three readers. |
| H10 | agree on the defect | R25 | MISALIGNMENT → type 1 (mine) | Relabelled "chain average" in all three readers. |
| H11 | agree on the defect | R26 | MISALIGNMENT → type 1 (mine) | Fixed in all three readers. |
| H12 | agree on the defect | R27 | MISALIGNMENT → type 1 (mine), wording only | Runner comments fixed, 0c18cf6. Theory's G2 note has the same wording. |
| H13 | already covered | R1 | type 1 | Astra adds the Chebyshev argument for (M) on these designs. |
| H14 | already covered | R2 | type 1 | |
| H15 | already covered | R8 | type 1 | |
| H16 | already covered | R3 | type 1 | |
| H17 | already covered | R4, R12 | type 1 | |
| H18–H22 | already covered | R7 | type 1 | H22 adds: a +∞ log ratio is also rejected. |
| H23 | already covered | R15 | type 1 | |
| H24 | agree, folded into R4 | R4 | type 1 | New detail: the F8 guard uses a tolerance, so it also moves nearly polynomial starts and can refuse nearly polynomial data. Start and warm-up only. |
| H25 | already covered | R16, M1–M5 | type 1 | |
| H26 | already covered | R9, R10, R13 | type 1 | |
| H27 | agree, folded into the G1 review | §2 | type 1 | New detail: test 9 v2's reference reuses `p4_logw`. |

### 7.1 H01 (R18): the rising-segment mass in `line_core`. MISALIGNMENT, open.

**The defect is real.** For a rising segment (slope s > 0, left of the mode) the code first sets F[i] = F[i+1] − s·dx (cpp l.424) and then uses F[i] + s·dx as the right-end height (l.430). The computed height is H̃ = fl(fl(F[i+1] − s·dx) + s·dx), and |H̃ − F[i+1]| ≤ u·(s·dx + 2|F[i+1]|) with u ≈ 1.1e-16. So the segment's mass is wrong by a factor up to exp(1.1e-16·s·dx). I read this function in pass 1 and checked the slopes, the breakpoints and the inversion. I did not check this evaluation.

**(a) The one-line fix is exact and complete.** For s > 0 the mass is e^{F[i+1]}(1 − e^{−s·dx})/s, so `lm = F[i+1] + log(-expm1(-sd)) - log(s)` is the exact log mass. F[i+1] is always available and accurate there: a rising segment has i < ja, so F[i+1] comes from the accumulation anchored at the mode (F[ja] = 0). The falling case keeps `F[i] + log(-expm1(-|sd|)) - log|s|`. The flat branch (|sd| < 1e-12) is unaffected, because there F[i] and F[i+1] agree to 1e-12.

**(b) No other branch has the cancellation.**
- Falling finite segments use the left height F[i], accumulated outward from the mode.
- The left unbounded tail uses F[1], its right-end height. The right tail uses its left-end height. Both are direct.
- The selection uses the masses only. The inversion inside a segment uses x1 (rising), x0 (falling) and s·dx, never F.
- The heights of far segments lose absolute precision, but they are hugely negative, so their masses are zero either way.

**(c) It could not have changed a v1 draw.** A wrong mass matters only if the segment has non-negligible mass, or if the error is large enough to give it some. Write T1 < T0 for the distances from the mode of the segment's right and left ends.
- *Segment adjacent to the mass region* (s·T1 ≲ 40). The error must itself be visible, so s·dx ≳ 1e13: no breakpoint within about 1e9–1e11 of the mode on the left. Each line has about 2n breakpoints, hundreds of them within a few units of the mode. Impossible at n = 1000 and 4000.
- *Segment far from the mass region.* The slope falls gradually towards the mode, because each breakpoint removes a small part of it, so |F[i+1]| is of order s·T1. The error can lift the mass only if 1.1e-16·s·T0 ≳ s·T1/2, that is **T0/T1 ≳ 4.5e15**: two consecutive breakpoints whose distances from the mode differ by 15 orders of magnitude. A breakpoint is e_i/u_i or −d_j/w_j. With n even no coordinate of a direction is structurally zero, and the smallest nonzero values a floating-point residue can take (about 1e-18 for u, 3.5e-18 for w) sit at most 12–13 orders below the next smallest. The ratio stays below the threshold.
- *Where it can fire.* Small-n tests with n odd, where an antisymmetric direction has a centre coordinate that is zero up to rounding and the residual's sign puts that breakpoint on the left. There the adjacent segment is long and carries real tail mass.
- *Signature, had it fired in a pilot.* One line draw lands at the right end of a far-left segment, a point hundreds of nats or more below the mode. The chain shows a one-sweep fall of that size in the check loss over σ, a θ displaced along one smooth direction, and wrecked log-likelihood ESS and R̂ for that chain. The v1 logs show the opposite: per-chain MSE agreeing within a few percent, and log-likelihood ESS between about 370 and 6,800 per chain with no chain standing apart from the others in its cell.

**Actions.**
- ED head: apply the fix in `prox_admm_metric.cpp` under a new file name for the next build. Add a scalar regression test of `line_draw_c` with a tiny coordinate on the left, comparing the left-tail probability with its closed form.
- Leads: the "H01 scan" of max |θ| is a reasonable check. The largest one-sweep fall in Σρ_τ(y − θ)/σ, which the stored `loglik_post` and `sigma_post` give, is a sharper one for large events.

### 7.2 H02 (R19): the importance-sampling reference of P3 test 14(b),(c). MISALIGNMENT of the test, open.

**Astra's derivation is right.** With λ integrated out the weight is ∝ t^{−(a+m)}·Q(a+m, tℓ), with t = b + ‖Dθ‖₁, and Q → 1 as t → 0. Take a proposal b ~ Gamma(c, β). Near the origin of (b, ‖Dθ‖₁), in the radius r, the second moment of weight × f with f ~ t^{−j} behaves as ∫ r^{2α − c − m − 1 − 2j} dr. The test uses c = a + α = 7 with α = 5 and m = 3.
- Weights and θ moments (j = 0): exponent −1, a logarithmic divergence (weight tail index 2).
- E λ (j = 1): exponent −3, a power divergence (tail index 5/3).

So the reported standard error of the reference for E λ is not valid, and the z for λ is not calibrated. The θ rows are at the borderline. The numerator of E b is unaffected. I checked the law of this reference in pass 1 and not its variance. P2's test 11(c) and test 13 do not have the problem: their rate is a fixed positive number, so the weights are bounded.

**What the test still establishes.**
- The prior-only part (a) uses an exact reference and is untouched.
- Support: the correct chains never go below the floor, and the WRONG controls do. That evidence does not use the reference.
- The WRONG controls fail at z from 26 to 72. A reference error several times its reported standard error does not bring that near 4.
- The sampler rests on the derivation Theory signed off (G2). G2 stays closed; its test record needs this qualification.
- What is lost: "the correct variants agree within 4 standard errors" as a calibrated statement, for E λ above all.

**Minimal fix, three lines of the test.** Draw b from a defensive mixture, ½ Gamma(a + α, β) + ½ Gamma(c₀, β) with c₀ = 3, and put the mixture density in the weight: log w = (a + α − 1) log b − βb − (a + m) log t + log Q − log q_mix(b). The condition is c₀ < 2α − m − 2j. With c₀ = 3 the exponents are 3 (j = 0) and 1 (j = 1), both integrable. The upper tail is unchanged, because both components share the rate β.

### 7.3 H03 (R20): the reference of the P4 sampler-level test. Type 1 (mine); Astra: MISALIGNMENT.

**Astra's derivation is right, and my pass-2 sentence was wrong.** As U = ‖Dθ‖₁ → 0 the mode of η moves to log(sh/U) and the Gaussian proposal's variance tends to 2.25/sh = 22.5. At a fixed η above the floor the target stays positive while the proposal density falls like exp{−log²(1/U)/45}. With x = log(1/U), the second moment contains ∫ exp{(x − 5)²/45 − 3x} dx, which diverges.

**Why I label it type 1.**
- The integrand above is below e^{−70} from x = 30 to x = 115, has its minimum e^{−116} at x ≈ 72, and returns to order one only at x ≈ 145. The divergence therefore comes entirely from U < e^{−145}, a set of proposal probability about e^{−435}.
- The script stops if any draw has U < 8.8e-28 (the bisection bracket). So the reference it actually computes is restricted to U ≥ 8.8e-28. On that set the second moment is finite, and the restricted target differs from the true one by about e^{−180}.
- The reported standard errors are therefore valid for every run that can happen. Unlike H02, nothing in the sampled range is heavy-tailed.

**Cheap fix, recommended when the test is merged.** In `draw_ref`, mix the truncated normal with an asymmetric-Laplace component about the mode: left rate sh, right rate 1, truncated at the floor, weight 0.2. The target's long left side falls like e^{−sh·d}, so the weights are then bounded in η uniformly in U, and the second moments of the weight and of weight × λ are finite (they behave as ∫ U²·U^{−0.2} dU).

**What the test establishes** is unchanged from §2: the floored P4 ASIS term inside the real sweep, with the unfloored control leaving the support and failing at z from 21 to 72.

### 7.4 H06–H11: the readers. Confirmed against the code as it was before the fixes.

| Astra | Confirmed? | Could it change a verdict? | Fix seen |
|---|---|---|---|
| H06 | Yes. The P4 reader looked for G5 in P2's `out/`; the G5 worker writes to `out_g5/`. The S secondary ratios would have vanished without a message. | No: G5 does not gate. | `p4_read.slurm` passes `out_g5`; missing or incomplete G5 cells are now named. |
| H07 | Yes. No reader checked the exact roster: chain counts were checked, and seeds only on overlapping chains or with a note. With the production grids the rosters are right by construction, so this needed a misplaced or duplicated file to matter. | Only with a wrong file set. | All three stop unless every expected (case, arm) has its chains once each with the grid's seeds. |
| H08 | Yes. Check 4 did not require a finite floor share. No current runner can produce a non-finite one. | No, with the current runners. | A finite positive floor and shares in [0, 1] are required for the tested arm. |
| H09 | Yes. Check 4 required every G summary to be finite, so a non-finite G R̂ would have failed the tested arm. The spec gives G no verdict. | Yes, in that edge case. | G gates only through its presence and a finite positive MSE; a non-finite G diagnostic is printed as a flag. This loosens check 4 in one direction, so each lead should log that no v1 verdict depends on it. |
| H10 | Yes. Coverage and width are means of per-chain values, not of a pooled interval. I saw this in pass 1 and did not list it; it is a difference from Spec §4. | No: exploratory. | Labelled "chain average". A pooled band needs more stored output. |
| H11 | Yes. Only the θ 5th-percentile ESS was printed per core-hour; Spec §4 asks for each. | No: reported only. | All six are printed. |

The fixes leave rules 1–3 and their constants in place in all three readers (`MSE_TOL`, `RHAT_MAX`, `ESS_MIN`, `mix_checks`).

### 7.5 H12 (R27): the starting value of b. Type 1, wording.

Agree. At a = α = 1 the jointly floored marginal of b is Exp(β + ℓ_n), with mean 1/(β + ℓ_n), about 2.4e-4 at n = 1000. The value 1e-3 = α/β is the mean under the unfloored hierarchy. The start is valid; only the comment "= E b" was wrong. The same phrase is in Theory's G2 note (`SIGNOFFS.md`), which is Theory's to correct.

### 7.6 What stays as it was

- No type-2 item, in either review.
- The priors, their constants, the conditionals, the ASIS terms and Jacobians, the σ block and the sweep order: both reviews derive the same statements (Astra's "Checks that matched" against §3).
- Gates G1 and G2 stay closed on Theory's statement-level sign-offs. Their test records now carry the qualifications of 7.2 and 7.3 and of H27.
- The results heads-up of §4 uses none of the corrected items.

### §7 addendum: ED head rulings on the label disagreements (12-03)

- **H08** (floor share not in check 4): **MISALIGNMENT, fixed.** Check 4 is a preregistered gate, so a gap in it counts as a misalignment even though no v1 runner could trigger it.
- **H10** (coverage is a chain average), **H11** (ESS per core-hour) and **H12** (wording of the b start): **type 1.** They are reporting or wording issues and none touches a sampler target or a verdict. All three are fixed in the readers and runners anyway.
  - The H12 phrase also appears in Theory's G2 note in `SIGNOFFS.md`, which is Theory's file; ED has told TD.
- **H03** (P4 sampler-test reference): **type 1, but rerun anyway.** HQ (P8) approved a defensive-reference rerun now, at under 0.1 core-h, so the G1 record carries a calibrated test. The cheap fix is the adviser's: add an asymmetric-Laplace component (left rate sh) to the η proposal.
- **H01:** fixed in 73256b9 (stored F[i+1] for rising segments), with HQ GO.
  - Check job 3051868 runs test 10, a far-breakpoint regression test with a WRONG control on the old formula, and a v1 paired-draw impact check.
  - The adviser's bound says no v1 draw could have changed at n = 1000 or 4000. The impact check tests that directly.
  - v1 stays as run and is reported with the caveat.
- **H02:** rerun now (HQ P8), using the adviser's three-line defensive mixture for b, or Astra-H's accept–reject reference. P3 is quoted as kernel-tested only with the qualification in R19 until the rerun passes.
- **H09:** every lead logs that no v1 verdict depends on the loosened check 4.
