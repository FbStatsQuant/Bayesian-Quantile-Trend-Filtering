# E30 mixing probe (PC, 12-07): the floored joint sampler at J = 3 and J = 6

**Status:** DONE (14:10 CT). **This is a PROBE, not the D1 standard.**
- The runs are short: J = 6 at 12k sweeps with a 4k burn-in; J = 3 at 22k with 7k.
- They used 2 chains per cell. VS Mixed J = 6 has 4.
- There is one data seed, and the PC was loaded.
- No gate of `VALIDATION_PLAN.md` §6 is computed or claimed here.
- Nothing in the sampler, the runner, the plan or the gates was changed.

**Ordered by:** Felipe, 12-07, via the ED. **Author:** Opus helper (joint team).
**Files:**
- `probe_read.R`, the reader;
- `results/final_levels.csv`, per level;
- `results/final_chains.csv`, per chain;
- `results/final_lambda_ipm.csv`, per chain × level, for the ED's max-λ / IPM question;
- `results/w12_*.csv`, the 2-chain read of VS Mixed J6 (chains 0, 3);
- `logs/`, `lane.ps1` and the manifests.

The `.rds` fits are in `run/out/` (gitignored, on this PC only).

## 1. Setup

- **Code:** `run/code/` was staged with `sampler/stage_code.sh`. Every sha256 prefix matches the plan's §7 table: H 0f6cc26d, H01 ce4cf22c, box e42e541e, OLD 339a1660, E30 78e7300d, sqrt kernel 5fa071fa, generator 300d2b66, joint_run.R ce69d51d (an unchanged copy in `run/`), harness_priors.R 9bee99e3, joint_read.R 4dcfa473.
- **Runner:** `joint_run.R` unchanged, so the probe has the plan's E30 settings:
  - P2;
  - a 200-sweep warm-up with λ held;
  - the uncapped square-root metric;
  - 40 line directions in burn-in, then the E24 rule frozen;
  - ASIS with q ∈ {10, 20, 40};
  - δ frozen after burn-in;
  - z unclamped, with the guard set to stop.
  The starts are λ⁽⁰⁾ = μ_c ℓ_n, μ = (1.01, 10, 100, 1000) for chains 0–3. ℓ_n = 559, so λ⁽⁰⁾ = 565 / 5.6e3 / 5.6e4 / 5.6e5. The chain seeds are validation A's.
- **Data:** the paper's generator, n = 500, **data seed 1**.
- **Cells:**
  - VS Mixed (the R6 stress design) and S Normal (the other baseline and noise);
  - J = 6 at τ ∈ {0.90, 0.93, 0.96, 0.97, 0.98, 0.99}, and J = 3 at {0.90, 0.96, 0.99};
  - IND (J = 1, the same sampler, bit-identical to the harness individual sampler) at 0.90 / 0.96 / 0.99, 12k/4k, 2 chains.
- **Reader:** `probe_read.R`. Its split-R̂ (rank-normalised, bulk and folded), bulk ESS, tail ESS and pooled bands are `joint_read.R`'s **own functions**, parsed from the frozen file and run unchanged. θ diagnostics use the thinned-by-5 traces at 41 coordinates, as in D1.
- **Load:** the 8-core PC was at 100% CPU for most of the probe, with 5 agents and about 8–10 other R processes. The ED's budget was ≤ 2 concurrent probe processes (4 for the first 2 minutes of timing, before the budget arrived).
  - Seconds per sweep varied 2× with the load: J = 6 took 0.115–0.123 s/sweep at 11:30–12:00 and 0.058 s/sweep at 12:55–13:10.
  - **So ESS per second is load-confounded.** §4 also gives ESS per 1,000 sweeps, which is not.
- **Lost rows:** a J = 6 VS Mixed pair at 22k/7k (rows 23–24, meant to test the length extrapolation) hit the 30-min watchdog when the load rose again and was killed (`lane_log.txt`). Nothing of it is used.

## 2. Validity (the D0 quantities), all 22 fits

- No stop.
- n_z_guard = 0, n_line_round = 0 and n_sigma_guard = 0 everywhere.
- Min gap over the stored draws and over every post-warm-up sweep ≥ 6.3e-8 (> 0) in every joint chain.
- Crossings of the pooled estimate: 0.

**D0 looks on track.**

## 3. Per level: convergence, ESS, sampler behaviour, accuracy

