# E30 at J = 6: adviser memo (Fable)

**Date:** 2026-12-07. **For:** HQ. **Status:** final, not committed.

**What I did.** Read only. I ran no R, no Python and no NOTS job. I opened no validation A/B output and no `val_*.csv`. I did not read the Astra memo in this folder, so the two memos are independent. The probe's `.rds` fits are binary, so everything below about the probe comes from `MIXING_PROBE.md`, the three CSVs in `probe/results/`, and the run logs in `probe/logs/`.

**Short names.** JF = `engineering/E30_Joint/sampler/Joint_Sampler_Floored.R`. JK = `engineering/E30_Joint/sampler/prox_box_sqrt.cpp`. H = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`. RUN = `engineering/E30_Joint/joint_run.R`. READ = `engineering/E30_Joint/joint_read.R`. PLAN = `engineering/E30_Joint/VALIDATION_PLAN.md`.

## 0. The answers in brief

1. **J = 6.** The top four levels sit so close together that the six curves move as one pack. Every move the sampler has updates one level inside the thin tube its neighbours leave it, so the pack's shared shape, and with it every λ_j, changes only by slow diffusion. The exact fix is a move that shifts several levels together. The start and the frozen tuning make chains 1 and 2 look worse than the rest, but chains 0 and 3 alone also fail D1.
2. **D2 coverage.** Yes, it is a property of the posterior. At τ = 0.99 the individual sampler's root-mean-square error is 2.2 times the half-width of its 95% band in both designs. Monte Carlo error cannot produce that. A sampler validation should check that the bands are the posterior's bands, not that they cover the truth.
3. **acc_post = 0.00.** It is an artefact, with high confidence. With 250 burn-in sweeps the step size has only 50 adaptation sweeps, and the code cannot bring δ below 0.0758 in that time. The pilot needed about 0.016 to 0.029.

**One new fact HQ should have first.** The probe did not run A's code. Its staged kernel is the one from **before** the E32 kernel fix:

| File | Probe (`probe/run/code/`) | Current, as A ran |
|---|---|---|
| `prox_box_sqrt.cpp` | 5fa071fa (no `box_ipm_e30`) | d6a5d591 |
| `Joint_Sampler_Floored.R` | 78e7300d | c1135ef6 |
| `joint_run.R` | ce69d51d | 117960bd |

I checked this with `sha256sum` and a search for `box_ipm_e30` (0 hits in the probe's copy, 3 in the current one). Two consequences:
- The HQ note at the end of `MIXING_PROBE.md` says the *fixed* interior-point regime was exercised in burn-in. It was the *unfixed* one. A's own burn-in is the first run of the fix at λ above 10⁶.
- Part of the slow return of chains 2 and 3 from λ ≈ 10⁶ may come from the old kernel, which was inaccurate there (`LOG.md:39`: fine at 5.6·10⁵, failing at 3·10⁶, at n = 500). It cannot explain chain 1, which peaked at 1.2 to 4.3·10⁵, and it cannot explain the slow retained phase of chains 0 and 3, whose λ stayed below 1.4·10⁴.

So the probe is the same data as A's seed 1 but not a bit-for-bit preview of A's chains.

## 1. Problem 1: J = 6 does not mix

### 1.1 What the probe numbers show

All from `probe/results/final_levels.csv` and `final_lambda_ipm.csv`, VS Mixed, n = 500.

| Fact | Numbers | Reading |
|---|---|---|
| λ and U have the same effective sample size at every level | ESS_U / ESS_λ: 17/17, 11/12, 9/9, 9/9, 8/8, 11/11 | λ_j follows U_j = ‖Dθ_j‖₁ one for one. The interweaving move is not decoupling them. |
| The six levels share one roughness at J = 6 | median λ, chain 0: 3.5, 3.2, 2.7, 2.6, 2.2, 2.1 (×10³). Individual fits at 0.90 / 0.96 / 0.99: 6.4, 1.7, 0.74 (×10³). J = 3: 3.7, 1.9, 1.4 (×10³) | Alone, the levels differ nine-fold in λ. At J = 6 they differ 1.7-fold. The curves have been pulled onto one shape. |
| The worst levels are the ones with a neighbour on both sides at spacing 0.01 | box rejection, chain 0: 0.35, 0.45, 0.48, 0.50, 0.47, 0.36 | 0.96 to 0.98 are squeezed from both sides. 0.99 is free above. |
| The step size is set by the box, not by the accept test | chain 0, τ = 0.96: acceptance 0.47, box rejection 0.48, so 90% of in-box proposals are accepted. δ = 0.008 against 0.10 for the individual fit | Same failure as the published joint sampler (`REVIEW_J.md` R1). |
| The curves touch | minimum gap over all sweeps 1.7 to 2.6·10⁻⁷ (`final_chains.csv`) | A move with global support is limited by the tightest of 500 gaps. |
| The four chains froze different kernels | line counts 34/32/21/22 … 43/21/15/13 (chains 0/3/1/2); δ at τ = 0.96: 0.0083/0.0099/0.028/0.039 | Chains 1 and 2 were tuned while λ was still 10 to 50 times too high. |
| The retained medians agree across chains | median λ at τ = 0.96: 2.7, 2.6, 2.7, 3.7 (×10³) | Chains 1 and 2 do come back. This is slow return, not a second mode. |
| Chains 0 and 3 alone still fail | R̂ up to 1.32; ESS as low as 16 (U) and 6.4 (loglik) in 16,000 draws | The start is not the whole story. |
| The individual sampler is itself slow in λ | ESS_λ 72 to 302 in 16,000 draws: one independent draw per 55 to 220 sweeps | The joint sampler starts from a slow base. |

### 1.2 The mechanism

**Certain, from the code:**

1. **Every trend move updates one level inside the box its neighbours leave** (JF:231–232). All three have global support, so each is limited by the tightest gap anywhere on the curve:
   - *P-MALA* proposes all 500 coordinates at once and rejects if any one leaves the box (JK:260; JF:80). The adaptation counts that as α = 0 (JF:287), so δ falls until about half the proposals stay inside.
   - *Line draws* move along global directions. The interval for t is the intersection over all 500 coordinates (JK:284–290), so one near-contact shrinks the whole move.
   - *Interweaving* rescales the whole rough part of θ_j. Its range for φ is again an intersection over all coordinates (JF:108–113, 126–128). Near a contact where v_i pushes outward, φ cannot exceed 1; where it pushes inward, φ cannot go below 1. With contacts of both signs the range collapses to a sliver around φ = 1.
2. **So λ_j is tied to U_j.** Interweaving is the only move that changes λ_j and the roughness of θ_j together. With its range collapsed, λ_j ~ Gamma(1 + m, b + U_j) (JF:266) just follows U_j, and U_j changes only through throttled trend moves. That is the ESS_U = ESS_λ row above.
3. **The tuning is frozen from whatever state the chain is in at the end of burn-in** (JF:286–288 for δ, JF:301–305 for the line count). The line rule is q = ⌈1.1 n λ̃^{−1/3}⌉ (H:498–500). A chain whose λ̃ is still 2·10⁴ to 10⁵ gets 12 to 20 directions for the rest of the run instead of 32 to 43.

**My reading of the numbers, not measured:**

4. **The levels move as a pack.** The equalised λ row says the six trends share one rough shape. To change that shape, every level must change the same way. A single level cannot go first, because its tube is thin and has its neighbours' shape. The shape of the pack therefore changes by many small single-level steps, each of the size of a gap. This is the slow coordinate. It is why U, λ and the log-likelihood all have ESS near 10 at once.

### 1.3 Why J = 6 and not J = 3

- For normal noise with standard deviation s, the true quantile curves at 0.96, 0.97, 0.98, 0.99 are 0.13 s, 0.17 s and 0.27 s apart. At 0.90, 0.96, 0.99 they are 0.47 s and 0.58 s apart. The six-level grid has gaps three to four times smaller, with four levels in a row.
- At J = 3 the gaps are wide next to the posterior spread, so the box rarely binds on both sides (box rejection 0.23 to 0.36, δ 0.03 to 0.06) and each level keeps its own λ (3.7, 1.9, 1.4 ×10³).
- For a pack that diffuses in steps of one gap, the time to move a fixed distance grows like 1/gap² and with the number of levels in the pack. A factor of 10 or more between J = 3 and J = 6 is what this predicts. The probe has 2 to 20 (ESS per 1,000 sweeps 7.4 to 9.5 at J = 3 against 0.4 to 4.3 for chains 0 and 3 at J = 6).

### 1.4 Why λ climbs after the warm-up, and why it stays

**The climb is built into the start.**
- For 200 sweeps each level is set to its conditional mode with λ held (JF:235–240, 264). The mode of an ℓ₁-penalised fit is sparse in Dθ, so U_j is far below a typical posterior value at that λ.
- At sweep 201, λ_j is drawn from Gamma(1 + m, b + U_j) (JF:266). A small U_j gives a large λ_j.
- The probe shows the factor: chain 0 goes from 565 to 0.8–2.0·10⁴, chain 1 from 5.6·10³ to 1.2–4.3·10⁵, chain 2 from 5.6·10⁴ to 1.2–1.8·10⁶ (`final_lambda_ipm.csv`, column `max_lambda_burn10`). That is a factor of about 15 to 75 in every chain.
- So the "dispersed starts" μ = 1.01, 10, 100, 1000 are really starts at roughly 25 μ ℓ_n. No chain starts below the posterior's range. All four come down from above.
- The trends do not move at first. Section 3 shows from the pilot's own δ that P-MALA accepted almost nothing for the first 100 or more sweeps after the warm-up. H:271–272 records the same thing from E-13a: "theta does not move while delta adapts down". During that time λ is drawn again and again from the frozen sparse trend.

**It stays because the pack must roughen together.**
- The warm-up leaves the levels in contact along stretches (`REVIEW_E30.md` §2.1 notes this). Then λ jumps and all six trends are stiff and smooth.
- For λ_j to fall, U_j must grow. A rough θ_j does not fit between two smooth neighbours that touch it. So U_j stays small, λ_j stays large, and θ_j stays smooth, which keeps its neighbours' tubes smooth too.
- The exit is collective, and interweaving, the move built for it, is throttled by the same contacts.
- The frozen tuning then locks in the slow kernel for chains 1 and 2.

**What I cannot explain.** Chain 3 starts highest and returns by sweep 700 to 3,150. Chains 1 and 2 need more than 4,000. My guess: at λ = 5.6·10⁵ the warm-up modes are near-quadratics, which are ordered with room between them, so chain 3 starts unpacked; at 5.6·10³ to 5.6·10⁴ the modes follow the data and touch along stretches. I have no evidence for this. The old kernel (section 0) may also play a part for chain 2.

### 1.5 The ED's five ideas

| Idea | My view |
|---|---|
| 10k burn-in check on chains 1 and 2 | Worth doing, but **not on seed 1**. With the current code, a 30k/10k run of seed 1, chain 1 is A's own task bit for bit, so running it on the PC is opening A. Use a fresh seed (1.7). It tests only the start and the freeze. It says nothing about chains 0 and 3 failing alone. |
| adapt_target 0.3 | Cheap and reasonable. In-box acceptance is 90%, so δ is far below what the accept test would allow. I expect a factor of 1.5 to 3 for the rough directions (the D1b projections) and little for λ and U. Not a fix alone. |
| K = 2 or 3 P-MALA moves | Not recommended. More of the throttled move at a 40% cost. It does not touch the slow coordinate. |
| line_c = 2.2 | Low value. The extra directions are rougher global eigenvectors, limited by the same tightest gap. Local directions (R3) use the cost better. |
| A common-shift move across levels | **Yes. This is the fix that matches the mechanism** (R2). |

### 1.6 Ranked recommendations

Every item below keeps the target. The reason is the same each time: the retained phase stays a fixed cycle of kernels, each of which leaves Π_C invariant, with all tuning frozen before it (spec §5).

#### R1. Measure the move ranges before writing any kernel (first)

- **What.** One medium run on fresh synthetic data with the current code (the same run as the acc_post check in section 3), called through `gibbs_joint_floored` directly so that the draws and per-sweep traces come back. Then a post-processing script, in scratch, that computes for each stored state and level:
  1. the admissible range of the single-level interweaving move, log φ₊ − log φ₋, from `asis_phi_domain` (JF:108–113) at q = 10, 20, 40;
  2. the same range for a shared φ over a block of levels (R2b);
  3. the t-interval of a single-level line draw along the constant direction and five of the frozen eigenvectors, against the interval for the block shift (R2a) and for a local direction (R3);
  4. the correlation of log λ_j across levels, and the autocorrelation of the mean of log λ_j over the top four levels against that of the differences.
- **Mechanism.** It tests claims 1, 2 and 4 of 1.2 directly and says which new move would gain most.
- **Exactness.** No sampler change.
- **Expected.** Single-level ranges far below the individual sampler's typical move at levels 3 to 5; block ranges much wider; log λ_j strongly correlated across the top levels. If the block ranges are *not* wider, R2 will not help and I am wrong about claim 4.
- **Cost.** About 25 minutes of PC time per 12,000-sweep chain, plus a short script. No production code.
- **Rule, stated now.** Build the move whose median range at levels 3 to 5 is at least 10 times the single-level one. If none is, go to R6.

#### R2. Moves that shift a block of levels together (the main fix)

**R2a. Block line draws.**
- **What.** For a block of adjacent levels B = {j, …, j′} and a fixed direction u, draw t and set θ_h ← θ_h + t u for every h in B. Then redraw z_h for every h in B.
- **Mechanism.** The gaps inside the block do not change, so only the two outer neighbours bound t. For the full block there is no bound at all. The pack moves and changes shape as one body, which is the slow coordinate of 1.2.
- **Exactness.** With z_B integrated out, the conditional density of t is
  p(t) ∝ ∏_{h∈B} exp{ −(1/σ_h) Σ_i ρ_{τ_h}(y_i − θ_{h,i} − t u_i) − λ_h ‖Dθ_h + t Du‖₁ } on the outer interval.
  Its log is concave and piecewise linear, so it can be sampled exactly segment by segment, as `line_core` does now for one level. A draw from the exact conditional followed at once by z_B | Θ, σ leaves the joint law of (Θ, z) invariant. This is the argument of spec §5 for the current line draws, with a block in place of a level. The ordering indicator is unchanged inside the block and enforced by the interval outside it. Blocks and directions are fixed before the retained phase.
- **Code.** A new kernel in `prox_box_sqrt.cpp`, about 80 lines. `line_core` takes one τ, σ, λ; the block version needs a weight per term. Using ρ_τ(x) = ½|x| + (τ − ½)x and λ|d + t w| = |λd + t λw|, the density is exp{−Σ_k |α_k + t β_k| + κ t}, so one general routine covers every block. Plus about 20 lines in JF after the level loop. I would start with the five blocks {j, …, J}, j = 1…5 (the pack is at the top, and these blocks have only a lower bound), and the frozen line basis.
- **Cost.** 20 level-direction units per sweep against 6 now, so the line-draw time grows about 3.3-fold. I do not know the line draws' share of the sweep; if it is a third, the sweep costs about twice as much. Blocks every second sweep halve this and are still a fixed cycle.
- **Expected.** If claim 4 holds, a factor of 3 to 10 in the ESS of λ and U at levels 3 to 5. I put about an even chance on R2a with R4 reaching D1 on VS Mixed at 30k/10k.

**R2b. Interweaving with one shared scale over a block.**
- **What.** One φ for all levels of a block: θ_h ← p_h + φ v_h and λ_h ← λ_h / φ for every h in B, with p_h = P_q θ_h and v_h = θ_h − p_h as now.
- **Mechanism.** All λ's of the pack fall together while all the trends roughen together: the collective exit of 1.4. Inside the block the constraint is on differences, gap_i + (φ − 1)(v_{h+1,i} − v_{h,i}) ≥ 0. When the levels share a rough shape, v_{h+1} − v_h is small next to v_h, so the range is wider than the single-level one.
- **Exactness.** It is the same group move as the current one (Liu and Sabatti), with the group acting on all levels of the block. The Jacobians multiply, so the slice density is the **sum** of the existing single-level densities (JF:134–135) at a common shift s: log f(s) = Σ_{h∈B} log f_h(log λ_h + s). The range is the intersection of `asis_phi_domain` applied to each inner pair (Δp, Δv, 0, ∞), to the two outer bounds, and the floor λ_h e^s ≥ ℓ_n for every h.
- **Code.** About 40 lines of R that reuse the existing pieces. No C++.
- **Cost.** Small: no solver, O(n |B|) per density evaluation.
- **Expected.** Uncertain. R1 item 2 measures the range before anything is built. The move changes s by about 1/√|B| of a single-level move, but it moves every λ of the block at once.

**Validation for both, registered before any run:**
- kernel law against one-dimensional quadrature, for blocks of 2 and 3 levels with different τ_h, σ_h, λ_h, one-sided and two-sided intervals (extends test k2);
- one-step invariance from exact states at J = 3, n = 8, correct max |z| < 4, with WRONG controls each > 8: outer bound omitted, z not refreshed, one level's τ wrong in the tilt, Jacobian exponent off by one for R2b (extends tests c and c2);
- the J = 3 chain against the exact reference with the move on (b3);
- bit identity with the move switched off (tests a and r), so nothing else changed.

#### R3. Local line directions for the single-level draws

- **What.** Replace the global eigenvectors in the boxed line draws by cubic B-spline bumps at two or three scales, the finest with about the E24 count q_L, plus the three polynomial directions.
- **Mechanism.** A local direction's t-interval depends only on the gaps under its support, not on the tightest gap of the whole curve. The span is close to the present one, since q_L splines and the q_L smoothest eigenvectors both describe the trend at window length λ^{1/3}.
- **Exactness.** Unchanged. Any fixed directions are valid, and W = DU is computed from the columns used (H:481–483). `line_sweep_box_c` already takes U and W as arguments.
- **Code.** About 15 lines of R in JF to build the basis for J > 1. No kernel change. J = 1 still dispatches to H, so the individual fits stay bit-identical.
- **Cost.** Same per direction as now.
- **Expected.** Helps each level move inside its tube and helps contacts move along the curve. It does not move the pack. I rank it below R2, and above line_c = 2.2 at equal cost. R1 item 3 measures it.

#### R4. Start and freeze (burn-in devices; they do not touch the exactness claim)

- **What.**
  1. δ⁽⁰⁾ = 0.02 instead of 0.2 (RUN:63), so the trends move from sweep 201.
  2. Hold λ for some hundreds of sweeps after the warm-up while the trends sample (`lambda_hold_extra`, H:271). U_j then reaches a typical value before λ_j is first drawn, and the starts are what the plan says they are. E-13a found that 200 extra sweeps did nothing, but for the reason item 1 removes.
  3. A line count that does not depend on the chain: `line_c = 0` keeps q = 40 for every chain (JF:301), or take the rule from one fixed λ.
  4. Keep the 10k burn-in.
- **Mechanism.** Removes the climb of 1.4 and the chain-dependent kernels of 1.2 item 3.
- **Expected.** Chains 1 and 2 behave like chains 0 and 3. That removes the R̂ of 1.16 to 1.70 between chains. It does not repair the ESS of 9 to 28 inside the good chains.
- **Caution.** Do not bring the starts closer together to make R̂ pass. The dispersed starts are what showed the slow return.

#### R5. Cheap arms for the variant experiment

- `adapt_target` 0.3 (one argument in RUN; see 1.5).
- All three interweaving subspaces every sweep instead of one (JF:273 cycles q = 10, 20, 40). Each step is cheap, and a composition of invariant kernels in a fixed order is exact. For J > 1 only, so J = 1 parity holds. It mainly helps where the box is loose: the S designs and the outer levels.

#### R6. If R2 to R5 do not reach D1

This goes to Felipe as the design question HQ's ruling 2 already names: fewer or wider-spaced levels. J = 3 passes on VS Mixed. Each choice of levels has its own Π_C, sampled exactly, so this changes the model, not the sampler's exactness.

**A separate warning on the S designs.** On S Normal the *individual* sampler has ESS_λ of 72 to 97 in 16,000 draws. Scaled to four chains of 20,000 that is 360 to 485, against a gate of 400. So even a joint sampler as efficient as the individual one is borderline for D1 on S designs at 30k/10k. S Normal at J = 3 already fails for this reason (ESS 34 to 48 in 30,000 draws). Any new plan should set the S run length from this, not from VS.

### 1.7 How to validate, on fresh seeds

- **Seeds.** The chain seed is 50001 + 1000·data_seed + 7·(design code) + 100000·chain (RUN:54–55), so data seed s with chain c equals data seed s + 100c with chain 0. A uses seeds 1 to 5, and production 1 to 100, which together occupy 1 to 400. Use data seeds **611 to 614** for diagnosis and tuning and **6 to 10** for the next validation.
- **Stage 1, variant experiment (registered first).** VS Mixed and S Normal, seeds 611 and 612, four chains, 30k/10k, arms: current code; +R4; +R4+R5; +R4+R2a; +R4+R2a+R2b; +R4+R2a+R3. That is 96 chains, about 90 to 180 core-hours depending on the block cost. Gates: D0 and D1 with D1b exactly as in PLAN §6. Selection rule fixed in advance: the cheapest arm that passes D1 in all four cells; if none, the arm with the largest minimum ESS per core-second goes forward with the 60k/20k length.
- **Stage 2, validation.** The chosen arm, frozen, on seeds 6 to 10, six designs, with the gates of section 2.4. The exactness suite (a, r, k, b2, b3, c, c2, d and the new-move tests) reruns on the new sha first.

## 2. Problem 2: the D2 coverage clause

### 2.1 Is it a property of the posterior? Yes

The individual fits, R̂ ≤ 1.04 (`final_levels.csv`, J = 1 rows):

| Design, τ | RMSE | Half-width of the 95% band | RMSE / half-width | Coverage |
|---|---|---|---|---|
| VS Mixed 0.90 | 0.228 | 0.261 | 0.87 | 0.79 |
| VS Mixed 0.96 | 0.290 | 0.255 | 1.14 | 0.69 |
| VS Mixed 0.99 | 0.456 | 0.212 | 2.15 | 0.30 |
| S Normal 0.90 | 0.116 | 0.099 | 1.17 | 0.93 |
| S Normal 0.96 | 0.159 | 0.103 | 1.54 | 0.87 |
| S Normal 0.99 | 0.201 | 0.091 | 2.21 | 0.34 |

- **The bands are narrower at 0.99 than at 0.90, while the error doubles.** At 0.99 the error is 2.2 times the half-width in both designs.
- **Monte Carlo error cannot do this.** For it to explain the gap, the posterior mean would have to be wrong by about four posterior standard deviations. With R̂ ≤ 1.02 and tail ESS of 287 to 641 the Monte Carlo error of the mean is about a tenth of one.
- **The same was true of the published joint run:** coverage 0.32 to 0.50 on VS (`REVIEW_J.md` R1).
- **Two causes, both in the model.**
  1. The asymmetric Laplace likelihood is a working likelihood. Its posterior spread is set by σ and the check loss, not by the sampling variability of a quantile estimate. As I recall, this is the result of Yang, Wang and He (2016), who give a sandwich correction; I did not look it up.
  2. At τ = 0.99 and n = 500 about five observations lie above the curve, and the prior favours a smooth trend, so the estimate carries a smoothing bias that the band does not include.
  I did not separate the two; that needs many seeds.
- **Theorem 2 does not promise coverage.** It is a contraction result at fixed σ (`paper/sections/theory.tex:123–153`).

So a correct sampler must *reproduce* this low coverage. A sampler that covered 0.80 at τ = 0.99 here would be sampling something else.

### 2.2 What a coverage check in a sampler validation should measure

The validation asks one thing of the bands: are they the bands of Π_C? Three checks answer it, and none uses the truth:

1. **Law against an exact reference at toy size.** Tests b2, b3, c and c2 do this. Add the 2.5% and 97.5% posterior quantiles of a few θ coordinates to their statistics if they are not there already.
2. **Monte Carlo accuracy of the band at full size.** D1's tail ESS on 1{θ ≤ q₀.₀₂₅} and 1{θ ≥ q₀.₉₇₅} is this check. A direct version is in 2.4.
3. **Agreement with an independent exact sampler where one exists.** At J = 1 the forced-box path is bit-identical to the harness (test a2). For J > 1 there is none: OLD has another prior.

Coverage of the truth is a property of the model and the prior. It belongs in the results table with the individual fit beside it, and in the paper as a statement about calibration at extreme levels.

### 2.3 Handling A from here

1. **Read A and B exactly as registered.** D2 will most likely be reported FAIL on the coverage clause. Do not relabel it.
2. **Report D2's three clauses separately** in `JOINT_RESULT.md` (largest ratio, geometric mean, smallest coverage), with the individual fit's coverage beside E30's, marked as context. That is HQ's ruling 3. The registered rule is "D0 passes and anything else fails: HQ decides" (PLAN:105), so HQ deciding with this context in view is inside the protocol.
3. **Freeze the next plan's gates before A is read.** Write the gate of 2.4 now, from the probe and from first principles, and commit it. Then nobody can say the new gate was shaped by A's outcome. `LOG.md:47–54` already records, before the read, that the coverage clause is expected to fail for model reasons. Keep that entry.
4. **Correct the note on the probe's code** (section 0), so that the record of what previewed A is accurate.
5. **For Writing.** State that the credible bands at τ ≥ 0.96 are not calibrated confidence bands, and why.

### 2.4 Gate design for the next validation

| Gate | Measures | Rule |
|---|---|---|
| Accuracy | the estimate | As D2 now: paired MSE ratio against the comparator, every cell ≤ 1.25, geometric mean ≤ 1.05. |
| Band reproducibility (new, gating, inside D1) | the sampler | Per fit and level, pool chains {0, 1} and {2, 3} separately. b = mean over i of (\|lo_A − lo_B\| + \|hi_A − hi_B\|) / (2 × mean width). Gate b ≤ 0.10, and the two halves' coverage within 0.05. |
| Calibration (reported, not gating) | the model | Coverage of E30, the individual fit and the comparator, side by side, per cell. Flag to HQ and Writing if E30 is more than 0.10 below the individual fit in any cell. |

- **Where 0.10 comes from.** With tail ESS 200 per half, the Monte Carlo standard deviation of a 2.5% quantile is about 0.19 posterior standard deviations, so the two halves differ by about 0.21 on average, which is 0.055 of the band width. The gate is about twice that. It is derived, not tuned.
- **No absolute coverage threshold anywhere.**
- **Run it on fresh seeds** (6 to 10), with the plan committed before submission.

## 3. Problem 3: acc_post = 0.00 in the tiny run

### 3.1 How the number is made

- Per sweep and level, `acc_s[it, j] <- st$accept` (JF:294), the mean over the K moves of the 0/1 accept flag (JF:247–249). A proposal outside the box returns `accept = FALSE` without an accept test (JF:80).
- `acc_post = colMeans(acc_s[post, ])` with post = burn + 1 … iter (JF:312, 315). No NA can enter, because every post sweep is after the warm-up. So 0.00 means no accepted P-MALA move in any retained sweep. It is not a missing counter.
- RUN:97 stores it and RUN:104–105 prints it. OLD computes it the same way (`method/joint/Joint_Sampler_PMALA_Augmented.R:473, 485`).

### 3.2 What produces 0.00 at 460 sweeps with 250 burn-in

**δ cannot get small enough in 50 sweeps.**
- δ starts at 0.2 (RUN:63). It adapts only for warm < it ≤ burn (JF:286), so here for sweeps 201 to 250.
- Each step changes log δ by it^{−0.6}(α − 0.5) (JF:287). The gain uses the global sweep index, so it is already 0.0415 at sweep 201.
- The most log δ can fall by sweep t is 0.5 × Σ_{s=201}^{t} s^{−0.6}. For t = 250 the sum is 1.94, so **δ_final ≥ 0.2 e^{−0.970} = 0.0758**, even if every proposal was rejected.
- Then δ is frozen (`adapt_all = FALSE`, RUN:64).

**The pilot says how small δ has to be.**
- With 400 burn-in sweeps (`probe/manifest_timing.csv`: 600/400) the same chain had δ = 0.016 at τ = 0.99 in the joint run and 0.029 at J = 1 (`REVIEW2_E30.md` R2), and acceptance 0.43 to 0.64 and 0.76 (`probe/logs/manifest_timing_1.out`, `_4.out`).
- By sweep 400 the largest possible fall is a factor e^{3.32} = 28. The pilot's δ had fallen by 7 to 12. So the mean of (0.5 − α) over sweeps 201 to 400 was 0.29 to 0.38: acceptance was about 0.1 to 0.2 on average over the adaptation, although it ended at 0.5 to 0.76. It must have been near zero for the first 100 sweeps or more.
- So at sweep 250 the chain is still at the warm-up mode, where H:271–272 already records that "theta does not move while delta adapts down". The tiny run froze δ at about 0.076, which is 2.6 to 4.7 times what the pilot needed to start moving. In 500 dimensions that is the difference between accepting half the proposals and none.

**Why all three arms.**
- E30 and the individual fit share the start, the gain and the freeze.
- OLD adapts through the whole run, but with the capped metric at high λ it needs δ near 0.002 to 0.005 (`REVIEW_J.md` R1). PLAN:71 already reports acceptance 0.00 to 0.16 at sweep 700.

**Why I do not think it is a bug.** A bug would have to sit in three separate kernels (H's unbounded one, the box kernel, the old kernel), and the same code gives 0.43 to 0.64 at 600/400 and 0.41 to 0.51 at 12k/4k (`probe/logs/manifest_probe_1.out`, `_2.out`).

**Where A stands.** A's burn-in is 10,000 sweeps. The capacity is not a constraint there. I expect A's acc_post to be normal, but that is a prediction; the check below is still needed.

### 3.3 The check to run first

**Step 0 (no run, five minutes).** If the dry-run helper's scratch folder `tiny/` still exists (it is the helper's own run, not A's), read `delta_final`, `acc_post`, `outside_post` and `ipm_post` from its three `.rds` files.
- Prediction: `delta_final` = **0.0758** at every level of E30 and of the individual fit, to three digits. That value is 0.2 × exp(−0.5 × Σ_{t=201}^{250} t^{−0.6}), and it can only arise if every one of the 50 adaptation sweeps had α ≈ 0.
- For OLD, which adapts to sweep 460: about 0.0033.
- If these match, the cause is confirmed without a run. A value above 0.0758 with acc_post still 0 would not fit this explanation and needs the trace in step 1.

**Step 1 (the medium run, about 30 minutes of PC time).** Current code, staged by `stage_code.sh` with the hashes checked against PLAN §7. `joint_run.R` unchanged. **Data seed 611** (not 1 to 5), VS Mixed, n = 500.

| Row | Arm | Levels | Chain | iter / burn | Predicted |
|---|---|---|---|---|---|
| a | E30 | six | 0 | 460 / 250 | acc_post 0.00 at every level; delta_final 0.0758 |
| b | E30 | six | 0 | 3000 / 1000 | acc_post 0.25 to 0.70 at every level; delta_final 0.005 to 0.10 |
| c | E30 | six | 2 | 3000 / 1000 | as b |
| d | E30 (individual) | 0.99 | 0 | 460 / 250 | acc_post 0.00; delta_final 0.0758 |
| e | E30 (individual) | 0.99 | 0 | 3000 / 1000 | acc_post 0.35 to 0.80 |
| f | OLD | six | 0 | 3000 / 1000 | reported only; it may still be low at the top levels (PLAN:71) |

- **Decision rule, fixed now.** Rows b, c and e have acc_post ≥ 0.15 at every level, and rows a and d reproduce 0.00 with delta_final within 1% of 0.0758: artefact confirmed, proceed to the read of A. Any level of b, c or e below 0.05: correctness-level flag to HQ before any read, as HQ ordered (`LOG.md:77`).
- **Cost.** Rows b and c are about 5.5 minutes each at 0.11 s per sweep. Row f is about 19 minutes; run it last or drop it.
- **A trace, if wanted.** For row b, call `gibbs_joint_floored` directly from a scratch script with RUN's arguments. It returns `acc`, `delta` and `outside` per sweep (JF:313–314). Report mean acceptance over sweeps 201–250, 251–460, 461–1000 and 1001–3000, and δ at 250, 460 and 1000. Expected: about 0, then rising, then near 0.5, with δ falling below 0.03 before acceptance appears.

Rows b and c are also the first clean J = 6 runs on the fixed kernel and on data that is not A's. Keep their draws: R1 uses them.

**Two small hardenings, neither a gate change.**
- A burn-in shorter than about 1,000 sweeps is unreliable for any dry run with this adaptation rule. Even with zero acceptance throughout, δ reaches 0.007 only at sweep 400.
- The runner could print `delta_final` beside the acceptance and warn when acc_post < 0.05. A frozen δ that is too large is otherwise silent.

## 4. What I would do first, in order

1. **Today:** step 0 and step 1 of 3.3. They close Problem 3 and give the fresh-seed draws for R1.
2. **Today:** correct the record on the probe's code (section 0).
3. **Before A is read:** commit the gate of 2.4 as the next plan's coverage design.
4. **Then:** read A and B as registered.
5. **Next:** R1 on the step-1 draws. It decides between R2a, R2b and R3 before any kernel is written.
6. **Then:** build what R1 selects, with its exactness tests, and run the variant experiment of 1.7 on seeds 611 and 612.

## 5. What I am unsure of

- **The pack mechanism (1.2 item 4) is inferred, not measured.** The equalised λ's, the worst-in-the-middle pattern and ESS_U = ESS_λ all fit it. R1 tests it. If the block ranges are no wider than the single-level ones, R2 will not help.
- **I cannot say why chain 3 returns faster than chains 1 and 2.**
- **The probe ran the old kernel.** J = 6 on the fixed kernel may return from high λ faster than the probe shows. The slowness of chains 0 and 3 in the retained phase should not change.
- **The gain from R2 is a guess** (a factor of 3 to 10 if the mechanism is right). Its cost depends on the line draws' share of a sweep, which I did not measure.
- **S designs may fail D1 at 30k/10k whatever is done to the joint moves,** because the individual sampler is itself at the edge there.
- **The split of the coverage shortfall between the working likelihood and smoothing bias is not measured.** The conclusion in 2.1 does not depend on it.
- **I read no `.rds` file.** The values of δ and of the line counts come from the probe's CSVs.
