# E31 Lead A: the Gamma family (G, P1, P2, P5): LOG

Lead A works on Opus 5.5 (Claude Work) and reports to the ED head. The rule is E31 (`hq/OWNER_RULES.md`). The harness is `engineering/E_T21_Harness/` at a745240. Its sampler is `Individual_Sampler_PMALA_Augmented_h.R` (sha256 597fbcf0…) and its NOTS kernel is H01-patched (sha256 ce4cf22c…). Both hashes were checked on NOTS on 12-04 with one read-only `ls`/`sha256sum`. My NOTS run folder (proposed) is `~/BQTF/runs/E-T21-E31A-20261204/`.

## 2026-12-04: task 1, code ↔ definition check (by reading; no R)

Every prior runs with prior_scale `"none"` (raw λ), k = order = 2 (r = 3), ℓ_n = κ n^{2.5} with κ = 1e-4 (`ell_n()` in harness_priors.R), and m = n − 3. Every chain has the same harness settings: square-root metric, line draws (burn-in q = 40, then the line rule with c = 1.1, frozen), ASIS with grid {10, 20, 40}, init `"data"`, 200 warm sweeps with λ held, δ frozen after burn-in, and paired seeds.

### G: Gamma(1, 1e-3), no floor, σ learned (the comparator)
- **Entry:** `hyper = "fixed", a0 = 1, b0 = 1e-3`; σ learned (IG(0.1, 0.1)); rough `"none"`.
- **Sampler:**
  - `hier`, `p4`, `flr` and `rp` are all FALSE, so `b = b0` (l.674).
  - Block 3 is `rgamma(a0 + m, b0 + U)` (l.789; `ps` is FALSE).
  - ASIS uses `lprior = NULL`, i.e. `(a0 + q − k − 1)η − b0 e^η`. That is Gamma(a0, b0) in η = log λ, with the Jacobian included. `eta_lo = log(0) = −Inf`.
  - The floor variable `p4ell` is 0.
- **Start:** `LAMBDA_MULT[c+1]·ℓ_n`, not clamped.
- **Verdict:** ✓ exact. The prior has no floor, so no theorem covers G uniformly over A/B: it is the negative control of T-11 prop:C(a)/(b) and PLAN_FINAL D5. It is the paper's current prior.

### P1: Gamma(1, 1e-3) truncated to λ ≥ ℓ_n, σ learned
- **Entry:** `hyper = "p1", a0 = 1, b0 = 1e-3, floor_kappa = 1e-4`.
- **Sampler:**
  - `flr` is TRUE, so `p4ell = floor_kappa·n^{2.5} = ℓ_n` (l.672).
  - `b = b0 = 1e-3`: no n-rescaling, which is right for p1 (l.674).
  - Block 3 is `rtgamma_lower(a0 + m, b + U, ℓ_n)` (l.785), the exact truncated conjugate.
  - ASIS uses the Gamma(a0, b) term on η ≥ log ℓ_n (l.793).
  - The stopifnot forces prior_scale `"none"` (l.656).
- **Start:** clamped to ≥ 1.01 ℓ_n (l.727).
- **Signed off:** test 11 covers the p1 hyper, (b) at the block + ASIS level, and (c) runs the shared code path with the p2 rate. Test 11 is the basis for task 3.
- **Verdict:** ✓ exact.

### P2: Gamma(1, n^{-3}) truncated to λ ≥ ℓ_n, σ learned
- **Entry:** `hyper = "p2", a0 = 1, b0 = 1, floor_kappa = 1e-4`.
- **Sampler:** `b = b0·n^{−(order+1)} = n^{−3}` (l.674). Everything else is identical to P1 (l.672, 727, 785, 793).
- **Verdict:** ✓ exact. This is menu row 1 (PHASE_A_FINAL prop:v1 = T-11 prop:P12). Test 11(c) and 12(b) exercised it.

### P5: Gamma(a_n, a_n/(2ℓ_n)), a_n = n log(en), no truncation, σ fixed
- **Entry:** `hyper = "fixed", a0 = n·log(e·n), b0 = a_n/(2·ell_n(n))`, so the mean is 2ℓ_n.
  - σ mode `"fixed"`: the runner passes `sigma_fixed = sigma_oracle(n, τ)`, with Normal noise asserted.
  - rough `"m1"`.