Abbreviations: R̂ = max of the bulk and folded split-R̂; worst θ = the worst of the 41 coordinates; ESS_U, ESS_λ, ESS_ll = bulk ESS of U, λ and the log-likelihood; tail = min tail ESS over the 41 coordinates (NA = undefined: some split-half has no tail exceedance at that coordinate; **NA fails D1**). "box" = support-rejection share of P-MALA; "floor" = share of retained λ < 1.01 ℓ_n; line_q = frozen line directions per chain; coverage from the pooled 95% band.

### VS Mixed, J = 6, 4 chains × 8k retained (the stress design)

| τ | R̂ logλ / U / ll / σ / worst θ | ESS_U / ESS_λ / ESS_ll | tail (NA coords) | acc | box | floor | line_q | MSE | cover | MCIW |
|---|---|---|---|---|---|---|---|---|---|---|
| 0.90 | 1.16 / 1.17 / 1.11 / 1.01 / 1.19 | 17 / 17 / 23 | NA (12) | .44 | .37 | 0 | 34/32/21/22 | .0472 | .70 | .44 |
| 0.93 | 1.26 / 1.26 / 1.29 / 1.03 / 1.27 | 11 / 12 / 10 | NA (17) | .39 | .51 | 0 | 35/34/20/19 | .0539 | .59 | .39 |
| 0.96 | 1.38 / 1.38 / 1.35 / 1.09 / 1.48 | 9 / 9 / 9 | NA (28) | .37 | .57 | 0 | 37/35/21/20 | .0748 | .57 | .38 |
| 0.97 | 1.34 / 1.35 / 1.48 / 1.12 / 1.58 | 9 / 9 / 8 | NA (30) | .34 | .60 | 0 | 37/37/23/14 | .0844 | .58 | .41 |
| 0.98 | 1.40 / 1.42 / 1.70 / 1.17 / 1.58 | 8 / 8 / 6 | NA (35) | .34 | .59 | 0 | 39/37/17/13 | .1005 | .54 | .44 |
| 0.99 | 1.27 / 1.27 / 1.36 / 1.17 / 1.50 | 11 / 11 / 9 | NA (28) | .41 | .40 | 0 | 43/21/15/13 | .1179 | .65 | .53 |

**Why chains 1 and 2 disagree.** After the warm-up, the started-high chains' λ climbs well above λ⁽⁰⁾:
- chain 2 reaches 1.2–1.8e6 and chain 3 reaches 1.5–2.8e6 in burn-in; chain 1 only reaches 1.2–4.3e5;
- this is the E-13a mechanism: the warm-up mode is sparse in Dθ, so λ is drawn high.

Chain 3 is back near its retained median (within a factor 2) by sweep 700–3,150. **Chains 1 and 2 are not:**
- at most levels they never come back within the 4k burn-in (`sweep_lambda_within2` = NA);
- they have retained-phase excursions to λ = 0.5–2.3e5, against a median of 2–5e3;
- their box rejections are 0.54–0.70, and line_q froze at 13–23 against 32–43 in chains 0 and 3.

**Chains 0 and 3 alone** (the `w12` read, 2 × 8k):

| τ | R̂ max (worst θ) | ESS_U / ESS_λ / ESS_ll | tail |
|---|---|---|---|
| 0.90 | 1.05 (1.02) | 69 / 71 / 233 | 586 |
| 0.93 | 1.08 (1.08) | 87 / 93 / 88 | 310 |
| 0.96 | 1.18 (1.18) | 27 / 28 / 168 | 102 |
| 0.97 | 1.15 (1.15) | 16 / 17 / 30 | NA |
| 0.98 | 1.32 (1.32) | 103 / 115 / 6.4 | NA |
| 0.99 | 1.12 (1.12) | 126 / 136 / 89 | NA |

### VS Mixed, J = 3, 2 chains × 15k retained

| τ | R̂ max (worst θ) | ESS_U / ESS_λ / ESS_ll | tail | acc | box | floor | line_q | MSE | cover | MCIW |
|---|---|---|---|---|---|---|---|---|---|---|
| 0.90 | 1.01 (1.01) | 223 / 227 / 369 | 2344 | .50 | .23 | 0 | 36/38 | .0426 | .75 | .46 |
| 0.96 | 1.02 (1.01) | 244 / 253 / 342 | 1387 | .51 | .36 | 0 | 45/46 | .0824 | .61 | .40 |
| 0.99 | 1.01 (1.01) | 285 / 294 / 377 | 788 | .49 | .23 | 3e-5 | 49/51 | .1570 | .40 | .39 |

### S Normal, J = 6, 2 chains × 8k retained

