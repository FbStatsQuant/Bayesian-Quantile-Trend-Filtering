# E-21 hierarchical λ priors (E21_Hier_Lambda)

> **Folder layout (2026-12-02).** This folder keeps the original Owls name so that the unpushed Owls commits `7658d08`, `15c510d` and `73dd7d4` (branch `e21-hier-lambda`) can reconcile if Owls returns.
> - The runner files here (`e21_run.R`, `fit.R`, `e21.slurm`, `fit_units.slurm`, `fit_units_one.R`) are **recovered from NOTS snapshots, 2026-12-02; Owls commits not on origin**. They are byte-identical to snapshot `73dd7d4`.
> - The Owls changes to `method/` are kept only in `recovered/snapshot_73dd7d4/method/`, not applied to `method/`. See [recovered/README.md](recovered/README.md).
> - **The current design is `theory/T11_Random_Lambda/ENG_THEORY_PLAN.md` (v1, d708659).** The design record below (moved here from `engineering/E21_BetaPrime/`, 6ecba52) is kept as the pre-plan reconstruction.
> - Raw fits and code bundles stay on NOTS under `runs/E21-*`.

## Pre-plan design record (2026-12-02, superseded by ENG_THEORY_PLAN.md)

> **PROVISIONAL.** This is a design record only. No E-21 fit has run from this file.
> T-11 is still pre-review. The merged write-up `theory/T11_Random_Lambda/WRITEUP.tex` (82b7bb0) is under round-0 audit: all 18 findings in `rounds/R0/audit_astra.md` (7ba2b69) were accepted, and the finalized write-up has not landed yet.
> The write-up adds prior candidates that may change this design. These are the truncated Gamma on the effective dimension K(λ) (A2d D4) and the floored beta-prime (P3, whose adaptive rows with σ learned are open: A2d D5). See [What the merged write-up adds](#what-the-merged-write-up-adds).
> Engineering revises this file against the finalized write-up before any launch.

## Status and history

- **Reconstructed 2026-12-02** on the PC by the Engineering head, from repository files only. Sources: `theory/T11_Random_Lambda/HANDOFF_STATE.md` §4 item 9 and §5 item 6, `ADVISER_BRIEF.md` §§6 and 8, and `WRITEUP.tex` at 82b7bb0.
- **The Owls pilot was thought lost** when this record was written. Its code and pilot logs were later recovered from NOTS (see the note at the top and `recovered/`).
- **Frozen.** By the owner's priority order (`ADVISER_BRIEF.md` §8), sampler and simulation work waits for the theorem. A launch needs HQ's go, Felipe's OK and a measured pilot cost (PC compute rule). At reconstruction, this PC lacks the R packages `coda` and `clarabel`, and no compile or smoke test has run on it.

## Question

What does the two-level Gamma (beta-prime) prior on λ do in practice, set against the sampler's current fixed Gamma prior?

1. **Well-specified check (write-up Theorem `thm:V1`, Claim 7b).** Under exact ALD noise with σ learned, does the beta-prime posterior contract at the adaptive rates? And does the fixed Gamma prior show its slower exact rate?
2. **Evidence for an open item (O2(iii), Claim 9).** What happens with σ learned, no floor, and non-ALD noise? This includes the paper's own designs and stress laws. Nothing is proved here. Under A/B alone, inconsistent laws exist (Propositions `prop:C` and `prop:D`). So the results are evidence only, not a test of a theorem.

## Priors

| Arm | Prior on λ | Notes |
|---|---|---|
| G (comparator) | Gamma(a0 = 1, b0 = 1e-3) | the sampler's current individual-sampler prior |
| BP-1000 (default) | λ \| b ~ Gamma(1, b), b ~ Gamma(1, 1000) | centred on the current b0 = 1e-3. For the joint sampler use β = 100 (b0 = 0.01) |
| BP-1 (alternative) | λ \| b ~ Gamma(1, b), b ~ Gamma(1, 1) | |

Write-up, `prop:tlg`: both beta-prime choices meet L1 and L2 at every scale, with log cost O(log n). They do not meet the floor condition L3. The fixed Gamma with fixed b0 fails L2 at every scale (`prop:fg`).

**Sampler blocks (write-up `prop:gibbs`, Table `tab:sampler`, row B0).** Here m = n − r and r = k + 1.

- b \| λ ~ Gamma(a + α, β + λ), which is Gamma(2, β + λ) for both arms;
- λ \| b, θ ~ Gamma(a + m, b + ‖D^(r)θ‖₁), the current conjugate draw with b0 replaced by the current b;
- the ASIS prior term is aη − b·e^η with b held.

R0 audit finding 8: if a variant updates λ with b integrated out, refresh b \| λ_new immediately after that move. The conditional version needs no change.

**Parameterization.** The theory's λ is the raw penalty: given λ, the coordinates of D^(r)θ are Laplace with density (λ/2)e^(−λ|u|) (write-up, Setting). This matches the individual sampler's λ draw with prior scale `"none"`. Confirm it in the runner before any fit.

## Design (from HANDOFF_STATE §4 item 9; not yet frozen)

> Note (2026-12-02): superseded by `theory/T11_Random_Lambda/ENG_THEORY_PLAN.md` (v3.2 and later) and by the R0 rulings. The arms, constants, truths (VS and S only, rule E0) and sequencing in the plan govern.

**Part A, well-specified.**

| Item | Setting |
|---|---|
| Noise | ALD at the fitted τ; σ learned with the sampler's IG prior |
| k | 2 |
| Truths | smooth; kink in θ″; kink in θ′; step; zero |
| τ | 0.5, 0.25 |
| n | 250 to 4000 (grid to be fixed) |
| Replicates | about 20 per cell |
| Output | log–log slope of Δ²ₙ in n, compared with the predicted exponents |

The predicted exponents are:

- n^(−(2s−1)/(2s)) for a truth of smoothness s ≤ r, and n^(−2r/(2r+1)) on W^{r,2} (`thm:V1`), for both beta-prime arms;
- (b0/n)^(1/(k+2)), that is n^(−1/4) at k = 2, for arm G (`prop:fg`).

The map from each truth to its s, and so to its predicted slope, is to be confirmed with Theory before the design is frozen. A k = 1 add-on addresses Q2 (misspecified k; `ADVISER_BRIEF.md`).

**Part B, Claim 9 evidence.**

- The paper's designs: VS and S signals; Normal, mixed-normal and Beta noise; σ learned.
- Stress tests:
  - uniform noise on [−40, 40] at τ = 0.05, once with σ learned and once with σ fixed at 1;
  - Cauchy noise.

**Not in E-21: the air setting.** The air application's Gamma(a0 = n, b0 = 1e-2) is **not covered** by Claims 7/7b. Those claims assume a fixed shape with a hyperprior on b, and some of their bounds carry a factor 2^a. That prior also fails L2: at k = 2 it fails at every scale, and the only exception in the write-up is the row s = 1 when r = 2 (write-up prior-check table, row 5). The paper must not cite 7/7b for air.

## What the merged write-up adds

These are candidates. None of them is adopted in this design.

- **Two theory facts that shape any E-21 claim.**
  - Without a floor and under A/B alone with σ learned, nothing positive is proved for either prior (write-up §1, "What is proved for the paper's actual configuration", (b)).
  - The beta-prime marginal posterior density is infinite exactly on the polynomials (`prop:map`(c)). So E-21 reports posterior summaries, not a marginal MAP.
- **P3, floored beta-prime.**
  - The prior is the joint density ∝ b^(a+α−1) e^(−b(β+λ)) λ^(a−1) 1{λ ≥ ℓₙ}, with ℓₙ = κ n^(r−1/2).
  - Its conditionals are b \| λ ~ Gamma(a + α, β + λ) and λ \| b, θ ~ Gamma(a + m, b + ‖Dθ‖₁) truncated to λ ≥ ℓₙ.
  - It has Theorem 1's rate with σ learned under (M) (`cor:A1L`).
  - Its adaptive rows with σ learned are **OPEN** (A2d D5). The floor encodes k, and κ is a user constant.
- **P4, truncated Gamma on K(λ) = nλ^(−1/r).**
  - The prior is K ~ Gamma(s_K, b_K) truncated to K ≤ K(ℓₙ).
  - It carries the headline result, the adaptive rows with σ learned under A/B and (M), oracle-free with b_K = bₙ → ∞ (`thm:AL`, `cor:A2L`, A2d D4; **PROVED, pre-review**).
  - The λ draw is no longer conjugate: it is a strictly log-concave density in η = log λ, drawn by a univariate slice step or by adaptive rejection.
  - R0 finding 8: the conditional is proper only when ‖Dθ‖₁ > 0, so the update must start from a non-polynomial θ.
- **P1 and P2, floor Gamma and rescaled floor Gamma.** These are truncated conjugate draws.
- **The write-up's own simulation proposal (O1, the calibration threshold).**
  - Design: P2 with κ = 1e-4 and a fixed working scale, 9 β values × 2 n × 2 truths × 3 seeds = 108 chains.
  - This is Theory's proposal, not an E-21 request. It needs a truncated-Gamma λ draw that the sampler does not have.
- **Pending R0 rulings that touch these rows.**
  > Note (2026-12-02): the R0 rulings are in (`theory/T11_Random_Lambda/rounds/R0/head_rulings.md`), and plan v3.2 incorporates them.
  - Finding 13 corrects `prop:tlg`(a) and the prior-check table.
  - Finding 8 qualifies the sampler remarks.
  - Read the finalized write-up, not 82b7bb0, before freezing.

## Open before the design is frozen

1. The finalized write-up: check the arms against its prior table, and decide with HQ whether P3 and/or P4 join or replace an arm.
2. The map from truth to smoothness s, with the predicted slopes, confirmed by Theory.
3. The n grid, the replicate count, the sweeps and burn-in, and the sampler commit; plus the F12 code-copy rule in `engineering/README.md` if the 63f2a56 sampler is used.
4. The runner: a new b-block, with no change to the default path. The 63f2a56 blob checks apply as in E-19.
5. A measured pilot cost on the machine that will run it, sent to HQ for Felipe's OK.

## Note (2026-12-02): final sampler, tests and first pilot

- **Sampler:** `sampler/` is method/individual at 73dd7d4 plus the cap fix (square-root metric, line draws), the P1/P2 floored-Gamma priors, the `sigma_fixed` / `lambda_fixed` switches, and the `adapt_all = FALSE` default (δ frozen after burn-in). sha256 f5771276.
- **Tests:** all of tests 1–12 passed in NOTS job 3038003 (`results/final_suite_job3038003.log`). Test 12(b) (V-a′) passed in job 3038016 (`results/test12_job3038016.log`).
- **Pilot snapshot:** the run snapshot `runs/E21-pilot1-20261202` carries sampler sha256 a81950fb, which differs from f5771276 only in the test-12(b) block. Its `e21_pilot.slurm` spells the R library as an absolute home path; the committed copy writes the same path as `$HOME/R/library`.
- **Pilot measurement:** job 3038355, cells 3 and 68, about 615 s CPU each, under the 840 s limit.
- **Pilot launch:** job 3038875, indices 0–2 and 4–64. The F.3 cells 65–88 except 68 followed in job 3039090 once HQ raised the cap to 21.5 core-h (Felipe, 12-02).
- **Runner:** `pilot/e21_pilot_run.R` and `pilot/e21_pilot.slurm`.
- **Earlier test scripts:** `capdiag/test7_reference.R` and `capdiag/tests_followup.R`.
- **B1 (2026-12-02):** `sampler/` gains `rough_step` (Block 1d: M1, the amplitude move at fixed λ; M2, the collapsed amplitude–λ move) and the `gibbs_pmala_aug` arguments `rough = "none" | "m1" | "m2"` (default "none": the sweep and its RNG stream are unchanged) and `test_rough_wrong` (test hook). The moves sit after Block 1 and before the collapsed line draws. Test 13 passed in job 3039610 (`results/test13_job3039610.log`). Not for production until Theory signs off (HQ 12-02).

## Note (2026-12-03): `p4beta` pinned in `e21_run.R` (merge item M3)

HQ (P8) ruled that the shared sampler's P4 defaults change to the T21 ruled values when the T21 priors are merged: `p4beta` from log n to 1, and `p4kappa` from 1e-2 to 1e-4. See `engineering/E_T21_Proto/ALIGNMENT_REGISTER.md`, merge checklist M1–M5.

The P4 arms of `e21_run.R` never passed `p4beta`, so they relied on the default. To keep them reproducible, `e21_run.R` now passes `p4beta = log(n)` explicitly for `hyper = "p4"`. That is the value they ran with, so the record is unchanged. They already pass `p4kappa`.

`p4eff` keeps its own default, β_n = max(1, log log n). Per HQ's ruling it stays reachable, labelled "exploratory, no theorem".