- **Sampler:**
  - Block 3 is `rgamma(a0 + m, b0 + U)` with no truncation; `p4ell = 0` and the ASIS lower limit is −Inf.
  - ASIS has the Gamma(a_n, b0) term with the Jacobian.
  - Block 4 and the σ guard are off when `sigma_fixed` is set (l.798).
  - M1 runs `rough_step(…, "m1")` at the current λ, given z, after P-MALA and before the line draws (l.766–772, 776). It changes θ only; λ is not touched in m1 mode.
  - n is `length(y)`, the same n that ℓ_n uses.
- **Starts:** `LAMBDA_MULT·ℓ_n`, i.e. 1.01ℓ_n and 10ℓ_n in the smoke. That is 0.505× and 5× the prior mean, far into the tails, because the prior's relative sd is a_n^{−1/2} ≈ 1.7% at n = 500. λ is held through the 200 warm sweeps; the first Block 3 draw then returns it to ≈ 2ℓ_n. This affects initialisation only; it is the dispersed-start design.
- **Verdict:** ✓ exact as a law. The M1-with-λ-sampled kernel is pending the FS-03 test (task 2). This is menu row 5 (PHASE_A_FINAL prop:v5, Theorem II).

### Harness reader and runner (paths my priors use)
- `share_below_ell` uses the same ℓ_n for every prior. The fixed-σ log-lik and the NA σ-ESS are handled (`esz` returns NA on a constant trace).
- `sigma_oracle` = mean_i s(u_i)·φ(z_τ), with s(u) = (1 + u²)/4: correct for the Normal design (E ρ_τ(ε − q_τ) = s·φ(z_τ)).
- Notes (not errors):
  - `lambda_center` (P5, P6) is defined in harness_priors.R but never read by harness_run.R. It is dead; the starts come from LAMBDA_MULT.

### Gaps list (T25)

| # | Prior(s) | Gap | Type | Basis |
|---|---|---|---|---|
| A-1 | G, P1, P2 | σ learned, with the prior on raw λ independent of σ, and κ = 1e-4 on raw λ; the theorems are stated for σ₀λ | **1** | D4 learned-σ clause (HQ 12-03); P1 and P2 are cor:A1L's object. Not unit-equivariant; stated. |
| A-2 | P5 | σ fixed at the oracle σ_or(n, τ), built from the design's noise law; the prior is on raw λ, so the unit-scale constant is κ_u = σ_or·κ | **1** | PLAN_FINAL §4b Q2 (soft floor: σ fixed only); SF register FS-01/FS-02. Labelled an ORACLE pilot setting, not a product default. |
| A-3 | P5 | M1 (Block 1d) in an arm where λ is sampled, beyond E25(b) | **1, conditional** | HQ PLAN_FINAL §4c FS-03: OK if the exactness test in the actual configuration passes. Test = task 2, **pending**. |
| A-4 | all | The sweep adds ASIS, line draws and (P5) M1 to `sec:algo`'s S1–S6 | **1** | Exact kernels, same target (tests 10, 11, 13; FS-03 for M1 with λ sampled). |
| A-5 | P1, P2, P5 | The theorems are asymptotic; at κ = 1e-4 the onset is far above n ≤ 4000 (prop:P12 remark; prop:v5(f)). At these n P5's soft floor is not exercised: p_n ≤ e^{−0.193 a_n} | **1** | Pilot accuracy is an empirical question (SF register FS-07). |
| A-6 | P1 | Not on the round-1 menu (PLAN_FINAL D5 dropped it, citing prop:B) | not a code gap | Run on Felipe's instruction. Its theory is EXISTING, see task 3. |

**Type-2 gaps: none found.** One **guard proposal** for the ED head (not a gap today):
- The manifest may override `sigma_mode` for any prior. A row with P5 (or P6) and `sigma_mode = "learned"` would run a soft-floor prior with σ learned, which PLAN_FINAL §4b Q2 explicitly does not accept. The SF register (W1) also notes that `hyper = "fixed"` has no such guard.
- Proposed one-line diff to `harness_run.R`, after `sig_mode` is set:
  ```r
  if (task$prior %in% c("P5", "P6") && sig_mode != "fixed") stop("soft-floor priors (P5, P6) run with sigma fixed only (PLAN_FINAL 4b Q2)")
  ```
- The opposite override (P1/P2 at a fixed σ) is covered: Theorem I / cor:A1 / prop:P12(c) hold at any fixed σ₀.

