# E-T21 soft floor: code–theory alignment register (SF-G and SF-RP)

Soft-floor code–theory alignment adviser (Fable), Engineering, 2026-12-03. Adviser only: the leads decide and record why in their LOG. Not committed by the adviser; the ED head commits.

**State reviewed.**
- SF-G: `SF/` at 12a07e2 (spec, runner v2, reader and worker last changed at 5028d53).
- SF-RP: `SF_RP/` at 5736cd3 (patched sampler at 2e38c44; repro script at f8dfb8e).
- Shared sampler `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` at 9f2476f; C++ kernel `prox_admm_metric.cpp` at 73256b9 (the H01 fix).

**How this was made.** Reading only. No R or Python was run, no job was submitted, and no connection to the cluster was made. Every identity below was re-derived by hand from the code and compared with the method sources. Line numbers "l.N" are in the shared sampler; "rp l.N" are in `SF_RP/sampler/Individual_Sampler_PMALA_Augmented_rp.R`.

**Method sources.** `theory/T21_Natural_Prior/rounds/R2/merged.tex` and `rulings.md` (Theorem II(ii); Λ3S; (T); `prop:v5`; Lemma R2.1; `prop:v6`; X4); `hq/T21_menu/PLAN_FINAL.md` (D4, §4b); `theory/T21_Natural_Prior/rounds/R1/rulings.md` §4.4 (Q1, Q5); `theory/T11_Random_Lambda/WRITEUP.tex` (`prop:gibbs`, `tab:sampler`, `sec:sigma`, `sec:algo`).

**No test or pilot result exists yet for either prototype.** SF-RP has submitted nothing (test 15, test 11, repro and smoke all pending). SF-G has one smoke job (three v1 chains on the unpatched kernel, timing only) whose results have not been fetched; its 84-task pilot is not launched. So everything below is a reading of code and specs, not of results.

## 0. Result

| Label | Count | Rows |
|---|---|---|
| **MISALIGNMENT** | **0** | none |
| **type 2** | **0** | none (five watch items in §6) |
| **type 1** | 10 | FS-01 to FS-10 |
| Open gates and pending evidence (not theorem–code differences) | 7 | FG-1 to FG-7 |

- **No bug found.** In both prototypes the coded prior is the proved prior, with the proved constants reaching the sampler through the runners. Every block of the retained sweep leaves the intended fixed-σ posterior invariant.
- **The X4 kernel is implemented exactly**, up to the numerical guards of FS-05 (weights, ϱ factors, Gamma shapes, both truncated draws, branch conditions, the U = 0 laws). The RP ASIS term is log g(e^η) + η on the sampler's convention.
- **The fixed σ is the same in every arm and is labelled honestly** as an oracle pilot setting, not a product default.
- **What is missing is evidence, not alignment:** test 15 and the repro check have not run, and three test-power gaps are worth closing before RP is quoted as a kernel-tested arm (FG-3 to FG-5).

## 1. Register of theorem–code differences

All rows are **alignment — type 1**.

