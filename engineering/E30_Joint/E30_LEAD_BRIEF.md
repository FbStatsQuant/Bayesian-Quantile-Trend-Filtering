# E30 joint lead: brief (12-04; updated 12-06 for P9 and HQ rulings R1–R6; lead spawned 12-06)

**Lead:** Opus 5.5 on Claude Personal (`claude-personal`), effort high, spawned by the ED head. (Felipe, 12-06: every Claude child goes on CP, never CW or CT.)

**Runs:** cycle days 1–3 (Sun 12-06 to Tue 12-08), alongside the inner-quantile cycle and independent of it (OWNER_RULES E30). **Superseded by P9 (Felipe, 5c319c6): E30 runs NOW**, without waiting for the selection `RESULT.md`.

**Decision chain:** HQ decides (O17, E34). The ED head relays and serialises NOTS.

## 0. Ruling of 12-06 (Felipe via HQ): scope confirmed, with a paper dependency

**The paper dependency.** The paper's joint section already describes the **floored** joint sampler:
- `paper/sections/methodology.tex`, around lines 186, 209 and 268;
- `paper/sections/appendix_pmala.tex`, around line 66.

The current code in `method/joint/` does not implement it; see `engineering/LAMBDA_SPEC_FOR_PAPER.md` §3.7 and §4 item 8. So until E30's sampler exists and its joint reruns land, the paper's joint text has no code behind it. E30 builds the sampler before any joint rerun.

**What E30 must deliver:** the joint sampler. Under HQ's R1 ruling, which resolves the conflict with §3 item 3, "matching" splits into two parts:
- **The target must match the paper exactly.** That is the paper's joint posterior (Theorem 2): the same truncated law at every level, the same ℓ_n, and independent λ_j.
- **The proposal machinery aims for parity with the individual sampler.** That covers the uncapped metric, the line draws and the δ freeze. Any piece that cannot be made exact under the box is dropped, the paper then follows the code, and the lead reports what was dropped.

In full:
- **Prior:** per-level λ_j, independent, each with the same truncated prior (the selected arm; the paper currently states P2: Gamma(1, n⁻³) on [ℓ_n, ∞)), and the same ℓ_n at every level.
- **λ_j draw:** the exact truncated draw `rtgamma_lower`, then the floored ASIS-type move inside the box. The η range is the intersection of the box interval and η ≥ log ℓ_n.
- **Metric and line draws:** the uncapped square-root metric, and the collapsed line draws with the E24 rule (40 in burn-in, then q set once from λ̃ with c = 1.1 and frozen). Both apply under the box, using the kernel's [lo, hi] truncation.
- **Start:** λ_j⁽⁰⁾ = μ_c ℓ_n per chain, μ = (1.01, 10, 100, 1000).
- **The individual sampler's settings,** `LAMBDA_SPEC_FOR_PAPER.md` §4 items 1–5:
  - λ held during the 200-sweep warm-up;
  - the pilot-fit start;
  - δ frozen after burn-in;
  - the spline-cycle ASIS with q = 10, 20, 40, floored;
  - the line-count rule.

§3 and §4 below still apply, including the exactness gates and the WRONG controls. Their scope is now this full list.

**Timing (P9 supersedes the 12-06 timing):**
- E30 runs now. The lead was spawned on 12-06.
- E30's NOTS batches queue behind the resume chain and never displace it.

## 0b. HQ rulings under P9 (12-06). Binding, alongside the Astra review relayed to the lead

- **R2. Prior.**
  - Port the whole hyper interface per level.
  - Validate only the truncated path now: P2, and P1, which shares it.
  - Defer M1-in-box (P5/P6) until RESULT.md names one of them.
- **R3. Hypers frozen.** a₀, b₀ and κ are the same across designs. The horse candidates (§5) differ only in sampler options, never in prior hypers.
- **R4. Tests,** on top of Astra's list:
  - J = 1 forced through the BOX kernels with infinite bounds. The singleton dispatch at Joint…R:433, :443 and :458 makes gate (a) vacuous otherwise.
  - A bit-for-bit regression: with floor 0, the cap on and no line draws, the new code reproduces the old joint sampler.
  - A test floor large enough that the floor AND the box both bind at toy n, asserted as b_test15c does for its knee.
  - An accept–reject reference only at J = 2, n ≤ 10. Grid or importance sampling for J = 3.
  - WRONG controls gated on one-step invariance from exact states, plus a boxed line-draw control through the prox_admm_metric.cpp:398 `wrong` hook.