Robustness note (efficiency only; exactness is unaffected):
- `rtgamma_lower`'s tangent envelope (l.506) stalls when ℓ_n sits just past the conditional mode (a proposal rate near 0). This is the reason RP got `rtgamma_lower_rp`.
- For P1/P2 this needs the floor to bind at the conditional mode. In v1 the floor share was 0 everywhere, so this is not expected. It is worth watching in `seconds` if a design pushes λ to the floor.

### P5 with σ learned (ED head's question, 12-04, after HQ's like-for-like ruling)

**Can it run?** Technically yes. P5 uses `hyper = "fixed"`, which has no σ guard; only the `"rp"` hyper refuses learned σ (l.665).
- A manifest row with `prior = P5, sigma_mode = learned` would run without error.
- Block 3 and ASIS do not involve σ under prior_scale `"none"`, so the sampler would target a well-defined posterior: Gamma(a_n, a_n/(2ℓ_n)) on raw λ, independent of σ ~ IG(0.1, 0.1).

**Why it doesn't run.**
- **No theorem.** Theorem II (PHASE_A_FINAL thm:II, prop:v5(d)) is proved at a fixed σ₀ only, over A/B ∩ (T).
- **HQ ruling.** PLAN_FINAL §4b Q2: "soft-floor prototypes: σ fixed only, until a theorem covers learned σ with a soft floor … NOT accepted as a type-1 gap, because no theorem backs it."
- **Status.** Running it would be a gap with no accepted type, i.e. type 2 by default. Its results could not be presented as covered. At most they could be an explicitly labelled exploratory arm, and that needs a ruling.
- **Comparison with the hard-floor arms.** They are covered both ways: σ learned by cor:A1L, σ fixed by cor:A1 and Theorem I.

**What it would take** (my reading of the route; Theory must confirm):
1. **Theory.** A learned-σ version of Theorem II, i.e. a soft-floor analogue of cor:A1L / thm:AL.
   - The natural route mirrors T-11's learned-scale argument. Lemma `lem:scaleloc` localises σ's posterior to a compact [s_−, s_+] on {Q_* ≤ Hn}, up to mass e^{−n}, and the fixed-scale argument is run at the endpoints.
   - With a soft floor, the sub-floor mass p_n of the unit-scale penalty σλ must stay super-small uniformly over σ ∈ [s_−, s_+]. Since the prior is on raw λ, that means G_n(λ < ℓ_n/s_−) must satisfy Λ3S.
   - For P5 this looks plausible: the Chernoff bound gives e^{−ψ(x) a_n} at any level x < 1 below the mean. But it would need a proof, with (M) or (T) handling the scale, and then the T23 protocol: council and judge.
2. **Approval.** Felipe + TD + HQ accept the result, and HQ lifts the §4b Q2 restriction.
3. **Engineering.**
   - an exactness test of P5's configuration with σ learned (the FS-03 test is at σ fixed; it would need a σ-learned twin with an IG reference);
   - the guard proposed below changed from "refuse" to "allow".

Until then the guard below should make the harness refuse it.

## 2026-12-04: task 3, P1 configuration

**Entry confirmed** (above).

**Signed-off basis:**
- test 11 (a): the truncated-Gamma block;
- test 11 (b): P1's (θ, λ) block + ASIS against an exact reference;
- test 11 (c): the sampler with the p2 hyper. It uses the same `flr` branch; the only difference is b.

**Theory that covers P1** (T-11 at frozen cf5d81e):
- **prop:P12(a)–(c):** P1 satisfies L1 and L3, has floor-order window mass ≥ ½, and so has the rate of Theorem 1 at any fixed σ₀ (cor:A1(a); also Theorem I of PHASE_A_FINAL: Λ0, Λ3H, Λ1).
- **cor:A1L:** the same rate with σ learned, which is the harness default (under (M), or a uniformly integrable check loss).
- **What it excludes:** prop:P12(d) and prop:B. P1 has no faster rate at a fixed scale, which is why the menu dropped it. Its headline rate is PROVED, EXISTING.

## 2026-12-04: tasks 2 and 4, scripts committed (327c74d); NOT submitted

**`fs03_test.R` + `fs03.slurm` (8 tasks).** The FS-03 exactness test of P5's configuration in the merged sampler, against an exact accept–reject reference.

- **Configuration:**
  - n = 10, k = 2, σ₀ = 0.25;
  - harness base_args: init `"data"`, warm 200, ASIS `"fixed"` (q = 4), line draws (6 in burn-in, then the rule), sqrt kernel, δ frozen;
  - start at 5× the prior mean;
  - 200k sweeps, 10k burn-in.
