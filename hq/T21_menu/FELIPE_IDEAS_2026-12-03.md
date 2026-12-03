# Felipe's ideas on T21 after the CD walkthrough (2026-12-03)

These are brainstorm notes. Nothing here has been dispatched; each idea waits for Felipe's explicit go.

## I1. Prove only the soft-floor theorem; the hard floor is a special case

**Felipe:** "it seems the hard floor theorem is a special case of the soft floor one; if so we should just prove the latter."

**HQ reading, from PHASE_A_FINAL.tex:**
- Λ3H implies Λ3S(H) for every H, with C_R = 0 (lem:forms(a)).
- The statement of thm:II already says: "Under Λ3H the statement is Theorem I", and the term P(Q* > Hn) can then be dropped.
- But Theorem II's proof uses Theorem I as its engine. Step 2 applies Theorem I to the prior conditioned on λ ≥ ℓ_n. So the hard-floor argument (T-11 cor:A1(a)) cannot be skipped. It becomes a step inside the single proof.

**Possible restructure (not dispatched):** one main theorem whose bound is (C_I + C_−) n^{−1/(2r)} + 1{p_n > 0}·P(Q* > Hn). (T) is needed only when p_n > 0. The hard floor becomes a corollary, and Theorem I becomes a proposition or step.

**Status:** this is presentation work for TD and WD. It changes no mathematics.

**Follow-up (Felipe, go):** "spawn a Fable from CP and ask if we could have an unified proof that includes both soft and hard floor priors. If not, I could consider having both but the hard floor is an argument difficult to sell to the soft floor - or no floor distinction in the name - would be the theorem, the other one can maybe go to an Appendix."

HQ's private Fable adviser (CP, high) is now drafting `hq/T21_menu/unified_theorem_fable.md`. It covers five points:
- whether a unified statement is possible;
- whether a unified proof is possible;
- a main theorem with no "floor" in its name;
- what moves to the appendix;
- costs, i.e. (T) against the hard floor's (T)-free guarantee, plus the learned-σ bridge.

## I2. Laplace is not the only option: other shrinkage priors on Dθ, e.g. a horseshoe with a bounded global scale

**Felipe** (verbatim in substance): "with this Laplace prior, we say that we get contraction rate if the penalty sampled from is not too low, that's the whole idea of the soft / hard flooring. In principle, we could also set a Horseshoe prior and set tau - global sparsity parameter - low enough so there is enough contraction rate. We could try to encode the property that we used from Laplace and show it also applies to Horseshoe if something happens to tau, can be a strict upper bound as in Ghosal. We would need to build a new sampler from ground up but that's doable. This is not for today. But what I'm saying is, there is literally no reason to think Laplace is the unique option. We are doing something very similar to Ghosal Logistic, one of the 4 distributions he mentions is Normal-Gamma, which is basically Laplace, but with a restriction that makes the scale very low, i.e, the penalty very high, pretty much analogous to what we did, although our model is way more complicated."

**The parallel, as HQ reads it:**
- Our floor λ ≥ ℓ_n is an upper bound on the prior scale of Dθ, since scale ~ 1/λ.
- In the Ghosal-style shrinkage results, the analogue is an upper bound on the global scale τ, as an explicit function of n.
- The T21 programme would then go one level up. Today it lists conditions on the prior on λ, for a Laplace prior on Dθ. The next step would list conditions on the whole prior on Dθ (local and global scales), with Laplace, normal-gamma, horseshoe and others as instances.

**What a future task would be (not dispatched; Felipe: "not for today"):**
- TD extracts which properties of the Laplace prior on Dθ the T-11/T21 proofs actually use. Candidates: the small-ball mass near the truth (lem:den, the shift F5), the complexity/tail control behind T-11 thm:A, and lem:ev, which looks prior-generic.
- TD then states them as abstract conditions and checks them for a horseshoe with τ ≤ an explicit function of n and k. That bound must be tuning-free in the D4 sense.
- ED builds a new sampler from scratch, later.
- Literature: Felipe's "Ghosal logistic" paper (four shrinkage families, including normal-gamma) is the template. Locate it in `literature/` before starting.

**Status:** a brainstorm only. Nothing is dispatched.

**I2 addendum (Felipe):** "If need I'm fine with a proof for horseshoe and one for Laplace if they turn out to be structurally different proofs."

So a single abstract theorem covering every shrinkage family is preferred, but it is not required. If the horseshoe argument turns out to be structurally different, separate theorems for Laplace and horseshoe are acceptable. Still not dispatched.