| id | Prior | Theorem statement (label) | Code | Difference | Justification and evidence |
|---|---|---|---|---|---|
| FS-01 | Gg, RP, and the fixed-σ G, P2, G5 | Theorem II fixes one scale σ₀ for the whole sequence (NEW, PROVED, council-checked). D4's product has no fixed σ. | `sigma_or()` in `SF/sf_run.R` l.34 and `SF_RP/proto_rp_run.R` l.39; passed as `sigma_fixed`. | σ is set to the design's expected mean check loss, σ_or(1000) = 0.133030 and σ_or(4000) = 0.132993. It uses the design's noise law, and it differs between the two sizes by 0.03%. | Labelled "ORACLE pilot setting. NOT a product default" (SF_SPEC §3, §9; SF_RP_SPEC §6). It is deterministic and data-free, so Λ0 holds for the unit-scale law. HQ ruled per-size comparisons only (Astra SF-09). Any fixed σ₀ > 0 is covered by the theorem, so the choice costs nothing in validity. |
| FS-02 | Gg, RP | Theorem II and D4 state the prior on the unit-scale penalty σ₀λ; κ multiplies n^{r−1/2} for σ₀λ. | `prior_scale = "none"`, `KAPPA <- 1e-4` on raw λ in both runners. | Raw-λ coordinates. The unit-scale constant is κ_u = σ_or·κ ≈ 1.33e-5. | Exact at a fixed σ₀: the map of `sec:sigma` and rulings Q5 changes constants and onset only. Neither runner nor the sampler rescales y. Both specs state the non-equivariance. |
| FS-03 | Gg, RP | `sec:algo` documents the sweep S1 to S6, with no roughness move. OWNER_RULES E25(b): M1 "is not the default" and "is available for the fixed-λ arms". ENG_THEORY_PLAN: "the M1-in-sampled-λ test only if M1 is used there". | `rough = "m1"` for Gg (`sf_arm`, `SF/sf_run.R` l.37) and RP (`RP_ROUGH`, `proto_rp_run.R` l.58). Block 1d: l.658–664; rp l.757–763. Comparators run `rough = "none"`. | The prototypes' retained sweep has an extra θ block that the comparators lack. M1 is used in arms where λ is sampled, which is beyond the letter of E25(b). | M1 is exact by derivation: θ(s) = p + e^s·v, Jacobian (n − q)·s, likelihood c₁e^s + c₂e^{2s}, penalty λ‖Dp + e^s·Dv‖₁; it conditions on z and sits before the line draws. It changes mixing only. Decided before launch on E1 evidence that predates these runs. Rule 1 compares posterior means of different targets, so the kernel difference is Monte Carlo error only. **Open:** HQ's explicit OK to extend E25(b) to these two arms, and the sampler-level test (FG-3). |
| FS-04 | RP | X4 and `prop:v6`: default α = 1 (NEW, PROVED, council-checked). | Test 15 (c) and (d) run at α = 2.75 (rp l.1790, l.1820). α = 1 is tested only at block level, in (b). | No chain-level or sampler-level test exercises the runtime α. | The code is α-generic by reading: α enters only as `-alpha * d` (rp l.548), the shape m − α and the factor ϱ^α (rp l.588–591). The reason is sound: at m = 3 the IS weight has finite variance only for m < 2α, so α = 1 cannot be tested with this reference. An exact reference would remove the limit (§7, RP-3). |
| FS-05 | RP | X4: exact draws from k₋/I₋ and k₊/I₊; a scalar draw when m ≤ α. | `rtgamma_upper` rp l.556–558; `rtgamma_lower_rp` rp l.571–573; `rp_tail_Z` rp l.578. | A rounding miss within 1e-10 of the truncation point is moved 1e-12 inside; anything else stops. The scalar branch integrates up to where the integrand is e^{−800}. | The `D:num` class of `sec:algo`. The scalar branch is never used at the pilot sizes (m = n − 3 ≫ α). Same as Astra SF-02 and SF-11; nothing new. |
| FS-06 | RP | Theorem II(ii) concerns the exact posterior. Under α = 1 the posterior of λ keeps the prior's λ^{−2} tail at every n, so E[λ \| y] = ∞. | Rules 2 and 3 in `proto_rp_read.R` use the classic split-R̂ and the AR-spectral ESS on raw λ; the runner reports `lambda_rel_sd`. | Three reported statistics are moments of a variable with infinite variance. | The tail's posterior mass is of order e^{−Δ}, with Δ the check-loss gap of the best quadratic fit (hundreds to thousands of nats on VS and S), so it is never visited in 20,000 draws. The rank-normalised split-R̂ and the log-λ ESS are also gating and are well defined. Stated in SF_RP_SPEC §6. |
| FS-07 | Gg, RP | Theorem II is asymptotic, n ≥ n₀(H). For item 5 the onset of Λ3S(H) is bounded below (`prop:v5`(f)). | n = 1000 and 4000. | The sub-floor mass is p_n ≈ e^{−1527} (Gg) and e^{−5490} (RP) at n = 1000. The pilot cannot exercise the soft floor. | Both specs say so ("Not exercised"). At σ₀ = σ_or the level H of (T) is just above 1. The leading-order exponents are b_n ≥ 0.193·log(en) = 1.53 and 1.79 for Gg, and 0.693·log(en) = 5.5 and 6.4 for RP, so both are in range to leading order. That ignores D₀d_n/n and the onset n_I, so it is not a guarantee at these n. |
| FS-08 | Gg, RP | SF_SPEC: "Pre-registered: written and committed before any SF fit is launched." | SF_SPEC and `sf_read.R` were amended three times after the first registration (62705c7): 0f7d491, 19ca7b4, 5028d53. The smoke's submission is logged at 2b10346, ten seconds after the first amendment. | The rule changed after the smoke was submitted: 19ca7b4 adds the rank-normalised split-R̂ and the log-λ ESS as gating. | Every change tightens the rule or is structural, and each has a logged reason. By commit times, 19ca7b4 (09:40) precedes the smoke's completion (a chain of this size took about 8 minutes in the P2 pilot), and no smoke result is in the LOG. The pilot reruns all 84 tasks into `out_v2/`. **Action:** one LOG line saying when the smoke's summaries were first read (§7, G-5). |
| FS-09 | RP | The pass rule is SF_SPEC §6 as implemented in `SF/sf_read.R` (5028d53). | `SF_RP/proto_rp_read.R` is derived from the 19ca7b4 reader. | `finite_ok` lacks the `mse > 0` condition of 5028d53, and the warning for unexpected seed-1 cases is absent. | Not material for a genuine file set, and SF_RP_SPEC §3 already promises a re-sync before reading. Listed so the re-sync is done and its diff logged (§7, RP-7). |
| FS-10 | Gg, RP, comparators | SF_RP_SPEC §5.4(c): the comparator files and the RP files must come from the same kernel, the H01-patched one. | `sf_run.R` records no kernel hash. `proto_rp_run.R` records the md5 of the R sampler only (l.112). `rp_tests.R` and `proto_rp_run.R` do not check for the H01 marker. The header of `rp_task.sh` still says "the E-21 snapshot at 9f2476f". | The same-kernel requirement rests on LOG text. The reader cannot check it. | Both LOGs name the patched kernel (sha256 `ce4cf22c…`) and SF-G's worker points at `code_v2/`. I found no evidence of a mixed kernel. A one-line assertion and a stored hash would make it checkable (§7, G-1, RP-5). |