- **Regimes:**
  - A: a0 = n log(en) at n = 10, i.e. 33.0, so λ is genuinely sampled;
  - B: a0 = a_500 = 3607;
  - C: a0 = a_2000 = 17,202.
  - λ̄ is set so that the accept–reject acceptance is 0.02.
- **Reference:** θ = y − ALD noise, λ ~ Gamma(a0 + m, b0), accepted w.p. e^{−λU}, giving 2.5e5 iid draws.
- **Variants:**
  - correct M1 (A at τ 0.5 and 0.3; B; C);
  - the rough-`"none"` twin (A);
  - WRONG `test_rough_wrong = "qjac"` (A, B);
  - WRONG M1 run at 2λ (A).
- **Gates (pre-registered in the file header):**
  - correct: max z < 4 over the θ means and sds, E λ and E U, with σ held, M1 called once per post-warm sweep, and λ moving;
  - WRONG: max z > 8.
  - Each task exits 0 iff its gate passes.
- **Estimate:** about 0.1–0.3 core-h per task, ≤ 2.5 core-h in total (wall limit 1:30 each).

**`g_floor_read.R` + `g_floor_read.slurm` (1 task).** A free read of the v1 G outputs (`E-T21-P2-20261203/out/G_*.rds`, 24 files) and the G5 outputs (`out_g5/`, 12 files). Per cell it reports min λ/ℓ_n, the share below ℓ_n and below 1.01 ℓ_n, q0.001 and the median. Estimate < 0.05 core-h.

Parse checks only (PC). Pending: Sol review (task 5), then the ED head stages and submits.

## 2026-12-04: task 5, Sol readiness review of 327c74d (gpt-6.2-sol, high): verdict NOT READY; findings and decisions

Sol confirmed the four prior laws as stated: parametrisation, the P2 rate n^{-3} applied once, truncation, start clamps, the ASIS Jacobian, P5 unrestricted, M1 at the current λ before the line draws. It also confirmed the FS-03 reference is exact for its target, the n = 10 path has no deterministic stop, and the pins match.

| # | Sol | Finding | Decision |
|---|---|---|---|
| S1 | BLOCKER | A P5 manifest row can override to σ learned (and to rough "none") | **σ: ACCEPT.** The `harness_run.R` guard diff above goes to the ED head (harness file, not mine). **rough "none": REJECT as a blocker.** P5 without M1 is the plain exact sweep; it changes mixing only, and the resolved setting is stored in the RDS. It should be labelled, not refused. |
| S2 | BLOCKER | FS-03 is toy scale: n = 10, one q = 4 projector, σ₀ = 0.25, calibrated b0 | **PARTLY ACCEPT.** M1's exactness is structural: a fixed projector, Jacobian n − q, the conditional on z and λ. It does not depend on n, σ₀ or b0. An exact reference at the production n (500+) is not feasible. **Fixed in v2:** regime D (n = 24) cycles three spline projectors q ∈ {4, 5, 6} one per sweep, as production does; B and C keep the production a_n magnitudes. **Offered to the ED head (optional, compute):** a production-size no-shift twin, i.e. P5 smoke rows with rough "none" (8 tasks). Posterior means and λ should agree with P5-M1 within MC error. |
| S3 | MAJOR | The WRONG controls' power is unverified (attenuation by the other kernels); E λ is weak when the prior is concentrated; calibration differs across variants | **ACCEPT, fixed in v2:** (1) a one-step invariance check of M1 on 1e5 exact iid reference states (z drawn exactly), with paired z on θ means, θ squares, U and log U and no MCMC attenuation; the WRONG gate is now this check (> 8), and chain-level power is reported. (2) The conditional PIT of λ given U in the chain (correct gate < 4). (3) Calibration, reference and chain seed are shared by all variants of a (regime, τ). (4) The penalty's pull on U is reported (E U against the likelihood-only mean). |
| S4 | MAJOR | `rtgamma_lower` envelope stall just above the mode (P1/P2) | **FORWARD to the ED head** (harness sampler). Efficiency only; exactness is unaffected. Not expected in the smoke (v1 floor share 0; the G free read will confirm). If any P1/P2 cell shows floor activity, switch to `rtgamma_lower_rp`'s branch rule in a new-name snapshot, with a test 11(a) case just above the mode. |
| S5 | MAJOR | `harness_run.R`: a caught error exits 0, a re-queue skips the error RDS, and the rename is unchecked | **FORWARD to the ED head** (harness runner). Reasonable fix: a non-zero exit after saving the error record; skip only RDS files with `is.na(error)`; check `file.rename`. |
| S6 | MAJOR | G reader: silent partial or duplicated roster; missing case pools | **ACCEPT, fixed in v2:** directories must exist; the roster is checked (24 G, 12 G5); duplicates, missing case or chain, and bad draws stop the read; labelled v1 / pre-H01. |
| S7 | MINOR | Median of medians and min of chain quantiles; σ coverage | **ACCEPT, fixed:** pooled quantiles; chains with σ counted. |
| S8 | NOTE | MC calibration: 110 checks; 50 batches | **ACCEPT:** z at 25 and 100 batches is reported; the gate stays at 50, as pre-registered. The draw_z clamp is the sampler's documented guard (out of FS-03's scope). |