## I1 decision (Felipe, end of day 12-03)

"fine, we can have soft and hard floor theorems, but we [need] to change the names, hard and soft floor sounds bad."

- **Structure:** both theorems stay, or the unified form with the hard floor as a named case. The final structure is still Felipe's call.
- **Names:** "hard floor" and "soft floor" will be renamed. The replacements are to be chosen by Felipe.

HQ's candidate names (for discussion; not dispatched):
- (a) **support** condition / **lower-tail** condition: the prior is supported above the rate-level penalty, versus the prior's lower tail below that level vanishes super-exponentially;
- (b) **bounded-below** prior / **light-lower-tail** prior;
- (c) **strong** / **weak** penalty condition;
- (d) one theorem with no name, plus "Corollary (no low-penalty mass)" and "Corollary (negligible low-penalty mass)".

## Agenda for 12-04 (nothing starts without Felipe's sign-off, O15)

1. **Main goal:** confirm that the simulation noise distributions (Normal, mixture of normals, Beta) satisfy the proof's assumptions on the true law: A/B, V* ≤ V̄, (T) and (M). This is the T21-APPX-1 output, plus ED's DC1 sanity display.
2. Choose the new names for the two theorems and settle the structure (two theorems or a unified one).
3. The TD confirmation pass on the unified statement (awaits sign-off).
4. The E17 second copy: set up the PC puller, or accept NOTS as the only copy (awaits Felipe).

## Naming decision (Felipe, 12-03)

"Go with a), we just name them theorem 1 and 2 and describe them as in a)."

- The theorems are called **Theorem 1** and **Theorem 2**.
- **Theorem 1** is described by the **support condition**: the prior puts no mass below the rate-level penalty.
- **Theorem 2** is described by the **lower-tail condition**: the prior's mass $p_n=G_n((0,\ell_n))$ below that level is small enough. The general form is Λ3S(H): $p_n e^{Hn+D_0 d_n}=O(1/d_n)$, which holds e.g. if $p_n\le e^{-(H+\eta)n}$. The default form is Λ3S^∞: $-\log p_n/n\to\infty$, i.e. super-exponentially small, which works for every H. Both forms are the "lower-tail condition"; Λ3S^∞ is its strong (default) form. (HQ clarification 12-03, after the T21-APPX-1 sweep: the first wording named only the super-exponential form.)
- The words "hard floor" and "soft floor" are retired from the paper-facing text. WD and TD apply this once Felipe signs off on that work.

## Decision: the default trend order is k = 2 (Felipe, 12-03)

"set k by default to 2, the user has no native idea if the data comes from a true constant or linear model."

This is recorded as OWNER_RULES O16. The code default (`order = 2L`) is queued for the shared-sampler merge and waits for Felipe's sign-off.

## 12-04 goal (Felipe, end of 12-03)

"tomorrow we need to make sure everything we used, noise distributions, baselines, new priors etc comply and align with the theorem."

**HQ's proposed plan.** Nothing has been dispatched; each item needs Felipe's sign-off (O15). The deliverable is one **compliance matrix**: every ingredient we used, against every hypothesis of Theorems 1 and 2, with each cell giving where it is proved, where it is checked numerically, and where the code matches.

| Ingredient | Hypotheses | Source | Who |
|---|---|---|---|
| Noise laws: Gaussian, mixed normal, Beta × 11 levels | A/B, (T), (M) | T21-APPX-1 (running) | TD |
| Baselines VS and S, with θ* = baseline + q_τ(u), over all 66 cells | V* ≤ V̄, bounded in n | T21-APPX-1, analytic; extend DC1 numerically to all 66 cells | TD + ED |
| Priors P2, P3, P4 (and LU) at their defaults | Λ0, Λ1, support condition | Phase A proofs (prop:P12, prop:tlg, P4) | TD |
| Lower-tail priors (items 5 and 6) at their defaults | Λ0, Λ1, lower-tail condition | Phase A (prop:v5, prop:v6) | TD |
| Code against theorem, for each prior | the prior as sampled = the prior in the theorem; κ, ℓ_n, the hyperparameters, k = 2 | Alignment registers (v4, plus the SF register), Astra reviews, H01–H03 | ED |
| Product choices | σ learned (type 1; theory assumes σ known), raw-λ units (type 1), finite MCMC (type 1) | D4, PLAN_FINAL | HQ, listed for Felipe |