## 2. Open gates and pending evidence

These concern evidence that the code samples the stated posterior (`sec:algo` Q:test). None is a known defect.

| id | Lead | What is missing | Proposed gate |
|---|---|---|---|
| FG-1 | SF-RP | Test 15, test 11 on the copy, and the repro check have **not run**. | RP pilot numbers are not kernel-tested until all three pass. When the log exists, I need to see: which WRONG controls were skipped by their power guards, and the z-score of the sampler-level `asis_jac` control. |
| FG-2 | both | The ED head's confirmation that the H01 check job passed. | Already a hold in both LOGs. |
| FG-3 | both | No sampler-level exactness test of `rough = "m1"` inside `gibbs_pmala_aug` with λ sampled. Test 13(a) is a hand-rolled chain at fixed λ; 13(c) is M2. Gg's exact configuration (`hyper = "fixed"` with a large a0, `sigma_fixed`, M1) has no test either; its pieces do (tests 6, 12(b), 13(a)). | One small test per prototype (§7, G-2, RP-4), or a `rough = "none"` twin pair as a no-shift check. |
| FG-4 | SF-RP | The sampler-level ASIS control is no longer required to fail: in test 15(d) `asis_jac` runs with the exact block on and is "reported" (rp l.1847). The ASIS term is gated only in (c), on a hand-rolled chain. | A test hook that lets ASIS alone move λ in the sampler (§7, RP-1). |
| FG-5 | SF-RP | The `weights` control in (c) and (d) is skipped when \|(a + α)·log ϱ\| ≤ 2, silently. | Print the skip, and choose the fixture so it cannot happen (§7, RP-2). |
| FG-6 | SF-RP | No Theory statement-level sign-off for `hyper = "rp"`, as P3 and P4 obtained (G2, G1). | Route test 15's log and this register's §3 to the TD head. |
| FG-7 | SF-G | The smoke's results are not yet fetched; the pilot is not launched. | Record the smoke as timing evidence only, as the LOG already says. |