FS-03 is now **v2: 10 tasks** (adds D M1 and D WRONG qjac), estimated ≤ 3 core-h (wall limit 1:30 each). The gates were rewritten in the file header before any submission.

## 2026-12-04: Sol re-check of 13be42a: verdict NOT READY (2 MAJOR, 1 MINOR); decisions, fixed in the next commit

| # | Sol | Finding | Decision |
|---|---|---|---|
| R1 | MAJOR | G reader: the file count plus unique keys can pass with a stale file under a different key | **ACCEPT, fixed:** the observed key set must equal the producer's roster exactly (proto1_tasks / proto1g5_tasks: 24 G, 12 G5), and per-file n and b0 (G 1e-3, G5 5e-4) are checked. |
| R2 | MAJOR | WRONG power unverified: U and log U need not track amplitude when Dp ≠ 0 | **ACCEPT, fixed:** the move's own s = log‖(I−P)θ′‖ − log‖(I−P)θ‖ is now a paired statistic in the one-step check. E s = 0 exactly under a π-reversible group move. A wrong Jacobian tilts it by e^{−s}; my rough estimate is a shift of about σ_s of a paired sd, i.e. z ≈ 50–100 at N = 1e5. Power per WRONG cell is verified by the run itself, because each WRONG gate requires one-step z > 8. |
| R3 | MINOR | `draw_z` clamps; the squares were centred on the same draws | **ACCEPT, fixed:** clamp hits are counted and reported, and the squares are centred on held-out reference draws (N_ONE+1..N_REF). |
| — | — | The 90-minute limit is untimed for D | Wall limit raised to 2:30. The estimate stays ≤ 3 core-h for the 10 tasks (the limit is a cap). |

Two Sol passes are done. The remaining open item is empirical (the measured power), and the gates themselves measure it. I stop the review loop here and report to the ED head.

## 2026-12-04: results of jobs 3076442 (FS-03 v2.1) and 3076443 (G floor read)

**FS-03, job 3076442: did not run (my bug). No gate was evaluated.**
- Sourcing the sampler into globalenv overwrote the test's `n`, `tau` and `a0` with the sampler's settings block (500, 0.5, 1). The logs show `n 500 … a0 1.0000 … prior CV 1.0000` for every task, and τ 0.50 for the τ = 0.3 task.
- At n = 500 the accept–reject batch is 2.5e8 doubles, so all 10 tasks ended OUT_OF_MEMORY after 38–49 s (exit 137). Total cost about 0.12 core-h.
- **Fix: v2.2 (9ffc4fb).** The constants are now set after the sampler is sourced, with an assert on n, τ, a0 and m. That is the only change; the gates are unchanged. I checked the sampler's top-level names: only n, tau and a0 collide with the test's variables.
- Resubmission of 10 tasks is needed.

**G floor read, job 3076443: COMPLETED** (7 s). This is v1 evidence, pre-H01 kernel, retained draws only. The roster was exact: 24 G, 12 G5.

| arm | cell | n | min λ/ℓ_n | share < ℓ_n | pooled q0.001 | pooled median λ/ℓ_n |
|---|---|---|---|---|---|---|
| G | VS n1000 s1 / s2 / s3 | 1000 | 1.415 / 1.218 / 1.475 | 0 / 0 / 0 | 1.78 / 1.68 / 1.73 | 3.14 / 2.99 / 3.15 |
| G | S n1000 s1 / s2 / s3 | 1000 | 2.236 / 1.993 / 1.828 | 0 / 0 / 0 | 2.80 / 2.38 / 2.55 | 5.53 / 4.69 / 5.02 |
| G | VS n4000 s1 | 4000 | **0.251** | **1.000** | 0.300 | **0.457** |
| G | S n4000 s1 | 4000 | **0.263** | **1.000** | 0.304 | **0.457** |
| G5 | S n1000 s1 / s2 / s3 | 1000 | 3.13 / 2.79 / 2.92 | 0 | 4.36 / 3.49 / 3.84 | 9.29 / 7.62 / 8.26 |
| G5 | S n4000 s1 | 4000 | 0.422 | 0.970 | 0.491 | 0.774 |