- **R5. Non-crossing.**
  - Inside the kernels, reject; never clip. Keep the sweep-level stop.
  - Validation gate: zero stops, and an exact minimum gap ≥ 0 over all stored draws, at n = 500 with six levels and every move on.
- **R6. Preregistered stress cell:** VS, mixed-normal, τ = 0.99, against the published row (the old runs used b₀ = 10⁻²). A degradation goes to HQ as a prior-choice result. Do not tune around it.
- **Deliverables at the end:**
  - `JOINT_RESULT.md`;
  - a joint section in `LAMBDA_SPEC_FOR_PAPER.md`, or a `JOINT_LAMBDA_SPEC.md`, that Writing can check the paper against.

## 1. Goal

Build the **joint (multi-quantile, non-crossing) sampler with the λ prior chosen by the E31 selection**. Then settle the **joint running horse** by the end of day 3.

The joint running horse is the one joint-sampler configuration that the 12-12 extremes refit will run.

**Target design:** n = 500, extreme levels τ ∈ {0.90, 0.93, 0.96, 0.97, 0.98, 0.99}. This is the paper's extreme-quantile table. Only our two rows of that table are refit, the individual and the joint (Felipe, 12-03).

Felipe: "Build the joint sampler with the chosen candidate prior, with or without a theorem." No T21 theorem covers the joint case, and that is accepted.

## 2. Starting point (no rebuild from scratch)

### The joint sampler: `method/joint/Joint_Sampler_PMALA_Augmented.R`, with `prox_box_metric.cpp`

The target is the product of the J individual posteriors × 1{θ_1 ≤ … ≤ θ_J}. Each sweep visits the levels in order, j = 1, …, J. Level j works in the box B_j = [θ_{j−1}, θ_{j+1}].

| Block | Update |
|---|---|
| 1 | Box-constrained P-MALA |
| 2 | z_j: the individual inverse-Gaussian draw |
| 3 | λ_j ~ Gamma(a0 + m, b0 + ‖Dθ_j‖₁), with no floor, then an ASIS redraw restricted to the box |
| 4 | σ_j: the individual IG draw |

With J = 1 it dispatches to the individual routines (test T1). It has its own kernel tests (`test_prox`) and exactness tests (`test`).

### The pieces to port: the E-T21 harness individual sampler

The source is `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R` (sha256 0f6cc26d…, with the H01 kernel ce4cf22c…). It holds:
- the prior hypers: "p1", "p2", "p3", "p4", "rp" (P6) and "fixed" (G, P5), with raw λ (`prior_scale = "none"`) and ℓ_n = κ n^{k+1/2}, κ = 1e-4, k = 2;
- the exact truncated draw `rtgamma_lower`, with the S4 envelope fix;
- the floored ASIS;
- the M1 roughness move, which P5 and P6 use;
- the square-root metric, the collapsed line draws with the E24 rule, δ frozen after burn-in, and σ learned under IG(0.1, 0.1).

These are E32-verified with learned σ for P5 and P6.

### Which prior

The prior is the E31 selection result, `engineering/E_T21_Harness/SELECTION_SPEC.md` v1.3 with its RESULT.md. HQ makes the horse decision.

If that decision is not in by Sunday, the lead starts with the prior-agnostic plumbing: the harness's hyper interface, ported per level. The chosen prior is then switched on by one argument.

## 3. What to build

1. **The chosen prior in the joint sampler, per level.** Each level has λ_j with the chosen prior and its own floor ℓ_n, which is the same n for every level. Block 3 becomes the harness's λ update for that prior.
2. **The floored ASIS in the box.** The admissible set for log λ′ is the intersection of two sets: the box interval the joint ASIS already computes, and the floor constraint λ′ ≥ ℓ_n (for a hard floor) or the prior's support (for a soft floor). Ported carefully, the Jacobian is unchanged.
3. **The harness moves the prior needs:** M1 if the prior is P5 or P6, and the line draws and square-root metric if they carry over to the box P-MALA. **Port a move only if it is exact under the box.** Otherwise leave it out and log a type-1 gap. (R1: this applies to the proposal machinery only. The target must match the paper; see §0.)
4. **Settings:** σ_j learned. Ordering by construction; crossing metrics stay as the check.

