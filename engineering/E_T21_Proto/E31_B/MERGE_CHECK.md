# E31 Lead B: merge check and code ↔ definition check for P3, P4, P6 (harness a745240)

By reading only (no R run on the PC except parse checks). The runtime evidence is the check job in `STAGING.md` (repro + tests 11, 14, 15, 15B).

## 1. Merge check: VERDICT CLEAN

Files: base `9f2476f:engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` (sha256 `2d179ae9…`), P3 copy at 1faca4d
(`209e012a…`; its non-test code is b1dc6ea's, `6c588d59…`, which G2 signed off: the b1dc6ea → 1faca4d diff touches `test_p3` only), RP copy at
2e38c44 (`2aed4b92…`), merged `_h.R` (`597fbcf0…`).

- `git merge-file -p p3 base rp` reproduces exactly the 4 conflicts named by the ED head (header, the `flr`/`rp`/`stopifnot` block, the
  start block, the Block 3 λ branch). Everything else merged automatically.
- `diff` of that conflicted merge against `_h.R`: the only other change is the signature `order = 2L` (O16 default). The four resolutions
  each keep **both** sides:
  1. header: the P3 paragraph, then the RP paragraph (comments only);
  2. `flr <- hyper %in% c("p1", "p2", "p3")` and P3's `stopifnot(!p3 || rough != "m2")`, then RP's `rp <- identical(hyper, "rp")` and the
     allowed-hyper `stopifnot(hier || p4 || flr || rp || "fixed", …)`. The RP side's `flr` (without p3) is dropped, correctly;
  3. P3's comment on the `flr` start clamp (code identical on both sides), then RP's `rp_guard` and RP start block, unchanged;
  4. the `flr` branch (`rtgamma_lower(a0 + m, b + SD, p4ell)`, code identical on both sides, P3's comment), then RP's `else if (rp)` branch.
- Consequences, checked line by line:
  - `_h.R` = `rp.R` + exactly P3's code edits (`hier` adds p3; `flr` adds p3; the m2 refusal; `test_p3` and its call) + `order = 2L`;
  - `_h.R` = `p3.R` + exactly RP's code edits + `order = 2L`.
  - Every RP edit is gated by `rp` (FALSE under p3) or is a new argument with an inert default (`rp_alpha`, `test_rp_wrong`); the return
    list is the same object (`out` adds `$rp` only under rp). No RP edit draws a random number outside `rp`. So under `hyper = "p3"` the
    merged sampler runs the P3 copy's code path step for step (same RNG stream) → identical output expected.
  - Every P3 edit is gated by `hyper == "p3"` (`hier`, `flr`, the m2 refusal). Under `hyper = "rp"`, `hier` and `flr` are FALSE, as in the RP
    copy → identical output expected.
  - The ordering inside `gibbs_pmala_aug` is right: `p4ell <- 0; p4lp <- NULL` (non-p4), then the RP block sets `p4lp` to the RP ASIS term
    (p4ell stays 0, so ASIS is unrestricted under rp), then `if (flr) p4ell <- floor` (p3 floor). No variable set by one prior is read by the
    other's branch.
- Runtime confirmation: `b_repro.R` (task 1) requires `identical()` on every field: merged vs 9f2476f for fixed, gamma_rate, p1, p2, p4
  (harness P4 settings), fixed/p2 at σ fixed; merged vs the p3 copy for p3 (harness P3 settings); merged vs the rp copy for rp (harness P6
  settings, with and without M1); and `order` omitted vs `order = 2L`.

## 2. Code ↔ definition, per prior

ℓ_n = κ n^{r−1/2}: `p4_floor(n, order, κ) = κ n^{order + 0.5}`, = 1e-4 n^{2.5} at order 2 (r = 3). Harness `ell_n()` is the same formula.
All three use `prior_scale = "none"` (raw λ; hard-coded in `harness_run.R` `base_args`; a table entry cannot override it, a duplicate
argument would error), `order = 2L`, and the H01 kernel (asserted by the runner).

### P3: two-level Gamma, floor on the joint law. MATCHES (G2 configuration)
| Item | Definition (PHASE_A_FINAL row 2; T-11 prop:tlg(b); G2) | Code / harness entry | |
|---|---|---|---|
| law | joint ∝ b^{a+α−1} e^{−b(β+λ)} λ^{a−1} 1{λ ≥ ℓ_n} | `hier` + `flr`: Block 3 `rtgamma_lower(a0 + m, b + SD, ℓ_n)` at current b; Block 3c `draw_b_hyper` = Gamma(a+α, β+λ), untruncated | ✓ |
| (a, α, β) | (1, 1, 1000) (R1 Q3) | `a0 = 1, h_alpha = 1, h_beta = 1000` | ✓ |
| floor | κ = 1e-4 on raw λ | `floor_kappa = KAPPA = 1e-4` | ✓ |
| ASIS | conditional form, b held, η ≥ log ℓ_n | `asis_step(…, a0, b, …, eta_lo = log(p4ell))` | ✓ |
| σ | learned (type-1, cor:A1L) | table `sigma = "learned"` | ✓ |
| start | inside the support | λ₀ = max(LAMBDA_MULT·ℓ_n, 1.01 ℓ_n); b₀ = b0 = 1e-3 (valid start; G2 note H12: E b = 1/(β+ℓ_n)) | ✓ |
| M2 | refused (no test) | table `rough = "none"`; sampler refuses m2 under p3 | ✓ |

### P4: capped Gamma on K(λ) = n λ^{−1/r}, headline only. MATCHES (G1 configuration)
| Item | Definition (row 3; G1) | Code / harness entry | |
|---|---|---|---|
| law | K ~ Gamma(v, β) on K ≤ K(ℓ_n) ⇔ π(λ) ∝ λ^{−v/r−1} e^{−βnλ^{−1/r}}, λ ≥ ℓ_n | `p4_lprior_eta` = −(v/r)η − βn e^{−η/r} (Jacobian incl.); Block 3 independence MH, proposal Gamma(m − v/r, U) on [ℓ_n, ∞), weight e^{−βnλ^{−1/r}} | ✓ |
| v, β, κ | 1, 1 (fixed), 1e-4 | `p4v = 1, p4beta = 1, p4kappa = 1e-4` passed explicitly (code defaults β = log n, κ = 1e-2 not used) | ✓ |
| prior scale | "none" | hard-coded in the runner (G1 note: the sampler does not refuse p4 under "sigma"; the runner must assert it) | ✓ |
| ASIS | floored P4 law in η | `lprior = p4lp, eta_lo = log(ℓ_n)` | ✓ |
| σ | learned (type-1) | `sigma = "learned"` | ✓ |
| start | on the support, ‖Dθ‖₁ > 0 | λ₀ = max(LAMBDA_MULT·ℓ_n, ℓ_n) (min multiplier 1.01); `p4_init_guard` | ✓ |
| a0, b0 | — | `a0 = 1, b0 = 1e-3`: inert under p4 (Block 3, ASIS and the start do not read them) | ✓ |

### P6: ramp-Pareto soft floor (X4). MATCHES SF-RP's reviewed code (2e38c44) and the definition
| Item | Definition (row 6; merged.tex prop:v6, X4) | Code / harness entry | |
|---|---|---|---|
| law | g(λ) ∝ λ^{−1} min{(λ/ϱ)^{a_n}, (λ/ϱ)^{−α}}, no hard floor | Block 3 `rp_lambda_draw`: k₋ = Gamma(m + a_n, U) on (0, ϱ) (`rtgamma_upper`), k₊ = Gamma(m − α, U) on [ϱ, ∞) (`rtgamma_lower_rp`), weights from `rp_log_I` (I₋ = ϱ^{−a_n}Γ(m+a_n)U^{−(m+a_n)}P(<ϱ), I₊ = ϱ^{α}Γ(m−α)U^{−(m−α)}P(>ϱ)); U = 0 laws (proper iff m < α) checked by hand | ✓ |
| knee | ϱ = 2ℓ_n | `rp_knee` = 2·p4_floor(n, order, floor_kappa), `floor_kappa = 1e-4` | ✓ |
| ramp | a_n = n log(e n) | `rp_ramp(n) = n * log(exp(1) * n)` (not a parameter: cannot drift) | ✓ |
| tail | α = 1 | `rp_alpha = 1` | ✓ |
| ASIS | log g(e^η) + η | `rp_lprior_eta`: a_n(η − log ϱ) below, −α(η − log ϱ) above; `eta_lo = log(0) = −∞` | ✓ |
| σ | FIXED (Theorem II) | table `sigma = "fixed"` → σ_or(n, τ) (oracle pilot setting; Gaussian designs only, asserted); sampler refuses rp without `sigma_fixed` | ✓ |
| M1 | HQ OK in soft-floor arms, conditional on an exactness test in the actual configuration | table `rough = "m1"`; test 15B (FG-3) | ✓ pending 15B |
| start | — | λ₀ = LAMBDA_MULT·ℓ_n (1.01ℓ_n … 3000ℓ_n; the knee is 2ℓ_n, so starts straddle it); guard ‖Dθ‖₁ > 0 | ✓ |
| a0, b0 | — | `a0 = 1, b0 = 1e-3`: inert under rp | ✓ |

## 3. Theorem–code gaps (T25). **No type 2.**

| # | Prior | Gap | Type | Justification |
|---|---|---|---|---|
| B-1 | P3, P4 | σ learned; Theorem I at fixed σ₀ | 1 | T25(2) pragmatic choice; cor:A1L (learned σ under (M)) as supporting theory; G1/G2 record it |
| B-2 | P6 | σ fixed at the oracle σ_or(n, τ), a pilot setting, not a product default; P6 is therefore not like-for-like with the σ-learned arms unless a manifest row overrides `sigma_mode` | 1 | Theorem II is at fixed σ₀; a product σ₀ rule is not set. The harness allows all priors at fixed σ for a like-for-like run |
| B-3 | P6 | M1 in a sampled-λ arm; `sec:algo`'s sweep has no roughness move (FS-03) | 1 | M1 is an exact θ group move at fixed λ (test 13); HQ OK conditional on test 15B (FG-3) |
| B-4 | P3, P4, P6 | Theorems are asymptotic (n ≥ n₀); at the smoke n (500, 2000) the floors/knee are not exercised (P6 sub-knee mass ≈ e^{−5490} at n = 1000, FS-07); P3's window bound needs ℓ_n ≥ β, false at n = 500 (ℓ_n ≈ 559) | 1 | Accuracy at practical n is the empirical question the selection answers; G2 note |
| B-5 | P6 | Numerical guards of the exact draws: a rounding miss within 1e-10 of the truncation point nudged inside, else stop; scalar k₊ branch truncated at e^{−800} (never used at these n) (FS-05, SF-11) | 1 | `D:num` class of `sec:algo` |
| B-6 | P4 | Block 3 is an independence MH with the exact invariant law, not tab:sampler's exact draw | none | G1: a different exact kernel, not a theory gap |
| B-7 | P3, P4, P6 | ASIS q grid, line draws (cap fix), δ adapted in burn-in then frozen, warm-up with λ held | none | exact kernels / burn-in only; signed off with the cap fix |
| B-8 | P6 | **σ learned** (IG(0.1, 0.1)) under the soft floor; Theorem II is at fixed σ₀ and has no learned-σ version | 1 (E32) | Felipe 12-04 (E32): accepted as type 1, as for P1/P2 and as in Large Prior. Kernel exactness with σ learned verified by test 15C (job 3082481: parts C and D, all gated runs as pre-registered; LOG.md). Production arm in selection; fixed-σ P6 secondary |

**Open gates (evidence, not gaps):** FG-1 (test 15, test 11, repro on the merged file: this job), FG-2 (H01 check: the ED head's), FG-6
(TD statement-level sign-off for rp: TD paused), FS-06 (below).

**B-2 update (HQ like-for-like ruling, 12-04; ED 5632718, 9d49428):** every hard-floor arm (G, P1–P4, so P3 and P4) now also runs at
σ fixed at the same oracle value, and the reader keeps the σ modes apart. So P6 has like-for-like comparators at fixed σ; B-2's comparability
note is resolved. P3 and P4 at σ fixed are inside Theorem I as stated (fixed σ₀), with no σ gap at all.

### P6 cannot run with σ learned

- **Code.** The merged sampler refuses it: under `hyper = "rp"`, `stopifnot(…, !is.null(sigma_fixed), …)` (`_h.R`, the RP constants block).
  A manifest row with `prior = P6, sigma_mode = learned` stops with an error, which the runner records as a failed task.
- **Theory.** Theorem II (the soft-floor theorem) is at fixed σ₀. There is no learned-σ version for a soft floor. HQ has **not** accepted
  learned σ under P6 as a type-1 gap (unlike B-1 for the hard floors, where cor:A1L supports it). PHASE_A_FINAL l.689 records only an
  unsketched, OPEN expectation that a learned-scale soft floor needs sub-floor mass of order e^{−(1+η) n log n}. P6's exact mass is
  e^{−(log 2) n log(en) + O(log n)}, with log 2 < 1, so P6 would not meet that rate if it were the requirement. This decides nothing, but it is
  a warning sign.
- **What lifting it would take** (in order of what decides it):
  1. *Theory.* Either a proved learned-σ soft-floor result (a Theorem II analogue of cor:A1L, stating the sub-knee mass P6 needs when σ
     is learned), or, failing that, acceptance as a **type-2** gap under T25(3): the Fable adviser, the Astra adviser, HQ and Felipe. TD is
     paused, and T27 puts the learned-σ work (B2) on hold, so neither route is quick.
  2. *Code* (small, once 1 allows it). Drop `!is.null(sigma_fixed)` from the rp `stopifnot`. Under `prior_scale = "none"`, λ's conditional
     does not involve σ, and Block 4 (σ | θ, z) does not involve λ's prior, so no kernel line changes. The knee stays 2ℓ_n on raw λ.
  3. *Test.* A test 15 (d)/15B variant with σ ~ IG(a_σ, b_σ) learned, against an exact accept–reject reference that includes σ (as test
     14(c) did for P3), with WRONG controls. Then the repro check, and a new harness table entry (or the manifest override).

## 4. Readout caveat for P6 (FS-06), advisory for the harness reader

Under α = 1 the posterior of λ keeps the prior's λ^{−2} tail: E[λ | y] = ∞. `harness_read.R` reports `rhat_lambda` and `ess_lambda` on raw λ
(moments of an infinite-variance functional). The tail mass is ~e^{−Δ} with Δ the check-loss gap of the best polynomial fit (hundreds of
nats), so 20,000 draws never see it and the numbers are usable in practice; but for P6 the λ diagnostics are better read on log λ (or
rank-normalised). Proposal to the ED head: add `rhat_loglambda` / `ess_loglambda` columns (computed from `lambda_post`, no rerun needed).

## 5. Harness notes (no change needed for correctness)

- `harness_priors.R` comment "the floored priors clamp to ≥ 1.01 ℓ_n": P4 clamps to ≥ ℓ_n. Moot, since the smallest start is 1.01 ℓ_n.
- FS-10 / G-1 / RP-5 (kernel identity) are closed for the harness: `harness_run.R` asserts the H01 marker and stores kernel and sampler md5s.
- RP-9 (a0, b0 shown under rp): the harness result does not record a0/b0, so nothing suggests a Gamma prior for P6.