## 3. Checked and found aligned

**Priors and constants (the values the runners pass, not the code defaults).**
1. **Gg** (`prop:v5`). `hyper = "fixed"`, a0 = n·log(en), b0 = a0/(2ℓ_n), ℓ_n = 1e-4·n^{2.5}, `prior_scale = "none"`. Table values re-computed: a_n = 7907.8 and 37,176; b0 = 1.2503 and 0.18369; 2ℓ_n = 6324.6 and 202,386. No truncation: under `hyper = "fixed"` the floor variable is 0, Block 3 is `rgamma(a0 + m, b0 + U)` (l.679), and the ASIS lower limit is log 0 = −∞ (l.683). The runner asserts the hyper, the rate and the fixed σ that reached the sampler.
2. **RP** (`prop:v6`). `rp_knee` = 2·κ·n^{order + ½} and `rp_ramp` = n·log(en) (rp l.543–544); α = `RP_ALPHA` = 1; κ = 1e-4. The runner asserts ϱ = 2ℓ_n, a_n, α = 1 and that no test hook is set; the reader re-checks them from its own formulas. Learned σ, `prior_scale = "sigma"` and M2 are refused (rp l.656–657).
3. **Leakage figures.** Gg: ψ(½)·a_n = 1527 at n = 1000. RP: p_n = α·2^{−a_n}/(a_n + α) gives e^{−5490} and e^{−25,779}. Both specs are right.

**The X4 kernel (re-derived from g_n·λ^m·e^{−Uλ}).**
4. **Weights.** log I₋ = −a·log ϱ + log Γ(m + a) − (m + a)·log U + log P(m + a, Uϱ); log I₊ = α·log ϱ + log Γ(m − α) − (m − α)·log U + log Q(m − α, Uϱ). The code is exactly this (rp l.589–590), and the branch probability is `plogis(log I₋ − log I₊)`.
5. **Draws.** Lower branch: Gamma(m + a, U) on (0, ϱ]. Upper branch: Gamma(m − α, U) on [ϱ, ∞) when m > α. Both tangent-envelope steps have log acceptance (sh − 1)·[log(x/c) − (x − c)/c] ≤ 0 with a positive proposal rate, so they are exact; the other branch is inversion on the log tail.
6. **Branch conditions.** m ≤ α and U > 0: I₊ = ϱ^m·e^{−Uϱ}·Z, re-derived by λ = ϱe^e. U = 0: I₋ = ϱ^m/(m + a), I₊ = ϱ^m/(α − m), proper only for m < α; the code draws the two power laws by inversion and stops when m ≥ α. The roughness guard runs at the start and at the end of the warm-up when m ≥ α.

**ASIS.**
7. With θ(λ′) = p + (λ/λ′)·v, the log density of η is π_η(η) + (q − k − 1)·η − ‖e^η·Dp + λ·Dv‖₁ − ½Σa(θ(η) − r)², re-derived from the Jacobian λ^{−(n−q)} and m − n + q = q − k − 1. `asis_step` adds the (q − k − 1)·η term itself, so π_η must be log g(e^η) + η.
   - RP: a_n·(η − log ϱ) below the knee and −α·(η − log ϱ) above (rp l.548). Correct: the −log λ of g cancels the Jacobian.
   - Gg: a0·η − b0·e^η through the unchanged branch (l.331). At a0 ≈ 7908 and 37,176 the terms are of order 10⁵, so double precision leaves about 1e-11 absolute error.