| τ | R̂ max (worst θ) | ESS_U / ESS_λ / ESS_ll | tail | acc | box | line_q | MSE | cover |
|---|---|---|---|---|---|---|---|---|
| 0.90 | 1.01 (1.01) | 189 / 191 / 402 | 902 | .51 | .13 | 15/12 | .0104 | .90 |
| 0.93 | 1.04 (1.03) | 109 / 114 / 64 | 263 | .54 | .23 | 18/12 | .0147 | .88 |
| 0.96 | 1.05 (1.03) | 60 / 61 / 64 | NA (1) | .55 | .31 | 22/13 | .0178 | .58 |
| 0.97 | 1.08 (1.08) | 46 / 46 / 63 | 218 | .55 | .36 | 22/15 | .0267 | .53 |
| 0.98 | 1.14 (1.14) | 12 / 12 / 14 | 47 | .55 | .35 | 25/16 | .0277 | .44 |
| 0.99 | 1.02 (1.02) | 135 / 136 / 163 | 338 | .53 | .24 | 25/18 | .0288 | .41 |

### S Normal, J = 3, 2 chains × 15k retained

| τ | R̂ max | ESS_U / ESS_λ / ESS_ll | tail | box | MSE | cover |
|---|---|---|---|---|---|---|
| 0.90 | 1.02 | 214 / 215 / 274 | 783 | .08 | .0125 | .93 |
| 0.96 | 1.04 | 48 / 49 / 56 | 789 | .25 | .0255 | .75 |
| 0.99 | 1.06 | 34 / 34 / 65 | 235 | .15 | .0338 | .37 |

### IND (J = 1), 2 chains × 8k retained, same data

| Design, τ | R̂ max | ESS_U / ESS_λ / ESS_ll | tail | acc | δ | line_q | MSE | cover |
|---|---|---|---|---|---|---|---|---|
| VS Mixed 0.90 | 1.01 | 116 / 117 / 108 | 546 | .49 | 0.10 | 31 | .0519 | .79 |
| VS Mixed 0.96 | 1.01 | 219 / 224 / 286 | 1280 | .50 | 0.10 | 46 | .0841 | .69 |
| VS Mixed 0.99 | 1.02 | 285 / 302 / 418 | 641 | .50 | 0.10 | 61 | .2080 | .30 |
| S Normal 0.90 | 1.04 | 72 / 72 / 86 | 319 | .50 | 0.10 | 14 | .0134 | .93 |
| S Normal 0.96 | 1.02 | 96 / 97 / 92 | 498 | .52 | 0.09 | 19 | .0252 | .87 |
| S Normal 0.99 | 1.02 | 79 / 81 / 100 | 287 | .50 | 0.10 | 38 | .0406 | .34 |

## 4. ESS per unit time, and the joint against the individual sampler

ESS per 1,000 sweeps per chain is load-free. Below, "min ESS" is the smallest of ESS_U, ESS_λ, ESS_ll and the tail ESS (the D1 set). Cost per sweep comes from the same-load 12-06 pilot: J1 0.029 s, J6 0.109 s, J3 ≈ 0.057 s.

| Cell | min ESS per 1k sweeps per chain | CPU s per 1k sweeps | min ESS per CPU-s (all J levels) |
|---|---|---|---|
| VS Mixed J6, chains 0 and 3: τ 0.90 / 0.96 / 0.98 | 4.3 / 1.7 / 0.4 | 109 | 0.040 / 0.015 / 0.004 |
| VS Mixed J6, 4 chains | 0.2–0.5, tail NA | 109 | — |
| VS Mixed J3: τ 0.90 / 0.96 / 0.99 | 7.4 / 8.1 / 9.5 | 57 | 0.13 / 0.14 / 0.17 |
| VS Mixed IND: τ 0.90 / 0.96 / 0.99 | 6.8 / 13.7 / 17.8 | 29 per level | 0.23 / 0.47 / 0.61 |
| S Normal J6: τ 0.90 / 0.96 / 0.98 / 0.99 | 11.8 / 3.8 / 0.7 / 8.4 | 109 | 0.11 / 0.035 / 0.007 / 0.077 |
| S Normal J3: τ 0.90 / 0.96 / 0.99 | 7.1 / 1.6 / 1.1 | 57 | 0.12 / 0.028 / 0.020 |
| S Normal IND: τ 0.90 / 0.96 / 0.99 | 4.5 / 5.7 / 5.0 | 29 per level | 0.15 / 0.20 / 0.17 |