## 4. Exactness: the gate before any comparison

- **(a) J = 1 against the harness.**
  - The joint sampler with J = 1 and the chosen prior must be bit-identical to the harness individual sampler with the same settings and seed, where the RNG path allows it.
  - Where the paths differ by design, run a distributional test with pre-registered z-gates.
- **(b) Small n, J = 2 or 3, against an exact reference.**
  - The reference is an accept–reject draw that includes the ordering indicator, at n of about 8–24.
  - It follows the FS-03s and 15C patterns. See `engineering/E_T21_Proto/E31_A/fs03s_test.R` and `E31_B/b_test15c.R`.
  - Correct runs must pass with max |z| < 4.
- **(c) WRONG controls**, each required to fail with z > 8:
  - the floor ignored in the boxed ASIS;
  - the box ignored in the floored ASIS;
  - and, if M1 is ported, the M1 Jacobian.
- **Pre-registration:** gates are pre-registered in the test-file header before the run. Small correctness tests may run on the PC (§6). Larger test jobs go to NOTS through the ED head.

## 5. Settling the joint running horse

- **Candidates:** a small, pre-registered set of joint configurations. The baseline is the current paper joint configuration (Gamma, no floor), plus the chosen-prior joint with the sampler options the lead proposes.
- **Design:** the paper's extreme-quantile designs at n = 500, with the 6 levels; the baselines and noises as in the paper's extreme table (see `paper/sections/simulations.tex`).
- **Size:** a few seeds per design for the selection, not the 100 replications.
- **Metrics, per level:** MSE, MAD, MCIW and coverage, plus the crossing metrics and convergence (split-R̂, bulk and tail ESS) and ESS per second.
- **Rule:** frozen before the read, the same way E31's §6 was frozen. Sol reviews it.
- **Deliverable:** `engineering/E30_Joint/JOINT_RESULT.md`, with a recommendation and its reasons. HQ decides.
- **Production manifest:** prepared for the 12-12 extremes refit of the joint row, staged only.

## 6. Rules

- **Compute (P9, HQ 12-06):**
  - On the PC, small correctness tests only: ≤ 4 cores and ≤ 30 min each, measured first, with the pilot cost reported.
  - Everything else runs on NOTS in `~/BQTF`, after HQ has approved the measured cost.
- **NOTS:**
  - The lead does not submit Slurm jobs and does not poll NOTS. It hands the ED head one-line job specs: file, tasks, core-h, wall time, sha256 values and output folder.
  - BQTF keeps one batch in flight at a time, at most 500 tasks per batch, written into the Slurm file (E29). The ED head interleaves the joint batches with the inner cycle's.
  - Read-only `ssh nots` inspection is fine.
- **Git:** commit locally only, with explicit paths. HQ pushes. No absolute paths or user names in repo files.
- **Help:**
  - Sonnet 5.5 or Haiku 5.5 workers on Claude Personal (`claude-personal`) ONLY, for mechanical work (P8; never CT or CW).
  - Sol reviews, at defined checkpoints: the build diff, the test pre-registration, and the selection rule.
  - **No Fable or Astra** (E34). Questions that need more go to HQ through the ED head.
- **Tokens:** Felipe: "make sure ... that we don't waste tokens." Keep logs out of threads.
- **Gaps (T25):** type 1 is logged and decided by the lead. Type 2 and MISALIGNMENT go to the ED head and HQ, and are mandatory.
- **Data:** never assume the data are ALD-generated. The joint sampler's own `simulate_data` must equal the paper's generator; check this.
- **Usage limit:** pause. Never switch provider or account.

## 7. Schedule (targets)

| Day | Target |
|---|---|
| Sun 12-06 | The build plan, Sol's review of the plan, and the port of the λ block and the floored boxed ASIS |
| Mon 12-07 | The exactness tests (a)–(c) pass, and the horse rule is frozen |
| Tue 12-08 | The horse runs and JOINT_RESULT.md is written; then HQ decides |