**Invariance of the retained sweep at fixed σ.**
8. **Order.** P-MALA given z (exact Hastings ratio; the metric depends on (z, λ, σ) only) → M1 given z → line draws with z integrated out → z refresh → λ draw → ASIS at the new z. Nothing between the line draws and the z refresh uses z. This is the order `sec:algo` Q:inv requires, with S6 omitted.
9. **Line draws.** Slopes re-derived: |u_i|/σ per data breakpoint, 2λ|w_j| per penalty breakpoint, with the fixed σ. The H01 formula for a rising segment, F[i+1] + log(1 − e^{−s·dx}) − log s, is the exact segment mass.
10. **Fixed σ.** `sigma_fixed` sets σ before the first sweep and redraws z₀ at it (l.624); Block 4 and the σ guard are skipped (l.688). The pilot-fit σ₀ is then unused. Both runners assert that every saved σ equals σ_or(n).
11. **Frozen quantities.** δ is frozen after burn-in (`adapt_all = FALSE`); q is set once at the end of burn-in (l.706–711); the ASIS and M1 projectors cycle over a fixed grid. M1 has no adaptation.
12. **Burn-in-only devices.** Warm MAP sweeps, the λ hold (200 sweeps), δ adaptation, the q rule, and the roughness guard at `it == warm`. None acts on a retained sweep.
13. **Existing hypers untouched.** For every other `hyper` the patch adds no RNG call: the new branches are skipped, `rp_guard` is FALSE, and the returned list is unchanged. So the repro check should pass by construction.

**Runners and readers.**
14. Both runners use the same generator, cells, data seeds and chain seeds, and the same dispersed starts. RP's task list is the Gg rows relabelled.
15. The readers implement SF_SPEC §6 as written: rule 1 on the pooled posterior mean; rule 2 on both split-R̂ forms; rule 3 on five ESS values; rule 4 on chains, seeds, starts, σ, y and truth; INCONCLUSIVE when G's max split-R̂ exceeds 1.05; a missing case is FAIL.

## 4. Does test 15 have power? Is the repro check bit-identical?

**By reading; no result exists (FG-1).**

| Part | What it gates | Power |
|---|---|---|
| (a) truncated draws | KS against the exact truncated law, including the n = 1000 constants in both branches of `rtgamma_upper`. | Good. The untruncated control must fail wherever truncation removes > 1% of the mass. |
| (b) λ \| U at fixed U, α = 1 | KS against quadrature of g·λ^m·e^{−Uλ} written from `prop:v6`; the closed-form weight, log mass and mean against quadrature to 1e-6. | Good, and independent of the sampler's formulas. **This is the only place "agree where the ramp does not matter" is asserted:** the k₊-only control must pass where I₋ < 1e-5 and fail where I₋ > 2%. |
| (c) hand-rolled chain, α = 2.75 | Each WRONG kernel runs alone and must fail in the ramp regime. | Good in the ramp regime. In the free regime the controls are run and printed, with nothing asserted. |
| (d) the sampler, α = 2.75 | Correct runs must match the IS reference; `weights` and `plus_only` must fail with ASIS off. | Partial: the ASIS control is not gated (FG-4), RP with M1 is not run (FG-3), and the runtime α is not used (FS-04). |

Further reading notes:
- **The E λ reference is fragile.** At α = 2.75 and m = 3 its influence function has a finite second moment only by the margin 2α − m − 2 = 0.5, so its standard error has an infinite fourth moment. Expect noisy z-scores on E λ; P(λ < ϱ) is the reliable statistic.
- **`rp_ramp` is not independently tested.** Test 15 takes a_n from the sampler's own `rp_ramp`. The runner and reader do check it against n·log(en).
- **Repro check.** Sound design: both R codes on one kernel, `identical()` on every field but the wall-clock, for `fixed`, `gamma_rate`, `p1`, `p2`, and `fixed` and `p2` at a fixed σ. It omits `p4`, the one existing hyper whose source line the patch edits (rp l.764).

## 5. The fixed-σ set-up