Overall G: 160,000 of 480,000 retained draws are below ℓ_n, all of them at n = 4000.

**Reading.**
- **At n = 1000, P1 ≡ G numerically.** G never goes below ℓ_n: the minimum is 1.22 ℓ_n and the median is 3–5.5 ℓ_n. P1's posterior is G's conditioned on λ ≥ ℓ_n, so the two coincide.
- **At n = 4000 they do NOT coincide.** G's whole posterior sits at about 0.46 ℓ_n, so the floor removes all of it and P1 is a genuinely different arm there. G's posterior median λ/ℓ_n falls from about 3–5 at n = 1000 to 0.46 at n = 4000; G's λ grows more slowly than n^{2.5}.
- **The smoke's n = 2000 lies between** and is not covered by this read. The smoke's `share_below_ell` for G will show it.
- **Consequence for S4** (the `rtgamma_lower` envelope stall just above the conditional mode). Under P1 at large n, the λ conditional's untruncated mode sits below ℓ_n, so the floor binds. If, through the θ feedback, P1's chain settles with the conditional mode just under ℓ_n, the envelope rate s = rate − (shape − 1)/ℓ_n approaches 0 and the draw stalls. **Upgrade S4 from "not expected" to "possible for P1 (and P2) at n ≥ ~2000".** Watch the P1/P2 `seconds` in the smoke.
- The v1 note "the floor never binds; floor share 0 everywhere" was about P2, P3 and P4. G's own posterior would have violated the floor at n = 4000.

## 2026-12-04: FS-03 job 3077562 refused by the checksum pin
- **What happened:** all 10 tasks exited 3 within 1 s, with no compute. The harness sampler in `code/` had been replaced by the S4 patch (563a700, sha256 efff9055…), and `fs03.slurm` pinned the old 597fbcf0. The pin did its job.
- **Why re-pinning is safe:** the patch changes only `rtgamma_lower`'s branch condition, i.e. the envelope applies only when ℓ ≥ ~1 sd past the mode. The law is unchanged. P5's path (hyper "fixed") never calls `rtgamma_lower`.
- **Action:** `fs03.slurm` is re-pinned to efff9055…. Resubmission needed (10 tasks).

## 2026-12-04: FS-03 v2.2 results, job 3077648: ALL 10 GATES PASS

Run on the harness sampler efff9055… (a745240 + S4 patch 563a700) and the H01 kernel ce4cf22c…. All 10 tasks COMPLETED with exit 0, in 1:33–2:53 wall each, about 0.33 core-h in total, peak RSS ≤ 0.85 GB. Test constants verified in the log: n 10/24, the a0 of each regime, and τ 0.5/0.3. draw_z clamp hits: 0 in every task. Burn-in end line q: 6 (n = 10), 20 (n = 24).

| # | variant | a0 | λ̄ = 2ℓ | one-step max z (s z) | chain max z (nb 25/50/100) | PIT z (mean / sq) | gate |
|---|---|---|---|---|---|---|---|
| 1 | A τ.5 M1 | 33.0 | 0.263 | 1.06 (0.20) | 2.27 / 2.37 / 2.26 | 1.38 / 1.00 | **PASS** |
| 2 | A τ.5 twin, rough none | 33.0 | 0.263 | 1.06 (0.20) | 2.10 / 2.23 / 2.15 | 1.61 / 1.57 | **PASS** |
| 3 | A τ.5 WRONG qjac | 33.0 | 0.263 | **58.89** (58.89) | 56.70 / 59.05 / 59.59 | 25.51 / 23.65 | **PASS** (fails as required; chain power yes) |
| 4 | A τ.5 WRONG M1 at 2λ | 33.0 | 0.263 | **133.86** (131.55) | 158.74 / 160.43 / 150.57 | 66.16 / 62.09 | **PASS** (fails as required; chain power yes) |
| 5 | A τ.3 M1 | 33.0 | 0.224 | 2.29 (1.83) | 2.63 / 2.94 / 2.71 | 1.31 / 1.47 | **PASS** |
| 6 | B τ.5 M1 (a_500) | 3607 | 0.306 | 2.08 (0.07) | 2.33 / 2.65 / 2.55 | 1.20 / 0.61 | **PASS** |
| 7 | B τ.5 WRONG qjac | 3607 | 0.306 | **58.67** (58.67) | 57.62 / 60.06 / 60.26 | 3.70 / 3.34 | **PASS** (fails as required; chain power yes) |
| 8 | C τ.5 M1 (a_2000) | 17202 | 0.305 | 1.55 (0.37) | 2.38 / 2.47 / 2.57 | 0.30 / 0.14 | **PASS** |
| 9 | D τ.5 M1 (n 24, q 4/5/6 cycled) | 100.3 | 0.067 | 2.52 (0.01) | 2.40 / 2.27 / 2.32 | 1.80 / 1.46 | **PASS** |
| 10 | D τ.5 WRONG qjac | 100.3 | 0.067 | **29.72** (29.72) | 21.18 / 22.00 / 21.79 | 10.31 / 9.68 | **PASS** (fails as required; chain power yes) |

