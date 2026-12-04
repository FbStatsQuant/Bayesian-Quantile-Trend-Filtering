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
