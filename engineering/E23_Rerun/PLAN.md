# E-23 paper rerun, top to bottom: plan (not started)

Status: plan only, 2026-12-02. HQ assigned task E-23 and approved prerequisites 1–4 as code work. No campaign runs until two things hold:
- the prior is chosen (P1 or P2, a floored Gamma by exact truncated draw, σ learned; OWNER_RULES §0);
- the sampler commit is frozen.

HQ has decided the sampler version: the cap fix is IN, and δ is frozen after burn-in. Every campaign gets a measured pilot of about 6 tasks, and HQ approves its cost before launch.

## HQ rulings (2026-12-02)

- Prerequisite order:
  - (2) Port the cap fix to the joint sampler, with test 10 for the joint and a one-fit joint cost measurement (both pre-approved as tests).
  - (1) Add P1/P2 to both samplers.
  - (4) Write the missing generators.
  - (3) Freeze the sampler commit and set the gates: 2 chains on a 10% subset of each campaign, plus a θ-ESS floor on every fit.
- Row 3b (six-level VS joint run): **DROPPED** (2026-12-02). Writing confirmed that no number in the current paper comes from it; the joint rows and crossings of Tables 3–4 are the October 7 run, which row 3 reruns.
- Rows 6 (air) and 7 (SPod): **held, owner decision deferred (12-02)**. Felipe will decide later, after the theorem and the interior rerun are done; both rows stay in the plan until then.
- New finding, 2026-12-02 (cap diagnostic, `engineering/E21_Hier_Lambda/results/D_capdiag_paper_settings_job3037642.log`): at VS n = 4000 the cap fix gives only about 12× the θ ESS, 119 per 20k draws. The ‖Dθ‖₁ and λ ESS do not improve. Rows with n ≥ 2000 may need longer chains or a better roughness move; size them from a mixing pilot before costing.
  > Update (2026-12-02, E-21 D-series, `engineering/E21_Hier_Lambda/results/`):
  > - D1 and D0b: at n = 4000 the θ ESS (about 110) is the same with λ fixed and λ learned. The limit is the θ kernel, not λ coupling.
  > - D0b: frozen δ is safe there.
  > - D3: the cause is the fixed number of line-draw directions. The slow smooth directions number about K(λ) = nλ^(−1/r), about 111 at n = 4000. With 120 lines instead of 40, θ ESS rises from 108 to 1787, 8.7× per core-hour at 1.9× the time.
  > - Before freezing the kernel, set line_q to scale with K(λ). Theory is asked for an exact rule: the directions must be fixed after burn-in. Then re-cost the n ≥ 2000 rows with the larger per-sweep cost.