**Teeth.**
- The penalty pulls E U to 0.49–0.77 of its likelihood-only value, so it binds on θ.
- The reference's Rao–Blackwell E λ agrees with the plain mean to ≤ 5e-4 relative.
- In the correct variants the M1 moves are live: mean |s| is 0.14–0.26.
- The WRONG Jacobian lowers E U by 6.4% in one step, and by 6–10% at chain level. M1 at 2λ lowers E U by 16% in one step and 20% in the chain.

**Verdict:** FS-03 exactness test PASSED in the actual configuration: `hyper "fixed"`, a0 at P5's n = 500 and n = 2000 magnitudes, σ fixed, M1, line draws with the line rule, ASIS, data start, δ frozen, cycled projectors (D). This discharges the condition of HQ PLAN_FINAL §4c (FS-03) for P5 (Gg). Type-1 gap A-3 is now accepted, not conditional.

**Scope note** (from the Sol review, S2): this is a toy-n test. M1's exactness does not depend on n, σ₀ or b0, and the production-size no-shift check (P5 with rough "none" against P5 + M1) is in the smoke (ED 8636173).

## 2026-12-04: E32 (Felipe: P5 may learn σ, type 1): FS-03s σ-learned exactness test written (fs03s_test.R + fs03s.slurm, 10 tasks); NOT submitted