| Question | Finding |
|---|---|
| Same σ in every arm? | Yes. Both runners compute σ_or(n) from the same formula and pass it as `sigma_fixed`; the readers require \|σ − σ_or(n)\| ≤ 1e-12 in every file and equal σ across paired arms. |
| How is σ chosen? | The design's expected mean check loss at τ = ½: ½·√(2/π)·mean(s_i), s_i = (1 + (i/n)²)/4. The runner asserts the generator's noise lines are unchanged. |
| Honest label? | Yes. "ORACLE pilot setting. NOT a product default." A data plug-in is named as an empirical-Bayes step that no theorem covers, and is not used. |
| Starts inside the support? | Yes. Gg, G, G5 and RP have support (0, ∞); starts are (½, 2, 8, 32)·ℓ_n. P2's chain 0 is raised to 1.01ℓ_n by the sampler, and both the requested and the used start are stored and checked. RP's roughness is made positive at the start and after the warm-up. |
| Pass rule pre-registered? | Yes, with the caveat of FS-08: it was tightened after first registration, before any pilot fit. |
| (T) stated for the Gaussian designs? | Yes, in both specs: independent Gaussian noise with sd in [¼, ½] gives (M), and (M) ⇒ (T) at every fixed σ₀. Neither spec states A/B and V* ≤ V̄, which the theorem also needs; both hold trivially here (§7, G-4). |

One limit on what dispersed starts show: dispersion is in λ only. θ starts at the conditional MAP for each λ₀, and for Gg the first λ draw after the hold returns to about 2ℓ_n. So split-R̂ tests θ's travel from fits of the wrong smoothness, not from arbitrary θ.

## 6. D4 and type-2 watch list

Nothing here is a present gap. Each would become **type 2**, needing approval from the owner, TD and HQ, if the stated step were taken.

| id | Step that would create the gap | Present status |
|---|---|---|
| W1 | Shipping a soft-floor prior with a fixed σ, a data plug-in σ, or a learned σ. | Flagged in both specs (SF_SPEC §9). Learned σ is refused by the RP sampler. Gg has no such guard: `hyper = "fixed"` runs with σ learned if `sigma_fixed` is omitted. |
| W2 | Changing κ, the mean 2ℓ_n, the knee, α, a_n, the starts or the M1 choice after a pilot result is seen. | All fixed before launch. SF_SPEC's "expected outcome" already says Gg may fail rule 1 on S. |
| W3 | Reading a zero share of λ below ℓ_n as a check of Theorem II(ii)(a). | SF_SPEC §5 says it is a diagnostic only. |
| W4 | Using σ_or(n) across sizes as one σ₀ sequence in a theorem-level statement. | Ruled out by HQ (per-size comparisons only). |
| W5 | Treating M1 as part of a default sampler on the strength of these pilots. | E25(b) stands; see FS-03. |

## 7. Suggestions for the leads

Each is labelled **alignment** (with its row) or **improvement (advisory)**. None is mandatory: there is no MISALIGNMENT and no type 2.

### Lead SF-G (also the common spec and the comparators)

| id | Label | File, function | Change | Expected gain |
|---|---|---|---|---|
| G-1 | alignment (FS-10, type 1) | `SF/sf_run.R`, the `res` list; `SF/sf_read.R`, `paired()` | Store the md5 of `prox_admm_metric.cpp` and of the R sampler in each result. Stop if the C++ file lacks the "E-T21 H01" marker. Let `paired()` require equal kernel md5. | The same-kernel requirement becomes a reader check instead of a LOG statement. A new field does not change any fit. |
| G-2 | improvement (advisory); closes FG-3 | a new small test script in `SF/`, calling `gibbs_pmala_aug` | n = 4, k = 0, `hyper = "fixed"`, a0 = n·log(en), b0 = a0/(2ℓ), `sigma_fixed`, `rough = "m1"`, ASIS on, against IS of exp(−Σρ_τ/σ₀)·(b0 + U)^{−(a0 + m)}. WRONG: `test_rough_wrong = "qjac"` must fail. | The first sampler-level exactness test of Gg's configuration and of M1 with λ sampled. About 0.1 core-h. The IS weight is bounded here (b0 > 0), so the reference is safe. |
| G-3 | alignment (FS-03, type 1) | `SF/LOG.md` | Record HQ's OK to use M1 in two sampled-λ arms, or ask for it. | Discharges the E25(b) condition in writing. |
| G-4 | improvement (advisory) | `SF/SF_SPEC.md` §9, "Condition (T)" | Add one line: the designs satisfy A and B (Gaussian densities bounded above and below near the quantile) and V* ≤ V̄ (smooth fixed signals). | The spec then states every hypothesis of Theorem II, not (T) alone. |
| G-5 | alignment (FS-08, type 1) | `SF/LOG.md` | State when the smoke's summaries were first read, relative to 19ca7b4. | Makes the pre-registration chronology explicit. |
| G-6 | improvement (advisory) | shared sampler, `gibbs_pmala_aug`, at the next merge | Refuse a growing-shape Gamma with σ learned, for example through a named `hyper = "gg"` that requires `sigma_fixed`, as `"rp"` does. | Removes the latent path to W1. Not needed for the pilot. |
| G-7 | improvement (advisory) | shared sampler, `rtgamma_lower`, at the next merge | Adopt the threshold of `rtgamma_lower_rp`: use the envelope only when the floor is at least one sd past the mode. | Removes a rare stall in the P2 comparator when the floor sits just past the mode. It changes the RNG path, so it needs a repro note. |