**Output.** TD and ED fill in the matrix. WD then typesets it as an appendix-ready table, using the new names (Theorem 1: support condition; Theorem 2: lower-tail condition).

**Gate to Lean (Felipe, 12-03):** "If all assumptions can be either proven or empirically verified with good confidence then we save all that information and begin writing the lean code after that day, when I sign it off."

1. Every cell of the compliance matrix must be either PROVED or EMPIRICALLY VERIFIED with good confidence.
2. All of it is saved: the matrix and its sources are committed and pushed.
3. LD starts the Lean formalisation of Phase A the day after, and only once Felipe signs off.

If a cell can be neither proved nor verified, it is reported to Felipe before any Lean work.

**Open naming point for Felipe:** the paper already has a Theorem 1 (the frequentist result) and a Theorem 2 (`thm:joint`). "Theorem 1 and 2" is the T21-internal naming. The final numbering in the paper is decided when WD integrates the result (for example, Theorems 3 and 4). That decision is Felipe's.

## FULL STOP (Felipe, 12-03 evening): "Tell everyone to stop immediately and to continue later"

HQ sent the stop to TD, ED, WD, LD and CD, telling each to cancel its subagents, commit locally and go idle.

- **TD:** T21-APPX-1 was stopped at the R2 judge, which was cancelled. Restart: re-run the R2 judge on the council reviews (e6c23e8), then the close-out pass, then hand off to WD.
- **Everything else:** already idle or paused. Phase B is paused (`PHASE_B_PAUSED.md`).
- **Resume:** only on Felipe's go. The 12-04 agenda is above (the compliance matrix, then the gate to Lean).

## Plan for the following days (Felipe, 12-03 night; not a greenlight yet)

"for VS and S we will re do everything, ADMM and Onizuka 2023 for n=500, n=1000 and n=200 the same for air data. But will begin with VS and S, but we need a specific candidate, that performs well and seems like a natural choice given our initial naive Gamma idea."

**Scope:**
- Redo the full VS and S simulation comparison: our method, ADMM and Onizuka (2023), at n = 500, 1000 and "200". It is unclear whether 200 means 200 or 2000; to confirm with Felipe.
- Then the same comparison on the air data.
- Start with VS and S, on the individual (single-τ) sampler.

**Candidate prior.** It must perform well and be a natural continuation of the naive Gamma prior. HQ's options for Felipe:
- **P1:** the naive Gamma(a0, b0) on raw λ, truncated to λ ≥ ℓ_n. This is the current prior plus the floor. It is proved under Theorem 1 (prop:P12), and the code exists (`hyper = "p1"`, Test 11 signed off). It has not been piloted in T21.
- **P2:** Gamma(a0, b0·n^{-r}), truncated. This is the piloted prototype: big wins on S, a 12.5% loss on VS at n = 1000, and the n = 4000 mixing failures are attributed to identical starts.

**Air data rule (Felipe, 12-03 night):** "we need to know before hand what will we do for the air data simulation exercise, which one we are going with, regardless it satisfies the theorem or not, we won't get into it, however we need a running horse."

- One prior (the "running horse") and its full configuration are fixed **before** any air-data fit. The air-data configuration is pre-registered, as was done for E-19 (O12).
- Whether the air data satisfy the theorem's assumptions is **not** examined.
- The horse is chosen from the VS/S results. Once fixed, it is not changed after air-data results are seen.

## ED plan for 12-04 (Felipe, 12-03 night, verbatim, in order; HQ to remind Felipe on 12-04)