- **Configuration:** P5's actual configuration with σ LEARNED, i.e. Block 4, IG, `sigma_fixed = NULL`, on the harness sampler at 6dffccb (sha256 0f6cc26d…, pinned). It reuses FS-03 v2.2: regimes A–D, accept–reject at 2% acceptance, shared calibration and seeds.
- **The σ prior in the test is IG(5, 1.25), not the production IG(0.1, 0.1).** In the toy (n = 10/24, θ with n free coordinates) the data barely identify σ, so under IG(0.1, 0.1) the posterior of σ is essentially that prior: median about 170, E σ infinite, and every moment check void. This follows tests 10(g), 11(c), 14(c) and H03, which used IG(5, 2). Block 4 is the same code for any (a_σ, b_σ).
- **Reference:** σ from its prior, θ = y − ALD(σ) noise, λ ~ Gamma(a0 + m, b0), accepted w.p. e^{−λU}. This gives exact iid draws (θ, λ, σ). The Rao–Blackwell E σ is printed as a check.
- **Checks:**
  - one-step M1 on exact states (now at each state's σ);
  - one-step **Block 4** on exact states (σ′ given θ and z);
  - the chain against the reference (θ, λ, U, σ mean and sd);
  - the PITs of λ given θ and **σ given θ ~ IG(AS + n, BS + R(θ))** on the end-of-sweep states.
- **WRONG controls:**
  - **"qjac"** (A, D): the M1 Jacobian error.
  - **"sigma_ps"** (A, B): the σ–λ coupling error. Block 4 draws σ with the Park–Casella coupling (rate + λ‖Dθ‖₁, shape + m) while the λ prior stays on raw λ, i.e. a prior-scale mismatch between the blocks.
  - The brief's examples ("σ update ignoring λ", "λ_eff from the previous sweep") are not errors under prior scale "none": the correct σ update does not involve λ, and λ_eff = λ is the current state at each sweep's start. The scale mismatch is the live coupling error.
- **Gates (pre-registered in the header):**
  - correct: every one-step, chain and PIT z < 4, plus the checks;
  - qjac: one-step M1 z > 8;
  - sigma_ps: one-step Block 4 z > 8;
  - chain power reported.
- **Estimate:** about 0.4 core-h (v2.2 took 0.33 core-h; Block 4 adds little); wall limit 2:30.

## 2026-12-04: FS-03s results, job 3082480 (σ learned, E32): ALL 10 GATES PASS

The job was submitted by the ED head; I read the logs from the ED head's copy in `results/fs03s_3082480/`. All 10 tasks COMPLETED with exit 0, in 80–152 s each.
- Sampler 0f6cc26d (harness at 6dffccb) and kernel ce4cf22c, as pinned.
- σ ~ IG(5, 1.25), as accepted by the ED head.
- draw_z clamp hits: 0, except 1 of 1e6 in task 4.
- Burn-in σ guard: 0 firings, except 1 in each D task (burn-in only).
- σ ESS 18k–43k, λ ESS 190k–200k, U ESS 30k–65k.

| # | variant | one-step M1 max z | one-step Block 4 max z | chain max z (nb 25/50/100) | PIT λ / σ (max) | gate |
|---|---|---|---|---|---|---|
| 1 | A τ.5 M1 | 2.39 | 0.31 | 2.12 / 2.33 / 2.35 | 0.52 / 0.70 | **PASS** |
| 2 | A τ.5 twin, rough none | 2.39 | 0.31 | 2.24 / 2.38 / 2.24 | 1.24 / 0.73 | **PASS** |
| 3 | A τ.5 WRONG qjac | **53.10** (s z 53.1) | 0.61 | 50.95 / 52.23 / 50.72 | 26.25 / 0.88 | **PASS** (fails as required; chain power yes) |
| 4 | A τ.5 WRONG σ_ps (σ–λ coupling) | 3.36 | **191.13** (E σ′ +21.5%) | 166.52 / 170.30 / 197.02 | 1.18 / 265.64 | **PASS** (fails as required; chain power yes) |
| 5 | A τ.3 M1 | 1.86 | 1.67 | 2.24 / 2.14 / 2.23 | 0.23 / 0.94 | **PASS** |
| 6 | B τ.5 M1 (a_500) | 1.77 | 0.50 | 2.31 / 2.18 / 2.28 | 1.95 / 0.24 | **PASS** |
| 7 | B τ.5 WRONG σ_ps | 1.64 | **201.94** (E σ′ +22.8%) | 150.38 / 166.99 / 179.32 | 1.68 / 265.67 | **PASS** (fails as required; chain power yes) |
| 8 | C τ.5 M1 (a_2000) | 2.31 | 0.58 | 3.01 / 3.22 / 3.14 | 2.02 / 0.50 | **PASS** |
| 9 | D τ.5 M1 (n 24, q 4/5/6 cycled) | 2.13 | 1.71 | 2.74 / 2.59 / 2.41 | 0.26 / 1.76 | **PASS** |
| 10 | D τ.5 WRONG qjac | **29.79** (s z 29.8) | 1.27 | 19.64 / 19.46 / 20.78 | 9.68 / 0.47 | **PASS** (fails as required; chain power yes) |

**Checks of the reference.** The Rao–Blackwell E λ and E σ agree with the plain means to within about 1e-3 relative. With σ learned, the penalty pulls E U to 0.36–0.55 of its likelihood-only value, and corr(σ, U) is 0.24–0.56: σ and the roughness are genuinely coupled through θ in this test.

**Largest correct-variant z:** 3.22 (C, chain, the U mean at z 2.91), under the gate of 4. At 25 and 100 batches it is 3.01 and 3.14. All other correct-variant z are ≤ 2.74.

**Verdict.** FS-03s PASSED: P5's actual configuration with σ learned (`hyper "fixed"`, large a0, Block 4, M1, line draws, ASIS, data start, δ frozen, cycled projectors) is exact. Both M1 and Block 4 leave π invariant on exact states. The WRONG Jacobian and the WRONG σ–λ coupling fail by z 30–200.

**A-2 updated (E32, Felipe 12-04, "If possible yes"):** P5 with σ learned is a **type-1 gap**, as for P1/P2 (the prior on raw λ independent of σ; Theorem II is proved at fixed σ₀ only). Its sampler condition is discharged by this test. Learned-σ P5 is the production arm in selection; fixed-σ P5 is secondary (fallback only, after HQ approval).