### Lead SF-RP

| id | Label | File, function | Change | Expected gain |
|---|---|---|---|---|
| RP-1 | improvement (advisory); closes FG-4 | patched sampler, `gibbs_pmala_aug` and `test_rp` (d) | Add a test-hook value that skips Block 3 under `"rp"`, so ASIS alone moves λ. Run it correct (must pass) and with the Jacobian dropped (must fail). | Sampler-level power for the ASIS term, the only RP-specific line inside the sweep with no failing control. |
| RP-2 | improvement (advisory); closes FG-5 | `test_rp` (c), (d) | Print "SKIPPED (no power)" when the `weights` control is not asserted, and scale the fixture so that \|(a + α)·log ϱ\| > 2 always. | No silent loss of a control. |
| RP-3 | improvement (advisory); addresses FS-04 | `test_rp` (c) | Replace IS by an exact accept–reject reference, as P3 did: draw λ from g, u from the Laplace(λ) law, accept with the Gaussian marginal of u over its maximum, then draw the polynomial part. It is valid at α = 1. | Chain-level exactness at the runtime α, and no heavy-tailed reference. |
| RP-4 | improvement (advisory); closes FG-3 | `test_rp` (d) | Add one correct run with `rough = "m1"`. | Tests the pilot's actual configuration. |
| RP-5 | alignment (FS-10, type 1) | `proto_rp_run.R`, `rp_tests.R`, `rp_task.sh` | Stop if the C++ file lacks the "E-T21 H01" marker; store its md5 in the result; correct the worker's header comment. | As G-1. |
| RP-6 | improvement (advisory) | `rp_repro.R`, the case list | Add `p4`. | Covers the one existing hyper whose line the patch edits. |
| RP-7 | alignment (FS-09, type 1) | `proto_rp_read.R`, `finite_ok` | Re-sync with `SF/sf_read.R` at 5028d53 and log the diff, as the spec promises. | One pass rule for both prototypes. |
| RP-8 | improvement (advisory) | `test_rp` (c), (d) | Add the bounded statistic E[min(λ, c)], which has a closed form through `pgamma`, and treat E λ as secondary. | A stable gate where E λ's standard error is unreliable. |
| RP-9 | improvement (advisory) | `proto_rp_run.R`, the `res` list; `proto_rp_read.R` | Store a0, b0 and `prior_rate` as NA under `"rp"`. Print raw-λ classic R̂ and ESS with the note "infinite-variance functional under α = 1". | Clarity: the file no longer suggests a Gamma(1, 1) prior, and FS-06 is visible in the readout. |

## 8. Pending

- Test 15, test 11 and the repro check (FG-1): nothing has run.
- The H01 confirmation (FG-2).
- Both smokes and both pilots.
- Theory's statement-level sign-off for `hyper = "rp"` (FG-6).
- Staging on the cluster: I could not verify any staged hash; those rest on the leads' LOGs.