1. "Tomorrow we leave all samplers up and running." This covers all the T21 samplers: P1, P2, P3, P4, prior 5 (growing-shape Gamma) and prior 6 (ramp-Pareto).
2. "Saturday is experiments day to select either 1 for all or 1 for S/VS and 1 for air data." On Saturday 12-05 the experiments select the running horse(s). The outcome is either one prior for everything, or one prior for S/VS and a separate one for the air data. That choice is Felipe's, made from the Saturday results.
3. "i dont want huge experiment with colosal number of seeds" … "just enough for us to get a clear sense of what works best." The Saturday experiments are kept small: a modest number of seeds per cell, enough to choose between priors, not a full study.
4. "We will do n=500, 1000, 2000 only for inner quantiles." The sizes are n ∈ {500, 1000, 2000}; this settles the earlier 200-vs-2000 question. Only the inner quantile levels are used; which τ set is to be confirmed with Felipe.
5. "first I wanna know what we will run up against, so Sunday is to run Onizuka 2023." **Sunday 12-06: run the Onizuka comparator** on VS and S, to know the benchmark first.
   - The paper is Onizuka, Hashimoto & Sugasawa, *Fast and locally adaptive Bayesian quantile smoothing using calibrated variational approximations*, Statistics and Computing 34(1), 2024, doi 10.1007/s11222-023-10327-y. It is in `paper/references.bib` as `onizuka2024fast`. The PDF is **not** in `literature/`.
   - The code is `experiments/extreme_quantiles/packages/Extreme_Onizuka/source/BQTF-function.R`, which defines `BQTF.MCMC.HS.multi`, `BQTF.MCMC.Lap.multi`, `BQTF.VB.HS.multi`, `BQTF.VB.Lap.multi` and `BQTF.CVB.multi`. Earlier runners exist: `experiments/extreme_quantiles/packages/Extreme_Onizuka/worker_onizuka.R`, `experiments/air_simulation/onizuka_laplace_20261023/`, and `archive/munich_rent/code/Others/Munich_Onizuka_HS_k2.R`.
   - The ADMM comparator is `method/admm_qtf/ADMM_QTF_Individual.R`.
6. "inner is in my paper from 5% to 95%." The levels are τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}, as in `paper/sections/simulations.tex:19`.
   - In the paper the Onizuka comparators are its **Laplace and horseshoe Gibbs samplers** (`BQTF.MCMC.Lap.multi`, `BQTF.MCMC.HS.multi`), not CVB.
   - Unless Felipe says otherwise, Sunday uses the same two.
7. "Sunday to fit Onizuka all sizes MCMC Lap and Hs." Confirmed. On Sunday 12-06 ED fits `BQTF.MCMC.Lap.multi` and `BQTF.MCMC.HS.multi` on VS and S, at n ∈ {500, 1000, 2000} and τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}.
8. "Monday is to run ADMM." **Monday 12-07:** ED runs the ADMM comparator (`method/admm_qtf/ADMM_QTF_Individual.R`) on VS and S, at n ∈ {500, 1000, 2000} and τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}.
9. "Make sure it follows Brantley (2020) paper." The ADMM run must follow Brantley, Guinness & Chi (2020), *Baseline drift estimation for air quality data using quantile trend filtering*, AOAS 14(2), doi 10.1214/19-AOAS1318 (`brantley2020baseline`).
   - **Current state.** `method/admm_qtf/ADMM_QTF_Individual.R` says it ports the authors' `detrendr` package: Algorithm 1 with windowed consensus ADMM, and eBIC, SIC or validation for choosing λ. The paper's current setting (`paper/sections/simulations.tex:19`) is "ADMM selects λ by extended BIC over a 25-point logarithmic grid, and a replication is discarded when any candidate on the grid fails to converge."
   - **Before Monday.** ED checks the code and the settings item by item against Brantley (2020): the objective, the solver, the λ-selection criterion and its constants (e.g. the eBIC γ), the grid, convergence, and the treatment of failed fits. ED writes the mapping down with citations. Any departure is either fixed or reported to Felipe.
   - **Missing:** the Brantley PDF is **not** in `literature/`, and neither is the Onizuka PDF. Felipe should add both. They stay local.
10. "Tuesday we fit our best candidate." **Tuesday 12-08:** ED fits the running horse selected on Saturday on VS and S, at n ∈ {500, 1000, 2000} and τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}. These are the same cells as the Onizuka (Sunday) and ADMM (Monday) fits, on the same data.
11. "we repeat the cycle the next 3 days for the air data." **Wed 12-09, Thu 12-10, Fri 12-11:** the same cycle on the air-data simulation.
    - Wed: Onizuka MCMC Laplace and HS.
    - Thu: ADMM (Brantley 2020).
    - Fri: the air-data running horse.
    - The air-data horse and its full configuration are pre-registered before any air-data fit. It is the Saturday choice, either the same horse as VS/S or a separate one.

| Day | Plan |
|---|---|
| Fri 12-04 | All samplers up and running |
| Sat 12-05 | Small experiments: pick one horse for all, or one for VS/S and one for air |
| Sun 12-06 | VS/S: Onizuka MCMC Laplace + HS |
| Mon 12-07 | VS/S: ADMM (Brantley 2020 conformance) |
| Tue 12-08 | VS/S: our best candidate |
| Wed 12-09 | Air: Onizuka MCMC Laplace + HS |
| Thu 12-10 | Air: ADMM |
| Fri 12-11 | Air: our pre-registered candidate |