A joint run serves J levels at once, but the worst level sets the joint's D1. Fair comparison: J6 costs 109 s per 1k sweeps, six IND runs cost 6 × 29 = 174 s.
- At **J = 6** the joint's min ESS per CPU-second at its worst levels (0.96–0.98) is **6–30× below** IND's (VS Mixed 0.96: 0.015 against 0.47; S Normal 0.98: 0.007 against about 0.2). Sharing the cost across 6 levels (×6) doesn't make up for it at those levels.
- At **J = 3** on VS Mixed, the joint is 1.8–3.6× below IND per level. That is roughly on par once its cost is shared across 3 levels.
- The measured wall-clock ESS/s (in `final_levels.csv`, `ess_gate_min_per_s`) tells the same story, but it is load-confounded: the IND runs met a lighter load, at 0.015 s/sweep.

**Accuracy.** MSE improves with J at every extreme level:
- VS Mixed 0.99: J6 0.118 < J3 0.157 < IND 0.208;
- S Normal 0.99: 0.029 < 0.034 < 0.041.

D4's direction holds on this seed. Against the archived October 7 joint (ARCH, seed 1, VS Mixed 0.96–0.99: 0.0857 / 0.0931 / 0.1089 / 0.1221), E30 J6 with 4 chains has 0.0748 / 0.0844 / 0.1005 / 0.1179, ratios 0.87–0.97, so the D3 direction is fine on seed 1. Current-code OLD was not run.

**Coverage is low at every τ ≥ 0.96, for IND as well**, so it is not a joint-mixing effect:

| Arm | VS Mixed | S Normal |
|---|---|---|
| J6 | 0.54–0.65 | 0.41–0.58 |
| J3 | 0.40–0.61 | 0.37–0.75 |
| IND | 0.30–0.69 | 0.34–0.87 |

At τ = 0.99 all three arms are at 0.30–0.65, and the well-mixed J3 and IND fits are among the lowest.

## 5. Extrapolation to the D1 lengths (linear in retained draws, × 4/chains; assumes the chains are past burn-in)

| Cell | min ESS at 30k/10k × 4 chains | min ESS at 60k/20k × 4 chains | R̂ now | Reachable? |
|---|---|---|---|---|
| VS Mixed J6, chains 0 and 3 only | 0.90: 344, 0.93: 436, 0.96: 132, 0.97: 82 + tail NA, 0.98: 32 (ll), 0.99: 446 + tail NA | 688 / 873 / 265 / 164 / 64 / 891 | ≤ 1.32 | **No** at 0.96–0.98, even at 60k |
| VS Mixed J6, 4 chains | 15–42, tail NA | 31–83 | 1.16–1.70 | **No** |
| VS Mixed J3 | 594 / 650 / 759 | 1189 / 1300 / 1518 | ≤ 1.02 | **Yes** (the 1.01-in-4-of-5 clause is borderline) |
| S Normal J6 | 947 / 320 / NA / 228 / 58 / 674 | 1893 / 640 / NA / 456 / 117 / 1347 | ≤ 1.14 | **No** at 0.98 (and 0.96 tail NA), even at 60k |
| S Normal J3 | 570 / 128 / 90 | 1140 / 255 / 179 | ≤ 1.06 | **No** at 0.96–0.99 |
| IND (2 chains at 30k/10k, as batch B, no ×2) | VS Mixed 271 / 547 / 711; S Normal 179 / 229 / 198 | — | ≤ 1.04 | D4 needs only R̂ ≤ 1.05: **yes** |

## 6. Outlook for the gates (probe evidence, one seed)

- **D0:** on track (§2).
- **D1:**
  - **Not reachable for J = 6** at 30k/10k. On VS Mixed it is not reachable at the 60k/20k extension either: chains 1 and 2's slow λ return from the post-warm-up climb, the tails at 0.97–0.99, bulk ESS at 0.96–0.98.
  - S Normal J6 also fails at 0.98.
  - The extension would probably fail too, and the design would then go to HQ as "not converged".
  - J = 3 VS Mixed would pass.
- **D2:**
  - The MSE side looks fine (ratios 0.87–0.97 against ARCH on seed 1; OLD not run).
  - **The coverage clause (E30 mean coverage ≥ 0.80 in every cell) looks unreachable at τ ≥ 0.96 for any sampler.** IND, with R̂ ≤ 1.02, covers 0.30–0.87 at 0.96 and 0.30–0.34 at 0.99. So it is a property of the posterior, not of mixing.
  - HQ should know this before batch A. The gate is frozen; I changed nothing.