- **Line-draw rule: the large-n sampler default (OWNER_RULES E24, HQ, 2026-12-02; unconditional since Theory's read of 2af8035 in 3e3a880).**
  - The rule: q = min(n − r − 1, max(order + 2, ⌈1.1·n·λ̃^(−1/r)⌉)), with r = order + 1.
    - λ̃ is the median λ over the second half of the post-hold burn-in, or λ/σ under prior_scale "sigma".
    - q is set once at the end of burn-in and then frozen. Burn-in itself uses 40 lines. With λ fixed, q is set at the start.
    - Sampler arguments: `line_q = 40, line_c = 1.1`, in `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` (89bb832 / ee8e9d0).
    - A fixed q is a π-invariant kernel, so the rule does not change the posterior. Recomputing q every sweep is not allowed.
  - Evidence, from `engineering/E21_Hier_Lambda/results/`. All runs used two chains per cell, and every Theory check passed. Split-R̂(λ) was at most 1.005, and λ̃ and mse did not shift.
    - C1, VS n = 4000 with λ learned: q = 126 and 125. θ ESS was 1720 and 1774, against 110 for D0b; per core-hour that is 8.4–9.8×.
    - C2, VS n = 2000: q = 77 and 76. θ ESS was 1991 and 2066, against 728 for V-e; per core-hour that is 2.1–2.2×.
  - **Evidence scope (Theory condition ii).** One VS design, Gaussian noise, τ = .5, one seed (data seed 1), n = 2000 and 4000, the G prior with prior_scale "none". S has not been run under the rule, and neither have non-Gaussian noise, other τ, P1/P2/BP or σ-scaled priors. Do not cite the evidence beyond this scope.
  - Cost: C1 took 0.95–1.15 core-h per fit at n = 4000, against 0.58 core-h for D0b. C2 took 0.44 core-h per fit at n = 2000, against 0.33 core-h for V-e. The marginal cost is about 25 s per extra line per 30k sweeps at n = 4000 (D1 → D3), and about 9 s at n = 2000 (V-e → C2), so roughly linear in n.
  - **Logging (Theory condition i).** Every cell logs σ̃ and the frozen q at the end of burn-in (9f2476f). The sampler returns `line_q`, `line_q_burn`, `line_lambda_tilde` and `line_sigma_tilde`; the capdiag runner also saves `sigma_median` and `sigma_post`. Every E-23/SPod runner must save these too. c was calibrated at σ ≈ 0.13–0.15, so if a cell's σ̃ is more than 2× away from that, Theory rechecks c. SPod is the first such check.
  - **SPod re-cost (row 7).** Theory expects q ≈ 216 at n = 8,640. That is 176 lines over the 40 in the earlier estimate, at about 54 s per line per 30k sweeps (scaled linearly in n from n = 4000), so about +2.6 core-h per chain. Estimate: about 3.9 core-h per chain instead of 1.3, so about 115 core-h for 30 chains, or about 47 for 12 (3 τ × 4). This is extrapolated and must be confirmed by a one-chain pilot. Also measure the one-time line basis: `line_basis` does a dense `eigen` of D′D, which at n = 8,640 means 8,640² matrices (about 0.6 GB each) and an O(n³) decomposition. Expect several GB and possibly tens of minutes. A partial or banded eigensolver for the q smallest eigenvectors would remove that cost, if the pilot shows it matters.
  - Not yet ported to the joint sampler. Row 3 needs the cap-fix port first (prerequisite 2), then the rule.
  - Not a launch: E-23 and SPod each need their own plan and HQ's go.
  - SPod plan, per HQ: replace the dense `eigen` with a partial eigensolver that finds only the q smallest eigenvectors of D′D (Lanczos or shift-invert, using the banded structure), and measure it in the SPod pilot.
- **E1 rulings (OWNER_RULES E25, HQ, 2026-12-02; `engineering/E21_Hier_Lambda/results/E1_m1_m2_jobs3044031-3044174.log`, Theory 9a0c66e).**
  - M2 is not adopted. Learned-λ arms keep the current kernel, and asis_q stays "fixed".
  - M1 is available for DET/DETo but is not the default.
  - No fixed-λ result at n ≥ 4000 from the current sampler may be used. At DET VS n = 4000 (λ = n^2.5), the current kernel does not mix: U ESS 1.5, R̂ 2.3.
  - No E-23 or SPod row uses DET or DETo, at any n.
  - **Deferred prerequisite.** If a slope campaign at n ≥ 2000 ever includes DET, first run Theory's DET q diagnostic: DET VS n = 4000, M1 on, q ∈ {5, 8, 40}, 2 chains each. q = 5 is reusable from E1. The 4 new tasks were quoted at about 2.2 core-h (2.6 with margin).
    - Caveat: DET at n = 2000 has the same exposure. There K = n^{1/6} ≈ 3.5, so the rule gives q = 4.
    - Nothing to run now.

Sources: HQ requests of 2026-12-02; Adviser F audit `hq/audit_2026-12-02/fable.md` §8; Adviser A audit `hq/audit_2026-12-02/astra.md`, findings 1–9 and the ranked plan; Engineering measurements E-14, E-15, E-18, and the E-21 cap diagnostic (`engineering/E21_Hier_Lambda/results/`).

## Cost basis

- The cap fix costs about 1.72× CPU per individual fit. This is measured: R2 gave 9:26 against 5:29 CPU at n = 1000, and D2 gave 277 s against 169 s at n = 500.
- The joint-sampler factor is unmeasured. The cap fix has not yet been ported to the joint kernel; see prerequisite 2.
- All core-h figures below are estimates scaled from the measured base runs named in each row.

## Paper items

| # | Paper item | What reruns | Measured base | Estimate, cap fix |
|---|---|---|---|---|
| 1 | Tables 1, 2, 10, 11, interior, PMALA rows | 3,000 individual fits: VS, S × Normal, Beta, Mixed × τ .05–.95 × seeds 1–100, n = 500, 30k/10k | E-14: 142 core-h | ≈ 250 |
| 1c | Tables 1, 2, 10, 11, interior, COMPETITOR rows (Astra finding 1, blocker) | First, try to recover the October per-seed competitor arrays and data hashes. If recovery fails, refit ADMM (eBIC grid), Onizuka Laplace and Onizuka HS on the E-14 seeds, and publish paired metrics with denominators and solver failures | none for competitors in the repo | ≈ 150–250 (estimate, no measurement: ADMM ~1 min per fit, Onizuka 8k sweeps ~1–2 min per fit; pilot first) |
| 2 | Tables 3, 4 (individual rows) and 12, 13 (individual crossings) | 3,600 individual fits, τ .90–.99, the same grid. The published runs used 10k/3k at target .55; the rerun aligns with the interior settings | E-15: 162 | ≈ 280 |
| 3 | Tables 3, 4 (joint rows) and 12, 13 (joint crossings) | 600 joint fits: VS, S × 3 noises × 100, six levels fitted, four reported | Oct-7 joint run: 626 (≈ 67 min per fit) | ≈ 1,100 if the individual factor carries over; measure first |
| 3b | Six-level VS joint run (`experiments/joint_upper_levels`) | DROPPED: not cited by the paper (Writing, 2026-12-02) | 331 | 0 |
| 4 | Table 5, Figures 1–2 (`scal_time`, `scal_breakdown`) (Astra finding 9, rank 7) | The original timing inputs are missing. Write a new benchmark on one documented NOTS node: time per sweep and θ ESS per second at n = 250–4,000. Replace the table and both figures | – | ≈ 2–5 |
| 5 | Figures 4, 6, growth PMALA and LMS (Astra finding 9, rank 8) | The individual age-grouped sampler, the plotter and the LMS fits are missing. Write a generator, refit 5 levels × 2 sexes, refit LMS, and save the unrounded curves | joint growth fit ≈ 40 min per sex | ≈ 6–10 |
| 6 | Table 6, Table 14, air simulation | 300 PMALA fits at the chosen prior; Laplace reused (per-seed records exist). The horseshoe has aggregates only, so a refit of 300 HS fits is needed for paired metrics. Air is excluded from TESTING by E0, but the paper reports it: Felipe decides between rerun and drop | E-18 | ≈ 25 PMALA + ≈ 10 HS |
| 7 | Figure 3, SPod PMALA panels (Astra finding 2, blocker) | 3 τ × several dispersed chains, n = 8,640, validated kernel; diagnostics published with the curves. Same E0 question as row 6 | E-18 Stage 2′: 22 core-h for 30 chains | ≈ 40 with 40 lines; ≈ 115 for 30 chains (≈ 47 for 12) under the line rule (q ≈ 216; E24 re-cost, pilot first) |
| 8 | Figure 5, SPod ADMM panels | The original script and numbers are missing. Rerun through E-18's `admm-real` path and regenerate the figure | E-18 ADMM: ~seconds per fit | < 1 |
| 9 | Table 9 (`tab:pmala_settings`) | Documentation only, rebuilt from the frozen run records | – | 0 |

Totals: about 1,900–2,100 core-h for rows 1–9 without row 3b; row 3 dominates. Under the line rule (E24), row 7 adds about 75 core-h for 30 chains. The n = 500 rows change little: there q is about 26–55 lines instead of 40.

## Prerequisites (Engineering work; code and tests only until approved)

1. Implement the chosen prior in both samplers. P1 and P2 exist in the individual working copy `engineering/E21_Hier_Lambda/sampler/` with test 11. The joint sampler needs the same truncated λ draw and the same ASIS floor.
2. Port the cap fix to the joint kernel (`prox_box_metric.cpp`). The square-root factor is needed; the line draws already support box truncation. Test it as test 10, then measure the joint cost factor on one fit.
3. Decide whether to keep the line draws. Astra finding 3 notes that every comparison so far bundles the square-root metric with the line draws. A metric-only arm on the same saved data (proposed to HQ, about 0.75 core-h) separates the two before the kernel is frozen.
   > **Ruled KEEP (HQ, 2026-12-02).** The metric-only arm ran as NOTS array 3038010 (0.65 core-h; `engineering/E21_Hier_Lambda/results/M_metric_only_job3038010.log`). Median θ ESS per 20k draws, cap / metric only / metric + 40 line draws:
   > - S Beta τ .05, n 500: 18 / 99 / 3355.
   > - VS n 4000: 10 / 24 / 119.
   > - VS n 1000 at λ = 1e4: 38 / 48 / 2159.
   > - VS n 1000 at λ = 1e5: 6 / 51 / 2340.
   >
   > The metric alone gives 1.3–8.5×. The line draws carry almost all of the gain: 34–46× over metric only at n ≤ 1000, and 5× at n = 4000. The full fix costs 1.7–1.8× the time of the capped kernel.
4. Freeze one sampler commit for every table, with δ frozen after burn-in and the line-draw rule on (`line_c = 1.1`; E24). Add convergence gates per cell: R̂ and ESS for θ (null and rough components), log-likelihood and λ, from 2 dispersed chains on a 10% subset of cells, plus a floor share and a cap-hit share. Astra finding 4 shows that λ-only diagnostics miss θ non-convergence.
5. Repair the E-14 table builder, which parses the current manuscript and fails on today's combined MAD/MCIW layout. Pin the E-14 and E-18 entry points to the frozen sampler; both pass the removed λ-jump arguments to the live file. Enforce canonical bytes for the sensor file (LF; the CRLF checkout breaks its SHA-256).
6. Show that every retained table and figure can be rebuilt from a clean checkout.

## HQ ruling 12-06 (after W21): the z safeguard of the individual sampler in the production reruns

- **Selection runs and the resume chain:** unchanged. The harness sampler keeps its clamp z ∈ [1e-8, 1e4] (`E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R:249–251`), so all arms stay comparable. The ED's analysis puts the lower clamp at about 5e-8 per draw, which is immaterial.
- **Post-selection production reruns:** align the individual sampler with the joint one (E30 `draw_z_e30`):
  - drop the clip at 1e-8 and 1e4;
  - keep the 1e-100 floor on |e|;
  - **stop** the run on a non-finite or non-positive z, or a non-finite a_i, and log the hit count.
  - Do it in a new-name sampler snapshot at the sampler freeze (prerequisite 4), not in place.
- **Exactness re-check for the change:** rerun existing tests on the snapshot, which is enough per HQ:
  - test 11 (floored P1/P2, sampler level);
  - test 10(g) (the square-root metric and line draws against IS);
  - plus the repro check that the other hypers are bit-identical wherever the clip never bound.
  - Report the guard-hit counts; zero is expected.
- **Purpose:** the paper can then describe both samplers with one safeguard.
- **Joint reruns:** use `z_guard = "stop"`, the same as validation (E30 `JOINT_LAMBDA_SPEC.md` §5). The "log" option is not approved.