**Common settings:** n ∈ {500, 1000, 2000}; τ ∈ {0.05, 0.25, 0.50, 0.75, 0.95}; individual sampler; k = 2. The data are frozen before each cycle, so that all methods fit the same replications.
12. "All simulations in NOTS." Every fit in this plan runs on NOTS: the Saturday experiments, Onizuka, ADMM and our candidate, for both VS/S and air. Nothing runs on the PC (E2a), and the NOTS rules apply: at most 600 Slurm tasks queued or running, nothing IT could flag, and the outage protocol.

## NOTS scheduling decision (Felipe, 12-03 night): **SMC first**

- **SMC Phase A** (1M-predictor replication, ~25k CPU-h) has NOTS from about 12-04 midday to about 12-09.
- **BQTF's small Fri 12-04 and Sat 12-05 work** (sampler tests and selection experiments) runs alongside, inside the shared 600-task cap and the E28 notices.
- **BQTF's six fit-cycle days** (VS/S, then air: Onizuka, ADMM, our candidate) start when SMC sends "NOTS released", around 12-09, and run to about 12-15. The day order is unchanged; only the dates shift.
- **SMC Phase B** waits until BQTF's cycles finish.

## Joint (multi-quantile) sampler with the new prior (Felipe, 12-03 night)

"how about the joint quantile? when are we going to build it, theorem or not for that case, we need to build it."

- **Requirement.** Build the joint sampler with the chosen candidate prior, with or without a theorem. No T21 theorem covers the joint case (single τ only), and that is accepted.
- **Today.** `method/joint/Joint_Sampler_PMALA_Augmented.R` uses λ_j ~ Gamma(a0, b0) per level, with no floor, coupled across levels by the ordering (non-crossing) indicator. The individual sampler already has the pieces needed: the exact truncated draw `rtgamma_lower` and the floored ASIS.
- **HQ's proposed timing** (not dispatched; needs Felipe's greenlight):
  - ED builds and tests the joint version during SMC's Phase A window, about 12-06 to 12-09. BQTF can't run heavy compute then anyway, and the build needs only small test batches.
  - The candidate prior comes from Saturday's choice.
  - Joint extreme-quantile fits (paper levels τ ∈ {0.90, 0.93, 0.96, 0.97, 0.98, 0.99}) are added as extra cycle days after the six-day inner/air cycle.
**Joint decision (Felipe, 12-03 night)** supersedes HQ's proposed timing above. The joint running horse is set **during the three VS/S inner-quantile days** by a separate, independent Opus lead (CW). The inner-quantile cycle has its own Opus lead. Each lead may spawn workers and helpers. See OWNER_RULES E30. BQTF keeps one NOTS batch in flight at a time, at most 500 tasks.
**Joint extreme-quantile refit (Felipe, 12-03 night):** "for the joint quantile we will keep n=500. so the table stays, we only update the individual and joint sampler results, both can be done the next day after air data."

- The extreme-quantile experiment stays at **n = 500 only**, at the paper's levels τ ∈ {0.90, 0.93, 0.96, 0.97, 0.98, 0.99}.
- The paper's extreme-quantile table **stays**. Its Onizuka and ADMM rows are not refit.
- Only **our two rows** are refit: the individual sampler with the chosen horse, and the joint sampler with the joint horse.
- Both run on **cycle day 7**, the day after the air-data candidate day.
**Real-data applications (Felipe, 12-03 night):** "then the next 1 day after that we need to re run air data - real data - experiment with our method, and re run the other data application in 1 day the next day."

- **Cycle day 8:** rerun the **real air-quality application** (`paper/sections/data_application.tex`, §"Air-quality sensor data") with our method and the chosen horse. That application is SPod d, June 15 2018, n = 8,640, τ ∈ {0.01, 0.05, 0.10}, k = 2. The paper currently uses Gamma(n, 1e-2).
- **Cycle day 9:** rerun the **other application**, the Dutch growth centiles (§"Growth centiles for Dutch children"; 4,817 boys and the girls in the appendix; τ ∈ {0.1, 0.3, 0.5, 0.7, 0.9}; k = 2), with our method. The LMS benchmark is not refit.

## OFFICIAL schedule (Felipe, 12-03 night): **BQTF first**. This supersedes "SMC first".
See `hq/T21_menu/SCHEDULE_2026-12.md`. BQTF holds NOTS from Fri 12-04 to Sat 12-12; cycle days 7–9 are merged into Sat 12-12; SMC Phase A starts Sun 12-13. SMC BVS HQ has been notified.