- **D3:** seed-1 ratio against ARCH is 0.97: no sign of degradation.
- **D4:** joint < IND at every probed cell.

## 7. The ED's question: max λ and the IPM branch (E32 REVIEW_KERNELS R1, λ ≳ 3e6)

- **Retained phase: never near the regime.** Max retained λ over every chain and level is 3.4e5 (S Normal J3 0.90, chain 0); for VS Mixed J6 it is 2.3e5. 0% of retained sweeps are > 3e6.
- **Burn-in, from the μ = 1000 start** (λ⁽⁰⁾ = 5.6e5, below 3e6; λ is held through the warm-up and then climbs). These maxima are over the stored burn-in, every 10th sweep:

  | Cell | Max λ in burn-in | Burn-in share > 3e6 |
  |---|---|---|
  | J6 VS Mixed, chain 3 | 1.5–2.8e6 (τ = 0.98: 2.78e6) | 0 |
  | J6 VS Mixed, chain 2 | 1.2–1.8e6 | 0 |
  | J6 S Normal, chain 3 | 1.4–1.8e6 | 0 |
  | **J3 VS Mixed, chain 3** | **4.4e6 (τ 0.96), 7.7e6 (τ 0.99)** | 0.14% and 1.0% |
  | IND (box not used at J = 1, so R1 does not apply) | up to 3.4e6 | — |

  **So validation A (J = 6, n = 500) comes within ≈ 10% of 3e6 in burn-in but did not cross it on this seed.** J = 3 crosses it, briefly, in burn-in only.
- **IPM-branch moves** (`ipm_post` = the retained-phase share of P-MALA moves whose box map took the IPM branch, forward or reverse; burn-in is not stored by the runner):

  | Cell | Share of moves | Moves per 8k (or 15k) retained sweeps |
  |---|---|---|
  | J6 VS Mixed, chains 0 and 3 | 2–7% | 176–532 |
  | J6 VS Mixed, chains 1 and 2 | 6–10% | 510–761 |
  | J6 S Normal | 1–4% | 107–308 |
  | J3 | 1–4% | 156–571 |

  All of these happen at retained λ ≤ 3.4e5, below the faulty regime.
- The hypothesis that λ 1e5–1e6 (where R1 says accuracy is "not faulted, not proved") contributes to chains 1 and 2's high box rejection and slow return is **open**. The probe can't separate it from the sparse-mode climb.

## 8. Sampler-option changes to TRY LATER (none made; for the ED and HQ)

1. **Burn-in / start.** The dispersed starts at μ = 10–1000 climb to 1e5–3e6 after the warm-up and come back slowly at J = 6. Run the plan's 10k burn-in on PC chains 1 and 2 and check that λ returns before sweep 10k (one 30-min check per chain at the lighter load). If it doesn't, consider a shorter or less sparse warm-up for high λ⁽⁰⁾.
2. **Step size.** At J = 6, δ is box-limited:
   - adaptation to acceptance 0.5 (box rejections count as α = 0) drives δ to 0.007–0.08, against 0.10 at IND;
   - box rejections are 0.35–0.70.

   Try `adapt_target` 0.3 (an existing option), or adapt on in-box acceptance only (needs code).
3. **More moves per level:** `K` = 2–3 P-MALA moves per level per sweep (an existing option). Cost is about +40% per sweep.
4. **More line directions:** `line_c` 2.2 instead of 1.1. Line draws are exact and box-respecting; line_q froze at 13–23 in chains 1 and 2.
5. **Design point, not a sampler option:** J = 3 mixes like IND, but 0.96/0.97/0.98/0.99 at spacing 0.01 makes the boxes thin. A move that shifts all levels together (needs new code) would target exactly this.
6. **D2's coverage clause** is a gate question for HQ, not a sampler option (§6).

## HQ note (12-07, after reading §6): λ regime

- **Burn-in reached the large-λ regime.** λ peaked at 2.78e6 at J = 6 (μ = 1000 chain) and at 7.7e6 at J = 3, in about 1% of the burn-in. Both are above the IPM-accuracy threshold of about 3e5 estimated by E30 reviewer 2 (REVIEW2_E30.md R1), so the fixed IPM regime (ab33d2c3) **was exercised in burn-in**.
- **Retained draws stayed below it.** Retained λ was ≤ 3.4e5 everywhere, and 1–10% of retained moves took the IPM branch.
- **Blocker unchanged:** no joint production at n ≥ 1000 before an n ≥ 1000 validation exercises and gates the IPM path.
