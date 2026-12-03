# T-11 ⇄ E-21: the Engineering–Theory plan

> **Calendar note (Theory head, after HQ check).** Entry dates follow the commit calendar (CT). All the T-11 work logged here from the PC restart to the v1 freeze falls on **Wed 2026-12-02 (CT)**, by the git timestamps. Earlier labels "2026-12-03" and "2026-12-04" were wrong and have been corrected to 2026-12-02. The clock times written "~HH:MMZ" are the head's own estimates and do NOT match the commit clock. **The commit hashes and their git timestamps are authoritative.** "Thu 12-03 evening" and "Fri 12-04" are real deadline dates and are unchanged. Records under `rounds/` keep their original wording.

**Status:** v4.1, 2026-12-02 ~00:10Z (exact-ALD arm F.3 added; v4 ~23:50Z) (§F, VS and S only, overrides §B–§D where they conflict; v3 HQ-approved ~20:00Z), between the Theory head (PC) and the Engineering head (PC), who work on a direct line by Felipe's order of 12-02. It merges Theory's proposal with Engineering's questions and hand-off proposal of the same hour. Any later change goes through this file, with a log entry in §E.

**Scope of the evidence.** Every T-11 result cited here is **PRE-REVIEW**.
- The finalised WRITEUP, with the R0 fixes, is still being written.
- Round R1 on the core results started on 12-02 ~18:45Z.
- Labels are those of WRITEUP 82b7bb0 as corrected by the R0 rulings (`rounds/R0/head_rulings.md`). The statements are on `THEOREM_SHEET_v2.tex`.
- Simulations are evidence. They never change a PROVED or FALSE label.

**Notation.** k = 2, r = k+1 = 3, m = n − r.
- λ is the **raw** penalty on ‖D^{(r)}θ‖₁: given λ, each coordinate of D^{(r)}θ is Laplace with density (λ/2)e^{−λ|u|}. This is prior scale `"none"` in the runner, which Engineering confirms.
- The floor is ℓ_n = κ·n^{r−1/2} = κ·n^{2.5} on the raw λ.
- σ is learned with the sampler's IG prior unless an arm says otherwise.

## F. FELIPE DIRECTION (2026-12-02 ~23:45Z): VS and S only (overrides §B–§D wherever they conflict)

**The rule.** Engineering testing uses **only the paper's interior designs, the VS and S signals**, with the paper's noise families (Gaussian, mixed-normal, Beta). The air model (seasonal term plus trend) is excluded. Every other truth (zero, polynomial, kink, step, generic smooth) and every special noise law (exact ALD, uniform ±40, the B1 law, Cauchy) is **not run**. Theory lists them in §F.2; HQ puts them to Felipe. Nothing in §F.2 runs on Theory's or Engineering's reading.

### F.1 What can be tested within VS and S (paper noise, σ learned unless stated)

Both signals lie in the discrete V* ≤ V̄ class at k = 2 (paper App. B, `tab:ass:tv`). S = sin(2πu) also lies in W^{3,2}. VS is smooth, but with a localized bump and V* ≈ 7.3e3, so its constants are large.

| Check | Arms | Prediction (squared-error slope in n) | Bears on | Kind |
|---|---|---|---|---|
| V-a | **P1, P2, P3** (floored; κ = 1e-4 primary) | ≈ −5/6 on VS and S, at every τ of the paper, under A/B + (M) | **cor:A1L** (PROVED, pre-review). This is G1's core statement for the recommended prior P2. | test of a PROVED item |
| V-b | **DET**, c ∈ {1, 1e-2}, σ fixed | ≈ −5/6, and no steeper | the paper's **Theorem 1** (any fixed σ₀), and prop:B's "no gain" (weakly; see F.2-b) | test of a PROVED item |
| V-c | **P4** (gated on R1 and Felipe's prior choice) | S: ≈ −6/7 times a β_n factor (Sobolev row). VS: −5/6 row. | cor:A2L | test of a PROVED item, when ungated |
| V-d | **G, BP** (no floor) | none proved | O2, the paper's configuration | evidence only |

**Counts against (as §C):** a P1/P2/P3 slope clearly shallower than −5/6 at n ≥ 2000 on S or VS, with a 95% CI excluding it and the local slope not moving toward it. Flag it to Theory.

**First pilot under this rule (replaces §D's):**
- arms G, BP, P2 (κ = 1e-4) and DET (c = 1);
- truths VS and S; Gaussian noise; τ = 0.5; σ learned (DET: σ fixed);
- n ∈ {250, 1000}, 3 reps;
- total 48 fits.

It runs after the cap diagnostic and the frozen-δ exactness tests (HQ v3 sequencing). Engineering costs it to HQ.

### F.2 Checks that need another truth or noise law: NOT RUN, for Felipe's decision via HQ

| # | Needs | Why VS and S cannot do it | Bears on | Theory's priority |
|---|---|---|---|---|
| F.2-a | **exact ALD noise** on VS and S | thm:V1 (beta-prime adapts) and prop:fg (the current Gamma is slow, n^{−1/4}) are proved **only** under exact ALD. Under the paper's noise no theorem covers G or BP without a floor. | thm:V1, prop:fg | **high**: the only test of the beta-prime adaptation claim and of the current prior's slow rate |
| F.2-b | **a zero or polynomial truth** | On VS and S the contrast between DET (−5/6) and an adaptive prior (−6/7) is 0.833 against 0.857, which no feasible n separates. At a polynomial truth it is −5/6 against ≈ −1. | prop:B (Meng's contrast: deterministic λ cannot exploit smoothness); cor:A2L row (c) | **high**: the clean empirical face of Meng's story |
| F.2-c | **kink or step truths** (BV order s < 3) | VS and S are smooth, so they cannot test adaptation to rougher truths | thm:V1 rows s = 1, 2 (k chosen too large: Meng's Q2); prop:high | medium |
| F.2-d | **uniform ±40 noise, θ* = 0, σ = 1** | it is the exact law of the counterexample | prop:C(a) (why a floor is needed); cor:A1 contrast | medium (illustration of a FALSE claim) |
| F.2-e | **the B1 heavy-tailed law, θ* = 0** | it is the exact law of the counterexample | prop:B1 (learned σ needs a moment) | low |
| F.2-f | **Cauchy** | no theorem applies | — | drop |

**Felipe's ruling on §F.2 (OWNER_RULES E0, e4fadb4):** F.2-a is **ALLOWED**. F.2-b, -c, -d, -e and -f are **NOT ALLOWED**: they are theory only and are never run.
- Consequence for Meng: prop:B's contrast (a deterministic λ stuck at −5/6, against adaptive priors) gets **no empirical test**. It is shown by proof only. On VS and S the two slopes, −0.833 and −0.857, cannot be separated.

### F.3 v4.1: exact-ALD arm on VS and S (Felipe-approved F.2-a)

- **Design.** The truths are VS and S. The noise is exact ALD at the fitted τ = 0.5, with one common scale σ*; Engineering picks σ* to match the scale of the paper's Gaussian design. σ is learned with the sampler's IG prior. The arms are G (Gamma(1, 1e-3)) and BP (1, 1, 1000). The cap fix is in both, once signed off. Report in raw λ units.
- **Predictions.**
  - **BP (thm:V1, PROVED, pre-review).** Slope about −5/6 on VS and about −6/7 on S (S is in W^{3,2}). |σ − σ*| contracts.
  - **G (prop:fg, PROVED, pre-review).** The squared error is at least about c₀(b0/n)^{1/4} at every truth with ‖D^{(3)}θ*‖₁ bounded, which includes VS and S. So G's slope flattens toward −1/4 as n grows.
    - Heuristic with constants omitted: on S, the rates separate visibly by n = 4000, with (b0/n)^{1/4} ≈ 0.022 against V*^{1/3}n^{−5/6} ≈ 0.0054.
    - On VS they do not separate at feasible n (≈ 0.022 against ≈ 0.019).
    - **So S is the informative signal for prop:fg.**
- **Counts against.** At n ≥ 2000 on S:
  - a BP slope clearly shallower than −5/6 counts against thm:V1;
  - a G slope clearly steeper than −1/4, with G's error not exceeding BP's, counts against prop:fg.
- **Pilot, for the cost.** Arms G and BP; truths VS and S; n ∈ {250, 1000}; 3 reps; 24 fits. A slope campaign would extend it to n ∈ {250, 500, 1000, 2000, 4000} with about 10 reps, and that needs HQ's OK after the pilot.

**Superseded by §F:** §B Part A as an Engineering design (it becomes F.2-a, -b and -c), the S1/S2/S3 stress tests (now F.2-d, -e, -f) and the §D first pilot. §A (samplers), §A.1 (recovered code, cap fix) and the §D protocol are unchanged.

## A. Samplers (Engineering's Q2)

| Arm | Prior on λ | Blocks (confirmed) | Build order |
|---|---|---|---|
| **G** | Gamma(1, b0 = 1e-3), the current prior | unchanged | comparator, exists |
| **BP** (WRITEUP row B0) | λ \| b ~ Gamma(a, b), b ~ Gamma(α, β), (a, α, β) = (1, 1, 1000); joint sampler β = 100 | **Confirmed as Engineering read it.** The λ \| b, θ draw is the current draw with b0 replaced by the current b. Then b \| λ ~ Gamma(a+α, β+λ). The ASIS term is aη − b·e^η with b held. If λ is ever moved with b integrated out, refresh b \| λ_new immediately (R0 F8). | **1st** |
| **DET** | fixed λ = c·n^{2.5}, σ fixed at σ* (Part A), **c ∈ {1, 1e-2}**. c = 1 is the paper's and Felipe's default (option (c)), and it is close to the only cap-fixed BP posterior so far (zero truth, n = 1000: λ̃ ≈ 1.3e7, c ≈ 0.4). c = 1e-2 is a second value two decades lower, which tests that the slope does not depend on c. prop:B predicts a slope ≈ −5/6, and no steeper, for **every** fixed c; c changes only constants. | no λ block | **1st** (trivial) |
| **P3** | BP truncated to λ ≥ κ·n^{2.5} (the joint density is conditioned, so b \| λ is unchanged) | the λ draw is a truncated Gamma, still exact | **2nd** |
| **P4** | K(λ) = nλ^{−1/3} ~ Gamma(v, β_K), truncated to K ≤ K(ℓ_n) | The η = log λ conditional is strictly log-concave. Use **ARS**, or the recovered independence-MH draw if its acceptance is ≥ ~20% (§A.1); both are exact with no tuning. A slice step has a width, so avoid it. Start from ‖Dθ‖₁ > 0; the conditional is improper at U = 0 (R0 F8). Add a small-n exactness test against grid integration. | **build 3rd; campaign gated** (below) |

**κ (P3 and P4), revised in v2.** The stored posterior λ at n = 500 (E-08, VS, Normal noise) is about 2e3, which is λ/n^{2.5} ≈ 3.6e-4. But the recovered Owls pilots (§A.1) show that the uncorrected sampler barely mixes θ once λ ≳ 1e4. With the cap fix, λ reaches 1e6–4e7 on smooth and zero truths. **So the stored λ values are probably mixing artefacts and are not a guide to κ.** The theory allows any fixed κ > 0, and its constants worsen as κ shrinks.
- **Primary κ = 1e-4.**
- **Sensitivity κ = 1e-2.** This matches Engineering's existing `p4` setting.
- Report the fraction of λ draws within 1% of the floor in every cell.
- On smooth truths the posterior λ is larger, so the floor matters less. On rough truths a binding floor is exactly what the theory predicts will slow the rate (prop:high).

**P4 hyperparameters.** v = 1 in two variants:
- **P4-log:** β_K = log n. This is the theorem's oracle-free choice: cor:A2L, growing rate 1 ≤ β_n ≤ log n, at a factor β_n.
- **P4-1:** β_K = 1. This is a practical fixed rate. The theorem's sufficient fixed-rate threshold 2s_-^{−1/r}b_*(k, s_-f̲) is a very conservative constant, so P4-1 is **not** certified by the theorem; it is evidence only.

Caution: the prior cost β_K·K pushes toward over-smoothing. At n = 500, a K near 40 costs about 250 nats under P4-log, so expect visible over-smoothing of rough truths at small n.

**P4 gate.** The P4 campaign waits for R1's ruling on thm:AL / cor:A2L.

**ARS meets the samplability rule (HQ ruling, 2026-12-02).** Felipe's rule is "the rest is conjugate or at least samplable". An exact draw from a log-concave conditional, with no tuning and no MH, qualifies. This is also recorded in ADVISER_BRIEF §5.

Building and testing P4 may proceed now.

### A.1 Recovered Owls E-21 code (added in v2)

The code is in `engineering/E21_Hier_Lambda/` (moved there by HQ ruling; first recovered as f6046e2, snapshot 73dd7d4). Theory's rulings on it:

| Recovered item | Theory ruling |
|---|---|
| `gamma_rate` (B0 beta-prime, 1/1/1000, block 3c b \| λ) | **= arm BP.** Use it, after the exactness tests in §D. |
| `p4` (P4 on raw λ: κ = 1e-2, β_n = log n, v = 1; independence MH from a truncated Gamma; F8 guard) | **= arm P4-log**, the version cor:A2L is about: a raw λ independent of σ. Independence MH is exact and has no tuning, so it is acceptable. Report its acceptance rate, and switch to ARS if acceptance is below ~20%. Run κ ∈ {1e-4, 1e-2}. Add P4-1 (β_K = 1). |
| `p4eff` (P4 on ψ = λσ, κ = 1e-6, β_n = max(1, log log n)), cited as "Theory A2e" | **Not covered by any theorem in the repo.** No A2e draft exists in git: it was Owls-only and is lost. Its content is unknown to the current Theory head and **must not be cited**. thm:AL takes λ ~ G_n **independent** of σ ~ IG, and a prior on λσ breaks that independence. Keep `p4eff` only as an exploratory arm labelled "no theorem". |
| "Cap fix" (Fable "fix L"): square-root metric kernel without the 1e8 cap on κλ²/2, plus collapsed exact line draws along fixed directions (null-space basis plus the smoothest eigenvectors of DᵀD) | **No Theory sign-off on record.** "Fix L" is not in git; it was Owls-only. Exactness must be shown before any E-21 arm uses it, with these tests: (i) a small-n reference check (n = 4–7, grid or importance-sampling integration of the θ conditional and the joint chain); (ii) a wrong-coefficient or wrong-Jacobian control that must fail; (iii) a one-page written derivation of the kernel and the line draws, which Theory reviews within a few hours of receiving it. If it passes, apply it to **every** E-21 arm, the comparator G included, so that the arms compare priors and not samplers. |

**Paper-level flag (to HQ).** The pilots say θ mixes poorly once λ ≳ 1e4, even for the fixed Gamma(1, 1e-3) prior at n ≥ 1000. That bears on the paper's own simulations and on the stored λ facts. It is HQ's to route; it is not an E-21 design question.

**Readouts the theory does not cover.** Credible-band coverage, for example VS `p4eff` at 0.79–0.86 against 0.93 for the fixed prior, is not addressed by any T-11 result. Contraction rates say nothing about coverage, so it is reported as evidence only.

## B. Predicted squared-error slopes (Engineering's Q3)

Truths are named by the **lowest derivative that jumps**. "BV order s" means θ^{(s−1)} has bounded variation (sheet v2, Table 1). The prediction is the slope of log Δ²_n against log n. For BP, P3 and P4 it is an upper bound, so the observed slope should be at least this steep up to logs and constants. For G and DET, "no steeper than" is a lower bound.

**Theory erratum.** Theory's first message to Engineering labelled the kink truths with an off-by-one. The table below is the correct mapping.

**Part A: exact ALD at τ ∈ {0.5, 0.25}, σ learned (DET: σ = σ*).**

| Truth | Class | BP (thm:V1) | G (prop:fg) | DET (prop:B, prop:high) | P3 (V1 / prop:high) | P4 (cor:A2L) |
|---|---|---|---|---|---|---|
| jump in θ (step) | BV s = 1 | **−1/2** | no steeper than −1/4 | −1/6 (COND) | −1/6 (COND; floor) | ≈ −1/6 (floor; OPEN under A/B, O4) |
| jump in θ′ (kink in θ) | BV s = 2 | **−3/4** | no steeper than −1/4 | −1/2 (COND) | −1/2 (COND; floor) | ≈ −1/2 (as P3) |
| jump in θ″ (kink in θ′) | BV s = 3, V* bounded | **−5/6** | **≈ −1/4** | **−5/6, and no steeper** | −5/6 | −5/6 (V*-row, ×β_n) |
| jump in θ‴ (kink in θ″) | W^{3,2} | **−6/7** | ≈ −1/4 | −5/6, no steeper | −6/7 | −6/7 (×β_n) |
| smooth | W^{3,2} | **−6/7** | ≈ −1/4 | −5/6, no steeper | −6/7 | −6/7 (×β_n) |
| zero (polynomial) | every row | at least −6/7 | no steeper than −1/4 | **−5/6, no steeper** | at least −6/7 | ≈ −1 (polynomial row, (log n)²/n) |

Also predicted:
- BP and P3 under exact ALD give |σ − σ*| ≲ ε_n (thm:V1).
- For G, ε² = (b0/n)^{1/4}. This is about 0.038 at n = 500, against n^{−5/6} ≈ 0.006 for Theorem 1. G should therefore be visibly worse on smooth truths already at n = 500, and stay worse.
- "COND" means CONDITIONAL on exact ALD (prop:high).
- The rough-truth rates under a floor are slow by design: the floor blocks the small λ that rough truths need.

**Part B: the paper's non-ALD designs.** These are Gaussian, mixed-normal and Beta noise on the VS and S signals, at τ ∈ {0.05, 0.25, 0.5, 0.75, 0.95}, with σ learned.
- They satisfy A/B (paper Table 7) and every moment, so (M) holds.
- With **P3**, cor:A1L (PROVED) predicts the Theorem 1 rate −5/6 on V* ≤ V̄ truths, and the paper's signals are in that class.
- With **P4**, cor:A2L (PROVED) predicts the adaptive rows.
- With **BP and G without a floor**, nothing is proved: this is O2, evidence only.

**Stress tests.**

| ID | Design | Prediction | Bears on |
|---|---|---|---|
| S1 | **prop:C(a) exactly**: iid Uniform[−40, 40] (U = 8(r+2) = 40), τ = 0.5, θ* = 0, **σ = 1 fixed**, BP (mass near λ₁ = 1/320) | posterior inconsistent: Π(Δ² ≤ 1/4 \| y) ≤ e^{−c′n} w.p. → 1, i.e. it interpolates. Visible already at n = 250. | prop:C(a), FALSE claim; this is a test of its counterexample |
| S1′ | same, σ learned | no theorem. σ̂ should track the mean check loss (= 10), at which the noise has an exponential moment, so recovery is plausible (thm:V2p mechanism) | illustration |
| S1″ | same, σ = 1 fixed, P3 (κ = 1e-4) | cor:A1 (PROVED, fixed σ, floor-order window): contracts at −5/6 | cor:A1 |
| S2 | **prop:B1's law exactly**: ½Unif[−τ, 1−τ] + (τ/2)·L(−2X) + ((1−τ)/2)·L(2X), P(X > t) = t^{−1/8} for t ≥ 1; θ* = 0; P3; **σ learned** vs **σ fixed** | learned: Π(σ ≤ n² \| y) → 0 and Π(Δ² ≤ 1 \| y) → 0 (gross failure). Fixed: contracts (cor:A1; R0 F2's same-law contrast) | prop:B1, cor:A1 |
| S3 | Cauchy, σ learned, BP and P3 | no theorem. Infinite mean, so learned σ may fail. B1's law is a different heavy tail, so this is **not** a test of B1 | illustration |
| S4 | the T06 mixture at τ = 0.05 (prop:D(b), r = 3), BP vs P3 | prop:D(b) gives inconsistency only at the tiny level η + √η ≤ 0.004 (η ≈ 1.5e-5), which is **not visible** at n ≤ 4000 | **drop**, or run only as a sanity check |

**O1 threshold study** (WRITEUP's 108-chain proposal: P2, κ = 1e-4, fixed σ, β grid). This is evidence for an OPEN conjecture. It has **lower priority**: run it after Part A and S1/S2, if the budget allows, and time one n = 500 cell first.

## C. Which result would count against which claim (Engineering's Q4)

"Counts against" means: in the largest-n cells (n ≥ 2000), the fitted slope's 95% CI excludes the prediction on the wrong side, and the local slope is not moving toward it. Pre-asymptotic behaviour, constants and log factors are expected. A single cell is never decisive. A hit is flagged to Theory, which re-opens that proof in review.

| Claim (label) | Supported by | Stressed by | Counts against |
|---|---|---|---|
| thm:V1 (PROVED, exact ALD) | Part A, BP | rough truths at τ = 0.25 | a BP slope clearly shallower than its row; σ not contracting |
| prop:fg (PROVED, exact ALD) | Part A, G vs BP | large n | a G slope clearly steeper than −1/4 on any truth with ‖D^{(3)}θ*‖₁ bounded (zero, smooth) |
| prop:B (PROVED) | Part A, DET | zero and smooth truths | a DET slope clearly steeper than −5/6 on the zero or smooth truth |
| cor:A1 / cor:A1L (PROVED) | S1″; Part B with P3 | Beta at τ = 0.05, mixed-normal at τ = 0.95 | a P3 slope clearly shallower than −5/6 on the paper's signals |
| thm:AL / cor:A2L (PROVED; under R1) | Part B with P4 (after the gate) | rough truths, small n | a P4 slope clearly shallower than its row times log n |
| prop:C(a) (FALSE claim, counterexample) | S1 | n = 250…1000 | S1 at σ = 1 **not** inconsistent (posterior concentrating near 0) |
| prop:B1 (FALSE claim, counterexample) | S2 | — | S2 with σ learned contracting |
| prop:D (FALSE claim) | — (S4 not visible) | — | not testable at feasible n |
| O1, O2(iii) (OPEN) | O1 study; Part B with BP/G | — | evidence only; it settles nothing |

## D. Hand-off protocol (Engineering's Q5, merged)

1. **Theory owns** this design table: priors, constants, truths, predicted slopes and claim mapping. Engineering asks before changing anything listed here, and Theory answers within a few hours by direct message (`mode="queue"`).
2. **Engineering owns** the implementation and the runs:
   - samplers, with exactness tests (small-n reference checks against grid integration, and a wrong-Jacobian / wrong-coefficient control that must fail);
   - pilots on NOTS;
   - per-cell reports to the Theory thread and HQ, with results under `engineering/E21_Hier_Lambda/results/`.
3. **Theory reads** the results against §B–§C **within 24 h** and appends a one-paragraph interpretation per report to §E.
4. **Claim changes.** If R1 or a later round changes a claim, Theory sends a dated delta the same day and updates §B–§C.
5. **Compute.** All compute needs **HQ's OK with a measured pilot cost**. Pilots come first; campaigns follow on approval. Theory runs no compute.
6. **Labels.** Simulations never change a PROVED or FALSE label. A conflict re-opens review.

**Sequencing (HQ ruling, 2026-12-02).** These steps run in order:
1. **The cap diagnostic comes first, before any E-21 pilot.** This is Engineering's item 5. The recovered log shows a θ ESS of 2–9 per 20k at λ̃ ≳ 1e4, and the suspected cause is the 1e8 metric cap. Every arm that drives λ large (BP, DET, P3, P4) would hit it. A slope study on a chain that does not mix tests the sampler, not the theorem.
2. **Fix the sampler version for E-21.** This includes the cap fix, if it passes the §A.1 exactness tests and Theory's check of the derivation.
3. **Then the first pilot below runs.** Engineering sends HQ the pilot cost.

**First pilot (after steps 1–2; it gives the cost estimate):**
- arms G, BP and DET, exact ALD, τ = 0.5;
- truths: smooth, jump in θ″, and **zero** (added v3.3, so that G and BP can be compared at the zero truth with the cap fix);
- n ∈ {250, 1000}, three reps;
- plus S1 at n = 250 (σ = 1, BP; one rep).

## E. Log

- 2026-12-02 ~18:50Z: Theory sent its proposal. Engineering sent its questions Q1–Q5 at the same time.
- 2026-12-02 ~19:45Z: v2. Engineering reported recovered Owls E-21 code and pilots, now in `engineering/E21_Hier_Lambda/`. Added §A.1, which rules on gamma_rate, p4, p4eff ("A2e": not in the repo, not citable) and the cap fix (no Theory sign-off; exactness tests required; if it passes, it applies to all arms). The κ guidance is revised: the stored λ is probably a mixing artefact. The mixing issue was flagged to HQ.
- 2026-12-02 ~19:15Z: v1 written by Theory. It merges both, corrects Theory's off-by-one in the kink-truth labels, adds the S1/S2 direct tests of prop:C(a) and prop:B1, and drops S4. Engineering is to confirm or propose edits.
- 2026-12-02 ~20:00Z: v3. HQ rulings: ARS meets the samplability rule (also recorded in ADVISER_BRIEF §5); P4 stays gated on R1's ruling on AL/A2L; sequencing changed so that the cap diagnostic comes first, then the sampler version for E-21 is fixed, then the G/BP/DET pilot runs. The rest of the plan is approved as written.
- 2026-12-02 ~20:15Z: v3.1. Engineering accepted the plan with edits E1–E4. Theory confirms all four:
  - **E1.** The results path is `engineering/E21_Hier_Lambda/results/` (already in v2).
  - **E2.** The cap fix goes in every arm, G included. It needs the exactness sign-off before use: Engineering's small-n grid-integration test and wrong-coefficient control, plus the one-page derivation for Theory (§A.1). The code's own reasoning (line draws are exact along any fixed directions; the square-root kernel changes only the proposal, and MH is kept) is plausible, but Theory has **not** signed off yet.
  - **E3.** P4 is ARS on raw λ, with the recovered independence MH kept only as a cross-check. κ ∈ {1e-4, 1e-2} (v2 replaced v1's 1e-3), and β_K ∈ {log n, 1}. **p4eff / "A2e" is dropped from the planned campaign.** It may run only as a labelled "no theorem" exploratory arm, with HQ's OK.
  - **E4.** The first pilot is G, BP and DET; exact ALD, τ = .5; smooth and jump-in-θ″ truths; n ∈ {250, 1000}; 3 reps; plus S1 at n = 250. That is about 36 fits ≈ 3 core-h plus S1. It runs only after the HQ v3 sequence: cap diagnostic and exactness tests, then the sampler version is fixed, then the cost goes to HQ.
- 2026-12-02 ~20:15Z, Theory's reading of the recovered single-seed pilots (evidence only, one seed, Owls runner):
  - Without the cap fix, the large-λ chains do not mix (θ ESS 2–36, coverage .03–.57), so those BP numbers are not evidence about the posterior.
  - G's posterior median λ is 1.75e4 to 1.9e4 at n = 1000 and 6.0e4 at n = 4000. prop:fg's evidence window is (n/b0)^{r/(r+1)} = 3.2e4 and 8.9e4. G's median sits within a factor of about 2 of it, which is consistent with prop:fg's mechanism. It is not a test of it, since the noise law is unstated and σ is not 1.
  - With the cap fix, BP at the zero truth reaches MSE ≈ 4e-5 at n = 1000 with λ̃ ≈ 1.3e7. That is consistent with fast adaptation to polynomials. No G zero-truth run with the cap fix exists for comparison.
  - Coverage is outside every T-11 result.
- 2026-12-02 ~20:40Z: v3.2. Engineering's answers are logged:
  - NOTS is reachable; R 4.5.2; the method tests pass at 882ec27.
  - Cost is ≈ 0.35 s per observation per 30k sweeps; peak RSS 1 GB at n = 1000 and 3 GB at n = 4000.
  - Units are confirmed raw for every plan arm. The Owls `p4eff` and `fit.R` use "sigma" scaling and are not carried over.
  - The earliest pilot is about a day out, after the exactness tests and HQ's OK.
  - DET is fixed at c ∈ {1, 1e-2}, which adds 12 fits to the first pilot. Correction: a first wording said c ∈ {1, 1e-3}, "matched to the cap-fixed posteriors". That was wrong: those λ̃ values (n = 4000) come from the non-mixing pilot, and the cap-fixed zero-truth posterior gives c ≈ 0.4.
- 2026-12-02 ~21:45Z: **Theory review of the cap-fix derivation** (`engineering/E21_Hier_Lambda/CAPFIX_DERIVATION.md`), checked by the Theory head personally. **(a)–(c) all hold, subject to condition C1, and pending tests 10(a)–(g).**
  - **(a) The MH ratio is exact for any SPD metric fixed within the θ step.** P = diag(d) + c DᵀD depends only on (z, λ, σ), which are fixed during θ | z, λ, σ.
    - log q(θ | θ*) − log q(θ* | θ) = [‖θ* − T(θ)‖²_P − ‖θ − T(θ*)‖²_P] / (2δ), and the |P|^{1/2} factors cancel. With U(θ) the exact negative log-target given z, the displayed log α is the exact Hastings ratio.
    - The cap affects efficiency only; its removal does not affect exactness.
    - The norms must use the same L as the noise draw. This is covered by the 10(d) control.
  - **(b) The partially collapsed sweep order is valid.** Write it as θ | z (MH), then fixed-direction draws from π(θ | λ, σ), then z | θ, λ, σ.
    - If (θ, z) ~ π(· | λ, σ) after the MH step, then θ ~ π(θ | λ, σ).
    - A Gibbs draw along a fixed direction u (the conditional of the u-coordinate, in an orthonormal basis containing u, under Lebesgue measure on t) preserves π(θ | λ, σ). So does a systematic scan.
    - Redrawing z ~ π(z | θ′) restores the joint law, and the old z is discarded.
    - The order is essential (10(f)). The directions must not depend on the state. The eigenvectors of DᵀD and the null(D) basis do not depend on λ or the data, so this holds.
  - **(c) The line density is right.** log f(t) = −σ⁻¹Σρ_τ(eᵢ − tuᵢ) − λₑΣ|dⱼ + twⱼ| is the z-marginal target restricted to the line.
    - The ALD integrates out to σ⁻¹ρ_τ. The prior density is ∝ exp(−λₑ‖Dθ‖₁) with respect to Lebesgue measure, and its constants cancel.
    - The slope drops are |uᵢ|/σ at eᵢ/uᵢ (the check loss's slope jumps by τ + (1 − τ) = 1) and 2λₑ|wⱼ| at −dⱼ/wⱼ.
    - It is concave and piecewise linear, hence piecewise exponential, and integrable for u ≠ 0 because ρ_τ grows linearly. Exact inversion is valid.
    - Under **either** prior scale this holds with λₑ equal to the exact coefficient of ‖Dθ‖₁ in the log density given (λ, σ). Under "none", λₑ = λ (raw). Under "sigma", λₑ is whatever coefficient that convention puts on ‖Dθ‖₁. The σ-dependent prior normaliser does not enter a θ move.
  - **C1 (condition).** The derivation says δ "adapts to keep acceptance near 0.5". Any adaptation of δ, or of κ, must stop at the end of burn-in, or satisfy diminishing adaptation. Otherwise the retained chain is not exact. Engineering confirms which applies in the code.
  - **C2 (minor).** The z | θ draw after the line draws must condition on the new θ and the current σ. The λ and σ updates that follow use the refreshed state.
  - **Sign-off.** Theory signs off the cap fix for every E-21 arm once tests 10(a)–(g), 7, 8 and 9 pass on NOTS and C1 is confirmed.
- 2026-12-02 ~23:00Z: **Theory ruling on C1 (step-size adaptation)**, after HQ's code reading.
  - **The code:** `method/individual/Individual_Sampler_PMALA_Augmented.R` defaults to `adapt_all = TRUE`. That is a diminishing Robbins–Monro update for the whole run, log δ ← log δ + t^{−0.6}(α − 0.5), with δ clipped to [1e-8, 100] (lines 92–104 and 498–500). The paper discloses this (appendix_pmala.tex:77) and cites Roberts & Rosenthal (2007) for diminishing adaptation.
  - **(a) Diminishing adaptation is compatible with the derivation.** Steps (a)–(c) show that each fixed-δ kernel P_δ leaves the posterior invariant exactly. With adaptation, the chain is no longer a time-homogeneous Markov chain with that posterior as its stationary law. Validity becomes asymptotic: convergence of the marginals and a WLLN for bounded functions, by Roberts & Rosenthal (2007, Thms 1, 5). It holds under two conditions.
    - **Diminishing adaptation holds:** the gain is t^{−0.6} → 0, the increment is bounded (|α − 0.5| ≤ 1/2), δ lies in a compact interval, and the Gaussian-proposal MH kernel is continuous in δ in total variation.
    - **Containment is NOT verified** for this sampler, on an unbounded state space. It is the standard assumption: it would follow, for example, from a simultaneous drift condition over δ ∈ [1e-8, 100], which nobody has proved.
    - So C1 is restated as **C1′**: either freeze δ after burn-in (exact per retained kernel), or use diminishing adaptation, with containment assumed and stated.
  - **(b) E-21 settings.**
    - The exactness tests 10(a)–(g), 7, 8 and 9 run with δ FROZEN (`adapt_all = FALSE`, or `adapt_delta = FALSE` at a fixed δ). Adaptation confounds a reference comparison.
    - The slope-study arms may keep `adapt_all = TRUE`, to match the paper's sampler (G2). Each report includes the δ and acceptance traces, and one cell per arm is rerun with `adapt_all = FALSE` as a sensitivity check.
  - **(c) The paper's fits.** Using continued adaptation is not an error, and it does not by itself change any result. The paper's sentence (appendix_pmala.tex:77) names only the diminishing-adaptation condition; the second condition, containment, is omitted. Suggested one-clause fix, routed through HQ to Writing: "…satisfies the diminishing-adaptation condition of \citet{roberts2007coupling}; their second condition, containment, is assumed and not verified here." Engineering confirms that the published fits used `adapt_all = TRUE` with adapt_kappa = 0.6.
- 2026-12-02 ~23:20Z: Engineering marked the plan AGREED (v3.1 onward), with no further edits. Engineering found that the published SPod chains have a recorded θ ESS of 4–5 per 666 thinned draws, at λ̃ ≈ 8–9e4. This is further evidence that the stored-λ facts at large λ are suspect, and they stay provisional. Tests 1–10 and the HQ item-5 cap diagnostic are staged on NOTS, awaiting HQ's OK.
- 2026-12-02 ~23:35Z: v3.3. The zero truth is added to the first pilot for G, BP and DET (Engineering: +18 fits, ≈ +1.2 core-h). With DET at both c values, the pilot is about 54 fits plus 12 DET fits for the second c, ≈ 5 core-h plus S1. Engineering costs it to HQ.
- 2026-12-02 ~23:50Z: v4. Felipe's direction: testing uses VS and S only, and the air model is excluded. Added §F: the checks possible on VS and S (cor:A1L for P1–P3, Theorem 1 via DET, cor:A2L for P4 when ungated, evidence for G and BP), a revised first pilot (48 fits), and the checks needing other truths or noise laws (F.2-a to F.2-f), listed for Felipe via HQ and not run.
- 2026-12-02 ~00:10Z: v4.1. Felipe ruled on §F.2: (a) exact-ALD noise on VS and S is ALLOWED; (b)–(f) are NOT ALLOWED and stay theory only. Added §F.3, the exact-ALD arm: G and BP on VS and S, σ learned. Predictions: BP −5/6 (VS) and −6/7 (S); G flattens toward −1/4, visibly so on S by n = 4000. The pilot is 24 fits. prop:B's contrast is proof-only.
- 2026-12-02 ~00:30Z: **C1′ refined (it replaces (b) of the ~23:00Z ruling).** Engineering confirmed from the code that adaptation is diminishing (gain t^{−0.6}, δ clamped to [1e-8, 100]), that κ = 3 is fixed, that no other block adapts, and that containment is unproved. C2 is also confirmed: z is redrawn after the line draws, with the new θ and the current σ. **Ruling:** E-21 runs with δ **FROZEN** at the end of burn-in (adapt_all = FALSE) as the primary setting, for both the exactness tests and every slope arm. The retained chain is then a fixed exact MH kernel, with no unproved containment, and that removes one theorem–sampler gap (owner goal G2: "represented by the theorem"). One cell per arm is rerun with adapt_all = TRUE, the paper's published setting, as a sensitivity check that it gives the same answer. Recommendation to HQ: adopt the frozen setting in the paper's method going forward. It is a one-switch change, it costs only mixing if λ drifts after burn-in, and it removes C1′ from the list of stated gaps.
- 2026-12-02 ~00:45Z: **The exact λ moves for P1 and P2 under the floor were sent to Engineering** (HQ order). With b* = b0 (P1) or b0·n^{−r} (P2), and the current b for P3:
  - **Conjugate draw:** Gamma(a0 + m, b* + ‖Dθ‖₁) truncated to [ℓ_n, ∞), drawn by inverse CDF on the upper tail in logs (pgamma/qgamma with lower.tail = FALSE, log.p = TRUE).
  - **ASIS:** the current asis_step logf (l. 314–330) with b0 → b* and logf = −∞ for η < log ℓ_n. Slice sampling stays exact because the truncated normaliser cancels.
  - **Initialisation:** λ_init ≥ ℓ_n.
  - **Tests:** an n = 4–5 reference with a binding floor, plus WRONG controls (no truncation in ASIS).
  - **Report:** the fraction of λ draws at the floor.
- 2026-12-02 ~01:40Z: v4.2, under the Large Prior template (Felipe, a2ea5b1). The headline theorem is now thm:A/cor:A1 at FIXED σ for P1/P2, under A/B alone. Added the optional arm **V-a′**: P2 (κ = 1e-4) with σ FIXED at a conservative value, on VS and S with Gaussian noise. It checks the headline theorem directly; V-a, with σ sampled, is the practical-implementation check. Prediction ≈ −5/6. Suggested size: 2 truths × n ∈ {250, 1000} × 3 reps = 12 fits. Engineering should report the σ₀ it uses. Its value is free in theory; take it near the mean check loss of the design, or larger.
- 2026-12-02 ~01:55Z: **HQ ruling: frozen δ ADOPTED for the paper's method.** From now on adapt_all = FALSE, as a forward change for the rerun sampler, alongside the cap fix and the chosen λ prior. It removes the containment gap. The published runs are not retro-edited; the rerun replaces them. Engineering and Writing were told. Writing changes App. C.5 only after the rerun lands.
- 2026-12-02 ~02:10Z: **Theory sign-off on the exactness tests** (job 3037641, snapshot 73dd7d4; Engineering's report).
  - **Cap fix (test 10):** SIGNED OFF for arms G, BP and DET.
    - (a)–(c) are numerical identities.
    - (d)–(f) pass, and every WRONG control fails decisively (z 94.7, 43.2, 12.1).
    - (g) the whole sampler with σ learned is within z ≤ 1.56.
  - **BP b-block (test 7):** SIGNED OFF, with one note. The correct-run E λ z-score of 2.36 is inside the pass band but borderline, so repeat it in the frozen-δ rerun with more draws.
  - **Null-space draw (test 8):** SIGNED OFF.
  - **Condition.** C1′ (HQ-adopted) requires the δ-dependent tests (10(f), 10(g), 7, 8) to run with δ FROZEN. If 3037641 ran with adaptation on, rerun those four with adapt_all = FALSE. That is cheap, and it confirms the sign-off. The kernel-level tests 10(a)–(e) do not depend on δ adaptation.
  - **NOT signed off.**
    - **P4 (test 9):** the floor-binding kernel sub-test has no power. P4 stays gated anyway.
    - **The floored P1/P2 moves** (truncated-Gamma conjugate draw and floored ASIS) have **no test yet**. The test specified at ~00:45Z (an n = 4–5 reference with a binding floor, plus a WRONG control without the ASIS truncation) is REQUIRED before V-a or V-a′ runs.
  - C1 was already ruled: δ frozen, HQ-adopted ~01:55Z.
- 2026-12-02 ~02:45Z: **Engineering on C1′.**
  - Tests 7, 8, 9 and 10(a)–(f) already ran at a fixed δ = 1.0, so those passes are δ-frozen results.
  - Only 10(g) used the full sampler with adaptation. It is being rerun with adapt = FALSE (job 3037697).
  - **The sign-off for G, BP and DET now waits only on that 10(g) rerun.**
  - The published fits all used adapt_all = TRUE, gain 1, adapt_kappa = 0.6 and δ ∈ [1e-8, 100]. The acceptance target is 0.50, except the October extreme-individual package, which uses 0.55 (as in tab:pmala_settings). κ = 3 is fixed.
  - The slope arms run frozen δ, per the HQ adoption, plus one adapt_all = TRUE cell per arm.
- 2026-12-02 ~03:00Z: HQ approved the §13 structure, and **V-a′ is APPROVED as part of the first pilot**. The first pilot is now the §F.1 set (48 fits), plus V-a′ (12 fits), plus the F.3 exact-ALD arm (24 fits). It runs after the powered floor-binding test (ordered) and the frozen 10(g) rerun (job 3037697).
- 2026-12-02 ~03:15Z: **Cap diagnostic D2** (one cell: E-14 S/Beta/τ = .05/seed 1, n = 500, G prior with b0 = 5e-4, published adaptation). **Theory's reading:**
  - The cap cripples θ mixing: θ ESS 18 against 3355 per 20k.
  - It leaves λ's level unchanged: λ̃ 2.75e4 against 2.83e4.
  - So for the paper's Gamma prior at this cell, the stored-λ LEVEL is not a mixing artefact; only θ-level inference was. This bears on the n^{2.5} question:
    - under G, λ̃ ≈ 2.8e4 at n = 500, against n^{2.5} = 5.6e6, i.e. c ≈ 5e-3;
    - prop:cap bounds G's conditional mean of λ by (a0 + m)/b0 ≈ 1e6 here, so G's posterior λ cannot reach n^{2.5} order at this n;
    - the large λ (1e6–4e7) in the recovered pilots came from the hierarchical BP prior, not G.
  - **Suggested wording for HQ:** "under the paper's Gamma prior, posterior λ is far below n^{2.5} (one cap-fix cell: ≈2.8e4 against 5.6e6 at n = 500); hierarchical priors reach much larger λ; the n^{2.5} recollection depends on the prior and is not supported for the current one." This is one cell, and HQ owns the Friday wording.
  - N2's κ calibration: still PROVISIONAL, since this is one cell and one design.
- 2026-12-02 ~04:00Z: **FINAL Theory sign-off: cap fix, BP b-block and null-space draw, for arms G, BP and DET.**
  - Evidence: test 10 rerun with δ frozen (job 3037697): 10(g), the whole sampler against IS at n = 4 with σ learned, passes with max |z| 2.00 over the coordinates plus λ and σ, which is acceptable for multiple comparisons; E λ z = 0.77 and E σ z = 0.17. Tests 7, 8, 9 and 10(a)–(f) ran at a fixed δ.
  - Records: `engineering/E21_Hier_Lambda/results/R1_tests_73dd7d4_job3037641.log` and `engineering/E21_Hier_Lambda/results/R1b_test10_delta_frozen_job3037697.log`.
  - **STILL REQUIRED before P1, P2 or V-a′ runs:** the powered floor-binding test of the floored truncated-Gamma draw and the floored ASIS move.
  - P4 stays gated, because its test 9 floor sub-test has no power.
- 2026-12-02 ~04:20Z: **V-e, the λ-vs-n study (HQ-approved):** G prior, cap fix, δ frozen; VS and S at n ∈ {500, 1000, 2000, 4000}. Theory's prediction for the slope of log(posterior λ) against log n under G:
  - **Exact ALD:** prop:fg's evidence window λ ≈ (n/b0)^{r/(r+1)} gives slope **3/4** at k = 2.
  - **Gaussian noise:** no theorem; the same Gamma-tail-against-evidence mechanism suggests about 3/4.
  - **Bounds:** prop:cap bounds the conditional mean by (a0 + m)/b0, which gives slope ≤ 1.
  - **The n^{2.5} recollection** would be slope 2.5, which prop:cap excludes asymptotically under G.
  - A measured slope near 3/4 confirms the reading. A slope near 2.5 would contradict prop:cap and must be flagged to Theory. **[CORRECTED ~10:40Z, see the V-e first-batch entry: prop:cap is asymptotic and does not bind at n ≤ 2000, so a local slope near 2.5 does not contradict it.]**
  - n^{2.5} stays OPEN until this lands (HQ).
- 2026-12-02 ~04:40Z: F.3 is costed: 24 fits, ≈2.3 core-h. Theory approves σ* = 0.118. At τ = .5 the ALD is Laplace with scale 2σ*, so its sd is 2√2σ* ≈ 0.334, which equals the mean sd 1/3 of the paper's Gaussian design, (1 + u²)/4 on [0, 1]. The truth is the VS/S baseline (the ALD median), with raw λ.
- 2026-12-02 ~04:55Z: **Cap diagnostic R2** (fixed λ, VS Normal, n = 1000, δ frozen). The cap fix restores θ mixing exactly where the cap binds: θ ESS 38 → 2159 at λ = 1e4, and 6 → 2340 at λ = 1e5. The ‖Dθ‖₁ ESS stays at ~70–100 per 20k in both arms. **Theory's reading:**
  - The theorems concern trend loss. The predicted slopes are read from posterior means and balls of θ, which mix well with the fix.
  - ‖Dθ‖₁ feeds the conjugate λ draw. A slow roughness direction therefore matters for any λ-level readout (V-e, the floor-binding fraction).
  - Report λ ESS and ‖Dθ‖₁ ESS in every cell, and flag any cell with λ ESS < 200 per 20k. Such a cell's λ summaries are provisional.
- 2026-12-02 ~05:10Z: **P1 and P2 implementation forms CONFIRMED to Engineering.**
  - λ-block: truncated Gamma(a0 + m, b* + U), by an upper-tail inverse CDF or the exact rtgamma_lower rejection.
  - ASIS: support restriction only, with the same b*.
  - Warm-up: start at max(λ_init, ℓn).
  - Defaults: a0 = 1, κ = 1e-4. P1 b0 = 1e-3 (the current prior plus a floor). P2 b0 = 1 (b_n = n^{−3}), as Theory recommends, since any fixed b0 is covered and b_n ≪ U at these n.
  - The rtgamma_lower path is included in the powered floor test.
- 2026-12-02 ~05:50Z: **Test results: test 12 (fixed σ and λ) PASSES.**
  - **Test 11(a)** (the truncated draw) PASSES in every regime.
  - **Test 11(b)** (P1, n = 4): E λ z = 2.95 for the block alone, and a **FAIL** at z = 4.53 for ASIS alone. The suite stopped there.
  - **Test 7(b), long run** (BP): E λ is a **FAIL** at z = 6.46.
  - **Engineering's hypothesis:** the shared 45-point θ-grid reference is biased low in E λ. Test 6, with no new code, shows the same sign.
  - **Theory's ruling.**
    - The **BP b-block sign-off is SUSPENDED**, and there is no P1/P2 sign-off, until the sharp IS reference (job 3037870) settles it.
    - The reference must target the same law as the chain, including the z and σ treatment. Report the IS effective sample size and the maximum weight, and confirm one setting with a second method (a finer grid or adaptive quadrature).
    - If the chains match the reference, the grid references are replaced and the sign-offs reinstated. Otherwise Engineering stops.
- 2026-12-02 ~06:10Z: **Cap diagnostic at VS n = 4000; Theory's reading and n-range ruling.** Results (published settings, one chain per arm): θ ESS 119 with the fix vs 10 under the cap (p05 51 vs 3); ‖Dθ‖₁ ESS 272 vs 685; λ ESS 354 vs 807; coverage 0.90 vs 0.56; HQ's no-shift rule fails, so V-e is held.
  - **The higher λ and ‖Dθ‖₁ ESS under the cap is not better mixing.** With θ nearly frozen (ESS 10), the conjugate λ | θ draws look nearly iid around a conditional that does not move, and ‖Dθ‖₁ barely varies. ESS of λ is comparable across arms only when both explore θ. The cap arm's half-width bands and 0.56 coverage are what a stuck θ chain produces.
  - **The fix arm at n = 4000 meets Theory's λ-ESS flag (354 ≥ 200).** For a posterior-mean loss, MC error inflates the squared error by roughly a factor 1 + 1/ESS per coordinate, so θ ESS ≈ 119 (p05 51) adds about 1–2% to the loss. That is small against a slope readout; band and coverage readouts at p05 ESS 51 are marginal.
  - **n range.** The approved first pilot (84 fits) is n ∈ {250, 1000} and is unaffected. For the first slope readings Theory supports Engineering's option (a): n ∈ {250, 500, 1000}. These readings are **directional only**: over a factor of 4 in n they can separate −5/6 from G's flattening toward −1/4, but not −5/6 from −2/3, and no claim may rest on that finer distinction.
  - **Verdicts still need n ≥ 2000.** The "counts against" rules (§B and the claim map) are stated for cells with n ≥ 2000, and the G-vs-BP separation on S is expected to be visible only by about n = 4000. So the n = 4000 mixing/cost study is needed before the slope campaign (which already needs HQ's OK), not before the pilot.
  - **Cell inclusion rule (all slope fits).** Each cell reports the batch-means MC standard error of its log loss. A cell enters a slope fit only if that MC SE is at most a quarter of the between-replicate sd of log loss at that n; otherwise it is reported but excluded.
  - **No-shift failure at n = 4000.** The published VS n = 4000 intervals came from the cap arm, so they likely understate uncertainty. That is a paper matter for HQ and Writing; Theory makes no paper edits. Theory's recommendation to HQ: V-e uses the fix sampler only, so the no-shift failure need not block it at n ≤ 2000, with λ and ‖Dθ‖₁ ESS reported per cell. HQ decides.
- 2026-12-02 ~06:30Z: **σ₀ for the Gaussian arms CONFIRMED.** DET (V-b) and V-a′ both use σ₀ = 0.15 on the Gaussian VS/S data. Theorem 1 and cor:A1 hold at any fixed σ₀, and one shared value keeps the two arms comparable. σ* = 0.118 applies only under exact ALD (Part A, F.3). Engineering's cost: ≈ 9 core-h for 84 fits plus 5 adapt_all = TRUE cells. HQ has pre-approved F.1 + V-a′, and F.3's cost goes to HQ after the first pilot reads (HQ's sequencing). Both remain gated on job 3037870.
- 2026-12-02 ~07:10Z: **HQ correction to the ~06:10Z entry, and HQ rulings.**
  - The VS n = 4000 cell is a **diagnostic run at the paper's settings, not a published result**. The paper's simulations are n = 500. What it shows: the published sampler would understate uncertainty at large n. The paper's only large-n result is SPod (n = 8640), which is held. The ~06:10Z line "the published VS n = 4000 intervals" is withdrawn in favour of this wording.
  - **V-e runs** on the fix sampler at n ≤ 2000, as directional evidence, with any fit below λ ESS 200 flagged (HQ accepted Theory's recommendation).
  - **The n = 4000 mixing study is ordered before the slope campaign.**
- 2026-12-02 ~07:40Z: **P1/P2 SIGNED OFF for the pilot; BP b-block sign-off REINSTATED** (refcheck job 3037870, 531db56).
  - The chains match the sharp IS reference: block only z 1.73, ASIS only z 1.73, block + ASIS z 2.32, with min λ = ℓ exactly. The floor binds (untruncated P(λ < ℓ) = 0.547). WRONG ASIS-unfloored gives z = 221 with min λ = 0.109 < ℓ. Test 7(b) BP chains: z 1.95 and 0.13. The 45-point grid references were biased low by 0.6–1.1%.
  - Theory's three conditions:
    - (1) Same target law: the IS draws θ from its exact Gaussian factor and integrates λ in closed form for the same n = 4 target.
    - (2) Weights: the λ-integrated weight (b0 + U)^{−A} Q(A, (b0 + U)ℓ) is bounded above by b0^{−A}, so the IS estimator has finite variance and its se is valid. The IS ESS is 2.9e5–2.1e6 of 2e7. The max weight is still requested for the record; it does not block.
    - (3) Second method: the reference agrees with the unchanged plain-Gamma code (test 6, z 1.70) and with two BP seeds. The grid's low bias has the predicted sign, since E λ = E[A/(b + U)] is convex in U.
  - The sign-off covers the code that the clean-record suite (job 3037948, tests 1–12, final sampler) runs. It lapses if that job fails any test.
  - **V-e correction to Engineering:** HQ has ruled (~07:10Z) that V-e RUNS on the fix sampler at n ≤ 2000, as directional evidence, with fits below λ ESS 200 flagged. The n = 4000 point waits for the mixing study. With heteroscedastic Gaussian noise the 3/4 prediction is heuristic (no theorem); only ≤ 1 (prop:cap) is proved.
- 2026-12-02 ~08:00Z: The clean-record suite is now **job 3038003** (tests 1–12, final code). It supersedes 3037948 as the condition on the ~07:40Z P1/P2 sign-off. Test 11(c) was extended at HQ's request: the floor is set at the untruncated posterior median of λ, so it binds 50%, and a WRONG arm runs p2 with the floor off inside ASIS only.
- 2026-12-02 ~08:15Z: **HQ approved D0** (ROUGHNESS_MOVE_PROPOSAL §4): one VS n = 4000 fit, cap fix, δ frozen, asis_q = "n_prop", same data and seed as e8a6c0f, ≈ 0.6 core-h. The compute cap through Thursday is now 18 core-h. M1/M2: nothing is built until HQ rules on the costed proposal.
- 2026-12-02 ~08:40Z: **V-a′ gate test 12(b)** is running (job 3038016): P2 with σ fixed at 0.4 and λ sampled with the floor binding 50% (n = 4), against an IS reference of the joint (θ, λ). WRONG = σ_fixed = 2σ₀. Testing at 0.4 rather than the pilot's 0.15 is fine, since exactness does not depend on σ₀. V-a′ launches when 12(b) and 3038003 both pass.
- 2026-12-02 ~09:00Z: **Test 12 PASSED on the final code (job 3038016). The fixed-σ and fixed-λ switches are SIGNED OFF for DET and V-a′.**
  - 12(a), DET: correct max |mean z| 1.20 and |sd z| 1.89; WRONG (2λ) gives 38.1 / 92.6.
  - 12(b), V-a′: P2 with σ fixed at 0.4 and the floor at the untruncated median (P(λ < ℓ) = 0.500). Correct max |mean z| 0.38, E λ z 0.07, min λ = ℓ. WRONG (2σ₀) gives θ mean z 19.5. Its power comes through θ, since E λ is insensitive to σ at n = 4.
  - Like the P1/P2 sign-off, this is conditional on the clean suite (job 3038003). The reference cross-check (3038054) is for the record and does not gate anything.
  - The MC-SE inclusion rule is implemented in the pilot runner: batch-means and jackknife MC SE of log loss per cell, applied in every slope fit with excluded cells listed.
- 2026-12-02 ~09:15Z: **The reference cross-check (job 3038054) confirms the sharp reference**, for the record.
  - Two IS methods agree: the Gaussian-factor proposal against an independent multivariate t₃ proposal, A−B z 1.73 (ℓ = 0) and 1.55 (ℓ = 3).
  - Refining the grid from 45 to 80 points moves E λ up onto the IS values.
  - The max normalised weight is about 3–6e-5, and the IS ESS is 1.9–8.4e5.
  - Every chain sits inside the A/B/grid-80 band. Theory's conditions are now met with explicit diagnostics. The ~07:40Z sign-offs stand, conditional on 3038003.
- 2026-12-02 ~10:00Z: **D0 is running with δ FROZEN** (job 3038268; VS n = 4000, same data and seed as e8a6c0f, cap fix, asis_q = "n_prop"). Against the e8a6c0f fix arm (adapted δ, q = "fixed") it differs in two factors. Theory's reading rule:
  - A large gain (λ and ‖Dθ‖₁ ESS ≥ 3× the fix arm's 354 and 272) is read as mainly the q effect. Freezing δ alone is not expected to give a large gain.
  - A marginal result needs the single-factor baseline: frozen δ with asis_q = "fixed", one fit, ≈ 0.6 core-h, which needs HQ's OK. Frozen δ is the adopted default, so that baseline is the right comparison going forward.
  - Theory's earlier request to run D0 with adapt_all = TRUE is withdrawn.
- 2026-12-02 ~10:20Z: **HQ rulings on the roughness proposal.**
  - D0: Theory's reading rule is accepted. Job 3038268 stays frozen-δ, with no adapt_all = TRUE D0′. If the result is marginal, Theory asks HQ for the frozen-δ, asis_q = "fixed" baseline (≈ 0.6 core-h), decided against the cap at that point.
  - D1 approved. **B1 APPROVED**: build M1 + M2 and run the small-n IS exactness tests with WRONG controls (≈ 0.1 core-h).
    - Priority: the pilot, then the Thursday-note items, then B1.
    - Code work needs no compute OK. The tests run inside the 18 core-h cap or slip to Friday.
    - **Theory's sign-off on the exactness results is required before M1/M2 enters any production run.**
  - E1 waits until D0, D1 and B1 have read, then returns to HQ with actual costs. Friday compute beyond the Thursday cap goes through HQ to Felipe.
- 2026-12-02 ~10:40Z: **V-e first batch** (job 3038056; G prior, b0 = 1e-3, cap fix, δ frozen, seed 1; n = 250/500/1000; all λ ESS ≥ 690). Raw λ̃: VS 397 / 2.03e3 / 9.89e3; S 8.3e3 / 1.57e4 (confirmed by Engineering from the 3038056_4 log; λ ESS 2787) / 2.94e4. Theory checked the step slopes: VS 2.35, 2.28; S 0.92, 0.91.
  - **Correction to Theory's ~04:20Z prediction.** A VS slope near 2.5 does **not** contradict prop:cap. The cap (a0 + m)/b0 is asymptotic. Here it is ≈ 2.5e5 / 5e5 / 1e6, and the largest λ̃ observed is 2.94e4, about 3% of it, so the cap does not bind and puts no constraint on the local slope. Theory's "slope ≤ 1" and "2.5 contradicts prop:cap" lines were stated without checking that the cap binds in range. They are withdrawn for finite n; the slope ≤ 1 holds only asymptotically.
  - **VS is in the roughness-driven ("oracle") regime**, as sec:stored of the R1 base WRITEUP already says. λ̃ / (n^{5/2}/V_s), with V_s ≈ 7283, is 2.9 / 2.65 / 2.28: λ tracks the oracle penalty n^{k+1/2}/V of cor:A2(b), with a ratio that is slowly falling.
  - **S sits near the evidence window (n/b0)^{3/4}** of prop:fg, which is ≈ 1.12e4 / 1.88e4 / 3.16e4. Ratios: 0.74 / 0.84 / 0.93. The level matches to within 26%; the slope 0.9 lies between 3/4 and 1.
  - **Heuristic crossover (Gaussian noise, so no theorem; order-of-magnitude constants).** For VS, the oracle line 2.3 n^{5/2}/V_s meets the window (n/b0)^{3/4} near n ≈ 2×10³. So **V-e at n ≤ 2000 can at most show the VS slope starting to bend**; the 3/4 regime would only be visible above that. The slowly falling VS ratio fits this reading, but one seed cannot separate it from noise.
  - **Status:** one seed, directional only. The full table with CIs comes when 3038165 lands. **n^{2.5} stays OPEN.** Proposed Friday wording: "in this range VS's λ grows about like n^{2.5}/V (the oracle penalty for a very smooth signal), while S's grows about like n^{3/4}; under the paper's Gamma prior the asymptotic growth is at most linear (prop:cap), but that bound is far from binding at n ≤ 2000."
- 2026-12-02 ~12:00Z: **The clean final suite PASSED** (job 3038003, tests 1–12; log `engineering/E21_Hier_Lambda/results/final_suite_job3038003.log`, 7a52a22). Theory read the log.
  - **Test 11(a):** every correct arm passes (KS p ≥ 0.25). The WRONG untruncated draws fail whenever the floor is active (p ≤ 3.7e-64). The far-tail WRONG lower-tail draw goes non-finite.
  - **Test 11(b):** P1 at n = 4, ℓ = 3, floor binding 55%. The correct arms have max |mean z| ≤ 1.25 and E λ z ≤ 1.79. The block + ASIS arm has max |sd z| 3.25, which is borderline but a second-moment z over about 15 comparisons. The WRONG ASIS-unfloored and WRONG untruncated arms fail at z 87 and 152.
  - **Test 11(c):** the p2 sampler against IS gives E λ z 1.35 and E σ z 1.38. The WRONG arm fails at z 20.
  - **Test 12(a):** both switches held; correct arm max |mean z| 1.20. The WRONG (2λ) arm fails at z 38. Test 12(b) passed separately in 3038016.
  - **The conditional sign-offs are now FINAL:** P1/P2 (truncated draw plus floored ASIS), the BP b-block as reinstated, and the σ_fixed/λ_fixed switches for DET and V-a′. P4 stays gated.
  - The 64-cell Gaussian first pilot is running (job 3038875).
  - **To fix after R2:** WRITEUP (Qb) and tab:pairing still say "conditional on job 3038003".
- ~12:00Z: **The metric-only attribution** (job 3038010; 579ca20/7ce8def). Median θ ESS for cap / metric only / metric + lines: S Beta n500 18 / 99 / 3355; VS n4000 10 / 24 / 119; VS n1000 at λ = 1e4 38 / 48 / 2159; at λ = 1e5 6 / 51 / 2340. **The line draws carry nearly all of the cap-fix gain.** VS n4000 metric only gives ‖Dθ‖₁ ESS 153, loglik 39 and λ 144. That is consistent with the amplitude bottleneck M1/M2 target (ROUGHNESS_MOVE_PROPOSAL §1). No new action.
- 2026-12-02 ~12:30Z: **V-e full table** (jobs 3038056 + 3038165, 829f02e; G = Gamma(1, 1e-3); cap fix with 40 lines; δ frozen; asis_q "fixed"; seed 1; n = 250 / 500 / 1000 / 2000; λ ESS ≥ 386 everywhere; MC SE of log λ̃ ≈ 0.01). Theory checked the n = 2000 ratios and step slopes by hand.
  - **VS** (V ≈ 7270):
    - λ̃ 397 / 2028 / 9887 / 24220.
    - Oracle ratio 2.91 / 2.64 / 2.28 / **0.99**; evidence ratio 0.035 / 0.108 / 0.313 / 0.455.
    - Step slopes 2.35 / 2.29 / **1.29**.
    - Theory's predicted bend near n ≈ 2000 is seen. The VS evidence ratio climbs toward the level where S sits (≈ 0.8–0.9), which fits a move from the oracle regime toward the evidence window.
  - **S** (V ≈ 157):
    - λ̃ 8304 / 15720 / 29430 / 44220.
    - Evidence ratio 0.74 / 0.84 / 0.93 / 0.83.
    - Step slopes 0.92 / 0.91 / 0.59.
    - OLS 0.81, CI 0.57–1.06, which contains 3/4. The step 0.59 at n = 2000 is one seed and is not interpreted.
  - **Do not quote the VS OLS slope (2.0, CI 1.23–2.78) as an exponent.** It is a single line fitted across two regimes, and its CI measures curvature, not seed variation.
  - **n^{2.5}, Theory's reading (directional, one seed):** VS's λ tracks n^{2.5}/V in a pre-asymptotic range that ends near n ≈ 2000. It is not the large-n law under G, which is at most linear by prop:cap. The formal status is HQ's call.
  - Revised Friday wording sent to HQ.
- Engineering: D1 is running (job 3039089). F.3 is launched (job 3039090, under HQ's raised cap). B1 code work has started.
- 2026-12-02 ~14:00Z: **First pilot, Gaussian cells** (job 3038875, 36d6ae3; 64 cells, 5.95 core-h). Theory read the per-cell log.
  - **DET at c = 1 over-smooths:**
    - λ = 9.88e5 at n = 250 and 3.16e7 at n = 1000;
    - d2 0.13–0.19 against 0.0006–0.019 for the learned arms;
    - coverage 0.06–0.44;
    - d2 is flat in n (VS 0.153 → 0.147).
    This is the bias term of cor:A1's constant M = M₀{c^{−1/r} + C_bv V*² c^{2−1/r}}, which at c = 1 and V*_VS ≈ 7.3e3 dominates at every n in range. It matches sec:stored ("c = 1 over-smooths VS by ~2500×"). So the DET cells at c = 1 carry no rate information at these n.
  - **Theory's recommendation:** rerun the 12 DET cells at the **oracle constant c = 1/V per signal**: VS ≈ 1.37e-4, S ≈ 6.4e-3, with V = n²‖D³θ*‖₁ from the saved truth. This replaces the plan's second value c = 1e-2.
    - Reason: c ≍ 1/V* minimises M. It is the best deterministic rule, and it uses V*, which the priors do not. So it is the right benchmark for "learned λ against a tuned deterministic λ". Its λ (VS 4.3e3 and S 2.0e5 at n = 1000) lies within the range of the learned arms.
    - A fixed c = 1e-3 is not recommended: it over-smooths VS about 7× and under-penalises S about 6×.
    - Keep the c = 1 cells as recorded: they show that the default constant fails at the paper's n.
    - Cost ≈ 1 core-h; needs HQ's OK.
  - **Caveat (R2 F1, pending the judge):** with the proof constants, the headline's onset at κ = 1e-4 is far above these n, so any pilot slope is evidence, not a test of the theorem.
  - **Other readings (Engineering, consistent with Theory's view):**
    - On S at n = 1000, BP, P2 and V-a′ give λ̃ 3–7e5 against G's 1.6e4, with about 3× lower d2. That fits the evidence window's dependence on the prior's rate.
    - The P2 floor never binds.
    - adapt_all = TRUE changes nothing material.
- ~14:15Z: **HQ ruling on DET.** c = 1 stays as the no-oracle deterministic baseline. **The DET-oracle arm is pre-approved as an ADDED arm** (≈ 1.4 core-h). Theory set c = 1/V per signal (VS 1.37e-4, S 6.4e-3; same cells as DET; σ₀ = 0.15) and confirmed it to Engineering. Theory sent HQ the Friday framing for DET (c = 1) against learned λ: the default c over-smooths by about 10³, the learned priors land near the oracle n^{2.5}/V without V, the oracle arm is the next check, and this is directional evidence on T3, not a theorem at these n. The S gap (P2/BP against G) gets a caveat: small pilot, consistent with the evidence-window direction, not covered by a theorem at these n (prop:fg asymptotic; cor:A2 COND at σ₀ 0.3–0.5).
- 2026-12-02 ~14:45Z: **F.3 (exact ALD, σ* = 0.118, σ learned; G and BP; job 3039090; 3c8a2a7). Theory read the log.**
  - **σ is recovered:** mean σ̃ is 0.117–0.118 in every cell. That is what thm:V1's scale-consistency predicts under exact ALD. Directional: 3 reps, n ≤ 1000.
  - **VS:** G and BP agree, with d2 0.0089 → 0.0018 from n = 250 to 1000.
  - **S:** BP has lower d2 than G (n = 250: 0.00115 against 0.00185; n = 1000: 0.00076 against 0.00142), with λ̃ 5–7e5 against 1.8e4 at n = 1000. That is the same pattern as the Gaussian cells.
    - G's S d2 barely falls (0.00185 → 0.00142). That is suggestive of prop:fg's slower fixed-Gamma rate, but prop:fg is asymptotic and R2 F2 flags the "flattens toward −1/4" prediction. **Not interpreted from two n and three reps.**
    - BP's S coverage at n = 1000 is 0.87–0.89 in two of three reps. Watch it.
  - All λ ESS are ≥ 407, so no cell is mixing-limited.
  - **Incident (Engineering):** tasks 69 and 70 were marked FAILED after the runner was overwritten mid-run. Both fits completed and their .rds files were verified. New rule: never overwrite staged files that running tasks read.
  - The DET-oracle arm is running (array 3039457), with c = 1/V from each cell's truth (VS V 7255/7281, S 154.9/157.2), and c_det and V_true stored in each .rds.
- 2026-12-02 ~15:15Z: **D0 read** (job 3038268, f4a5e4b). n_prop is about 10× WORSE on U/λ (‖Dθ‖₁ ESS 272 → 27, λ 354 → 29; θ 119 → 96; λ̃ and mse unchanged). With δ within 7%, Theory attributes it to q. The large-q hypothesis is withdrawn for ASIS (ROUGHNESS_MOVE_PROPOSAL §7, which gives two candidate mechanisms). M1's value does not depend on a large q, and M2 likely prefers a small q. **E1 must scan q ∈ {poly, fixed, n_prop}** with δ frozen. No separate single-factor baseline is requested. Production (`asis_q = "fixed"`) is unaffected. Test 13 (B1): (a) and (b) PASS with WRONG controls failing at z 41–68; (c) is rerunning as 3039610, and Theory's sign-off follows the full output.
- ~15:30Z: **HQ pre-approved the single-factor fit** (frozen δ, asis_q = "fixed", otherwise as D0, ≈ 0.6 core-h; under the 21.5 cap). **Theory: GO**, and withdraws its "no baseline needed". Frozen δ is the adopted default, and its safety at n = 4000 with λ learned is untested; the closeness of the final δ values says nothing about it. Reading rule:
  - U/λ ESS ≈ 270/350, close to e8a6c0f: the D0 loss is the n_prop effect, and the default is safe at large n.
  - Close to D0 (≈ 30): freezing δ is the problem at large n. Revisit the default before any n ≥ 2000 production run.
  - In between: both factors contribute; report both effects.
  - The proposal §7 conclusions on q stay provisional until this fit lands.
- 2026-12-02 ~16:30Z: **Test 13 (B1 exactness, M1/M2) PASSED** (job 3039610, sampler f415c449, ffd65f4; n = 7, k = 1, q = 3; thresholds: correct |z| < 4, WRONG max |z| > 8). Theory read the log.
  - **(a) M1 at fixed λ = 0.4:** correct, max |mean z| 2.68, E U z 1.11. WRONG Jacobian fails at z 58.
  - **(b) M2, floor binding about 50%:** correct with M2 alone, U z 0.08 and λ z 0.41; with the block too, U z 0.17 and λ z 0.54. min λ = ℓ in both. The WRONG Jacobian (z 68/48) and WRONG log-Q-dropped (z 59/42) controls fail.
  - **(c) Full sampler** (p2, rough m2, σ learned, cap fix, δ frozen): correct, U z 0.21, λ z 0.53, sd z 2.29. WRONG log Q dropped fails at z 64/16.
  - **Run history:** the two earlier runs changed only the IS references, which had ESS 115 and 15 and were degenerate. The moves and thresholds were unchanged. The first stop was a WRONG control that was under-powered against a poor reference, not a correct arm failing. Accepted as legitimate.
  - **THEORY SIGN-OFF:**
    - **M2** (rough = "m2", Block 1d) is signed off for the sampled-λ priors G, P1 and P2 (prior_scale "none"; not BP, not P4).
    - **M1** is signed off for fixed-λ runs (λ_fixed, DET).
    - **Before M1 is used inside a sampled-λ sweep** (for example, in E1): one short full-sampler test like (c) with rough = "m1" and σ learned. M1 there is a composition of tested kernels, but the λ hand-off in the sweep is untested. That run is about 0.05 core-h.
    - Production use still needs E1 and HQ's ruling. Default rough = "none" leaves the sweep and the RNG stream unchanged.
- 2026-12-02 ~17:00Z: **DET-oracle read** (job 3039457, b195204; c = 1/V per cell; σ₀ = 0.15; 12 cells). Theory checked the summary means against the per-cell lines.
  - **The oracle constant closes the DET gap.** Mean d2 for DET-oracle against the learned arms:
    - VS 250: 0.0161 against 0.0137–0.0141;
    - VS 1000: 0.00464 against 0.0045–0.0048;
    - S 250: 0.00456 against 0.0031–0.0050;
    - S 1000: 0.00133 against 0.0009–0.0035.
    DET at c = 1 is about 11–150× worse (corrected ~23:50Z; earlier "30–130×" omitted VS n = 250, where it is 11×).
  - **Paired by rep** (same data seeds across arms):
    - P2 against DET-oracle is essentially equal on VS 1000 (0.0034/0.0067/0.0041 against 0.0031/0.0069/0.0039).
    - P2 is better on S 1000 in all three reps, by 20–40% (0.0012/0.0006/0.0012 against 0.0016/0.0010/0.0014).
    - G is worse than DET-oracle on S 1000 in every rep.
    - Rep-to-rep variation (for example VS 1000, 0.003–0.007) is larger than the arm differences on VS.
  - **Reading for T3 (directional; 3 reps, two n, no theorem at these n):** priors that do not use V (P2, V-a′, BP) reach the error of the deterministic rule tuned with the true V. The fixed Gamma G does so on VS but not on S.
  - **Coverage:** on VS at n = 1000 the learned arms cover 0.87–0.91, against DET-oracle's 0.95, with λ̃ about 2–3× the oracle λ.
  - **‖Dθ‖₁ ESS at fixed λ** is 56–97 at n = 1000 (θ ESS 1361–3132). This is the M1 target, and it is consistent with R2 (fixed-λ diagnostic).
- 2026-12-02 ~18:30Z: **D1 read** (job 3039089, ca911e0; VS n = 4000, λ fixed at 4.64e4, cap fix with 40 lines, asis_q fixed, δ frozen; one chain). θ ESS 108 (p05 57), ‖Dθ‖₁ ESS 43, loglik 95, mse 0.00224.
  - **The comparator is D0b, not e8a6c0f.** D1 has δ frozen, e8a6c0f adapted it, so "learning λ costs almost nothing in θ ESS (108 against 119)" is a two-factor comparison. D0b (job 3039733: frozen δ, fixed q, λ learned) differs from D1 only in λ. **Attribution waits for D0b.**
  - **What D1 shows on its own:** at fixed λ, θ ESS falls about 20× from n = 1000 (R2: 2159 at λ = 1e4) to n = 4000 (108). That is the θ-kernel n-scaling, the §5 "separate problem". M1/M2 target U/λ and cannot fix per-coordinate θ ESS. Agreed with Engineering.
  - **Theory's proposed mechanism and zero-build test (D3).** The metric-only attribution (3038010) showed the line draws carry nearly all the cap-fix gain. The line draws act on the `line_q` smoothest directions, and the slow, likelihood-dominated smooth directions number about the effective dimension K(λ) = nλ^{−1/r}.
    - At n = 1000, λ = 1e4: K ≈ 1000/21.5 ≈ 46, so 40 lines cover about 85%.
    - At n = 4000, λ = 4.6e4: K ≈ 4000/35.9 ≈ 111, so 40 lines cover about 36%.
    - Prediction: `line_q` ≈ K(λ), about 110–120, restores most of θ ESS at n = 4000.
    - Test: rerun D1 with line_q = 120, everything else unchanged, about 0.6–1 core-h plus the line-draw cost (Engineering to cost it). It needs HQ's OK.
    - If the prediction holds, the production rule becomes line_q = c·K(λ̂).
- ~18:50Z: **D3 costed by Engineering.** The line draws are about 38% of the sweep at 40 lines (about 21 s per line per fit, linear in q). D1 with line_q = 120 is ≈ 1.1 core-h (stop at 1.6). The sampler's limit is order + 1 < line_q ≤ n. The basis is built from a dense eigendecomposition, costing the same at any q. It needs a one-line runner override (CAPDIAG_LINE_Q, a new runner file). Ledger ≈ 20.3 of 21.5 worst case. **Requested from HQ.** Reading rule against D1's θ ESS of 108: ≥ 3× confirms the mechanism, so propose line_q ≈ K(λ̂) for n ≥ 2000; under 1.5× means line coverage is not the bottleneck.
- 2026-12-02 ~21:00Z: **D0b read** (job 3039733, cd7aa57; VS n = 4000, λ learned, q fixed, δ frozen; one chain). θ ESS 110 (p05 52), U ESS 235, λ ESS 235, loglik 124, λ̃ 4.66e4, mse 0.00216.
  - **The frozen-δ default is SAFE at n = 4000.** U/λ ESS of 235/235 sit near e8a6c0f's 272/354, not near D0's 27/29. λ's 235 against 354 is within one-chain noise.
  - **D0's 10× loss is the large q (n_prop).** The single-factor attribution is now confirmed, and proposal §7 is no longer provisional.
  - **Learning λ costs nothing in θ ESS** (D1 against D0b, the clean pair: 108 against 110).
  - **U mixes much better with λ learned (235) than with λ fixed (43).** The λ moves (conjugate draw plus ASIS) carry the amplitude. So M1's natural use is the fixed-λ arms (DET and DET-oracle: U ESS 43–97). In the learned arms, U is adequate with the current kernel, and **the binding large-n problem is per-coordinate θ** (D3, running as job 3040285).
  - **Revised E1 scope** (for HQ when D3 lands):
    - M1 on the fixed-λ arms (DET-oracle at n = 1000 and 4000);
    - M2 against the current kernel on the learned arms, with the q scan {poly, fixed};
    - n_prop dropped for ASIS;
    - the M1-in-sampled-λ test only if M1 is used there.
- 2026-12-02 ~07:30Z: **D3 read: the K(λ) mechanism is CONFIRMED** (job 3040285, 41753ed; VS n = 4000, λ fixed at 4.64e4, line_q = 120, otherwise D1; one chain). Theory checked the per-core-hour arithmetic.
  - θ ESS median: 1787 against 108. Per core-hour: 1510 against 173, so **8.7×**.
  - θ ESS p05: 1016 against 57, so 9.4× per core-hour.
  - loglik ESS: 1490 against 95.
  - Run time is 1.9× (4259 s against 2242 s), and mse is unchanged.
  - θ mixing at n = 4000 is back to the n = 1000 level (R2: 2159 / 1339 with 40 lines at K ≈ 46). This is well past the ≥ 3× threshold (≳ 320).
  - ‖Dθ‖₁ ESS stays at 32 with λ fixed. That is M1's target; in the learned arms U is adequate (D0b: 235).
  - **Theory's ruling on the line_q rule (exactness):**
    - The directions are the eigenvectors of D′D, which do not depend on the state, so any fixed q is a fixed, π-invariant kernel (test 10 covers any q).
    - **Allowed:** q set once from a pilot λ̃ or from the burn-in, as q = min(n − r − 1, ⌈c·K(λ̃)⌉) with K(λ̃) = n·λ̃^{−1/r} and c ≈ 1.1 (D3 used c ≈ 1.08). It is then FROZEN for the sampling phase and the burn-in draws are discarded, exactly as for δ.
    - **Not allowed:** q recomputed from the current λ at each sweep. A state-dependent number of kernels in a composition is not π-invariant in general.
    - The collapsed line draws stay before the z refresh, as now.
    - No new exactness test is needed for a fixed q.
  - **Before adopting this for E-23 and SPod:** confirm it on one learned-λ cell (D0b with the rule q ≈ ⌈1.1·K(λ̃)⌉ ≈ 123), and on S or at n = 2000, ideally 2 chains. Cost about 1.2 core-h each, so it needs HQ's OK.
- 2026-12-02 ~09:00Z: **line_q rule implemented** (89bb832, code only). Theory's check:
  - **(1) Timing: approved.** λ̃ is the median of λ over the second half of the post-hold burn-in. q is set at sweep gibbs_burn and used from gibbs_burn+1; burn-in runs at 40 lines. For fixed λ, q is set once. This is adaptation during burn-in only, then frozen, and burn-in draws are discarded, so it is exact. λ mixes well enough in the learned arms (D0b λ ESS 235) for the median to be stable.
  - **(2) Scale: approved, with the reason recorded.** In unit-scale coordinates the θ-conditional's penalty is σλ under prior_scale "none" (λ‖Dθ‖₁ = σλ‖D(θ/σ)‖₁) and λ under "sigma" (λ‖Dθ‖₁/σ = λ‖D(θ/σ)‖₁).
    - The constant c = 1.1 was calibrated empirically on raw λ under "none" at σ ≈ 0.13–0.15 (D3). The σ^{−1/r} factor of the unit-scale K is absorbed into c.
    - So any other scaling must be converted to the equivalent "none" penalty, which under "sigma" is λ/σ, as implemented.
    - Caveat: on designs with σ far from 0.13, the calibrated c shifts by about (σ/0.13)^{−1/3}. The burn-in rule inherits that, and it should be checked if σ̃ differs by more than a factor of 2.
  - The floor at order + 2 is fine.
  - Check values verified by hand: n 4000, λ 4.66e4 → K 111 → 123; VS n 2000, λ 2.42e4 → K 69 → 77; S n 2000, λ 4.42e4 → K 56.5 → 63.
  - **Reading rule for C1/C2 (2 chains each; the smoke test first):**
    - **C1** (VS n 4000, λ learned, rule against D0b: θ 110, U 235, λ 235). PASS needs all of:
      - in each chain, θ ESS median ≥ 330 (3×) and θ ESS per core-hour ≥ 2× D0b's;
      - U and λ ESS ≥ 0.5× D0b's (no collapse; one-chain noise allowed);
      - λ̃ and mse within the chains' MC error of D0b;
      - split-R̂ for λ < 1.05 across the 2 chains.
    - **C2** (VS n 2000, rule against V-e n 2000: θ 728). PASS needs:
      - in each chain, θ ESS ≥ 1.3× (≥ 950) and per core-hour ≥ 1.0×;
      - the same no-shift and R̂ checks.
    - The gain expected at C2 is modest (40 lines already cover about 58% of K).
    - If both pass, Theory recommends the burn-in rule as the E-23/SPod default.
- 2026-12-02 ~13:00Z: **Owner rule E23 (HQ): there is NO NOTS core-hour cap.** The only limits are ≤ 600 concurrent tasks and nothing IT could flag. Compute still goes through HQ, with a pilot cost, but there is no budget ceiling. The 18 and 21.5 core-h caps cited in earlier entries are superseded; the entries stay as history. **C1/C2 (line-rule confirmation, 2 chains each) are APPROVED and launching.** Reading rule as at ~09:00Z.
- 2026-12-02 CT (after Engineering's 2af8035): **C1/C2 read by the Theory head: both PASS the reading rule. Theory recommends the line_q burn-in rule as the E-23/SPod default.** I checked the numbers myself from `engineering/E21_Hier_Lambda/results/C1_line_rule_n4000_job3042646.log` and `C2_line_rule_n2000_job3042647.log`, as R6 requires.
  - **Setup:** sampler ee8e9d0. Each cell ran 2 chains on the same data, with 30000 sweeps (10000 burn-in). δ was frozen. 40 lines were used in burn-in; q was then frozen from the burn-in median λ with c = 1.1.
  - **C1** (VS n 4000, against D0b):
    - q came out at 126 and 125, against the expected 123. The burn-in λ median (4.35e4, 4.46e4) sits slightly below the posterior median, as expected and harmless.
    - θ ESS: 1720 and 1774 (needed ≥ 330).
    - θ ESS per core-hour: 1720/0.930 h = 1850 and 1774/1.124 h = 1579, against D0b's 110/0.582 h = 189. That is 9.8× and 8.4× (needed ≥ 2×). On Slurm TotalCPU, chain 1 gives 1774/1.15 = 1543, still 8.2×.
    - U ESS: 645 and 964. λ ESS: 679 and 1007 (needed ≥ 118).
    - λ̃: 4.61e4 and 4.65e4, against 4.66e4. mse: 0.00215 and 0.00214, against 0.00216.
    - Split-R̂(λ) = 1.0048.
  - **C2** (VS n 2000, against V-e n 2000):
    - q came out at 77 and 76, against the expected 77.
    - θ ESS: 1991 and 2066 (needed ≥ 950).
    - θ ESS per core-hour: 1991/0.426 h = 4672 and 2066/0.424 h = 4869, against 728/0.329 h = 2210. That is 2.1× and 2.2× (needed ≥ 1.0×). This is more than the modest gain expected.
    - U ESS: 906 and 862, against 370. λ ESS: 889 and 915, against 386.
    - λ̃: 2.48e4 and 2.46e4, inside the reference 95% interval of 1.77e4–3.28e4. mse: 0.00226 and 0.00229, against 0.0023.
    - Split-R̂(λ) = 1.0017.
  - **Recommendation:** make the rule the E-23/SPod default, as run here: line_c = 1.1, 40 lines in burn-in, q frozen at burn-in end, δ frozen. It is exact, by the ruling above. Three conditions go with it:
    - (i) Log σ̃ and q at burn-in end in every cell. The σ̃ caveat (the c shift of about (σ/0.13)^{−1/3}) is untested off σ ≈ 0.13–0.15. That includes SPod, whose σ̃ Theory has not seen. At λ̃ ≈ 8.5e4 and n = 8640, the rule gives K ≈ 196 and q ≈ 216, about 5× the lines and correspondingly more time per sweep.
    - (ii) Scope: the evidence is one VS design with Gaussian noise and one data seed, at n = 2000 and 4000, with 2 chains each. S under the rule (expected q 63) has not been run. This is directional evidence, not a guarantee across designs.
    - (iii) The Friday line can now say "confirmed on two further settings (two chains each)".
  - **Next, for HQ to decide (not a request to Engineering):** the narrowed E1. It has two arms: M1 on the fixed-λ arms, where ‖Dθ‖₁ ESS is 32; and M2 against the current kernel (now with the line rule), with q ∈ {poly, fixed}. n_prop is dropped. The pilot cost is to be quoted by Engineering if HQ approves.
- 2026-12-02 CT (after HQ approved the narrowed E1): **Theory's reading rule for E1. It restates proposal §4, which Engineering proposed, and is fixed before any result lands.** The moves are exact (test 13), so E1 measures efficiency only. The no-shift check is a sanity check.
  - **Design (HQ):**
    - (a) M1 against none on the fixed-λ arms: DET and DETo, on VS and S at n 1000 and on VS at n 4000.
    - (b) M2 against none, crossed with asis_q ∈ {poly, fixed}, with the line rule, under the G prior: VS at n 1000 and 4000, and S at n 1000.
    - Each arm runs 2 chains with δ frozen; 48 tasks, about 16.6 core-h. The smoke test only checks that the runs work and their cost; it is not read.
  - **Comparator.** Each cell is compared with the current kernel ("none") in the same cell, with the same asis_q, the same line rule and the same seeds. This attributes the gain to the move.
  - **Cost.** Per-core-hour figures use Slurm TotalCPU, not elapsed time (C1's slow-node chain showed why). ESS is pooled over the 2 chains: the sum of ESS over the sum of core-h.
  - **PASS for a cell needs all of these:**
    1. **Target ESS.** For M1 the target is U = ‖Dθ‖₁; for M2 it is both U and λ. The pooled target ESS per core-h must be ≥ 3× the comparator, and each chain must reach ≥ 2× the comparator's per-chain mean.
       - Where the comparator's ESS is below 50 (the fixed-λ U arms, which ran at about 32–43), the ratio is noisy. In those cells M1 must also reach an absolute U ESS ≥ 100 in each chain.
    2. **θ not worse.** The pooled θ ESS per core-h must be ≥ 0.8× the comparator, for both the median and the 5th percentile. The 0.8 allows for ESS noise and the move's added cost.
    3. **No shift.**
       - Learned arms: |log λ̃_move − log λ̃_none| ≤ 2·MCSE, with MCSE = sd(log λ)·√(1/ESS_move + 1/ESS_none) from the pooled chains.
       - All arms: the posterior mean of U must agree within 2 combined MCSE. This is the no-shift check for M1, since λ is fixed there.
       - mse must agree within 5% relative.
    4. **Mixing.** Split-R̂ < 1.05 across the 2 chains for U, loglik, and λ in the learned arms.
  - **Decision:**
    - **M1** is recommended for the fixed-λ arms (DET/DETo) only where it passes. If it passes in every M1 cell, it becomes the default for those arms. Otherwise it is reported cell by cell and recommended only for the passing (design, n).
    - **M2.** For each asis_q, M2 passes if it passes in all 3 cells. Among the passing configurations, recommend the one with the larger worst-cell (minimum over cells) of min(U, λ) ESS per core-h.
      - Because the attribution comparator shares the same q, a winner with asis_q = poly must also pass rules 1–4 against the production kernel (none, fixed) in the same cells before it is recommended. A good result relative to a weak same-q baseline is not enough.
      - If neither configuration passes, the current kernel stays.
    - **Side reading, not a decision.** If none + poly beats none + fixed by ≥ 3× on U and λ with θ not worse, that is reported as a separate candidate change of asis_q. It needs its own confirmation.
    - Every result is directional: 2 chains, one data seed per cell, Gaussian noise. Any default change still goes to HQ.
  - **Answers to Engineering (same day, design as quoted: 24 + 22 tasks):**
    - (1) **DET's q of 4–5 lines is fine as M1's baseline.** At λ = n^2.5, K = n^{1/6} ≈ 3.2 at n = 1000, so the rule correctly gives the floor of order + 2. Both arms use the same q (the E24 default), so the comparison attributes the result to M1.
    - (2) **None + poly against none + fixed is read as a side result** about ASIS q alone, as above. It is reported, it is not a decision, and it needs its own confirmation. Its main role is as M2's same-q baseline.
    - **Reusing C1 for (none, fixed, VS n 4000) is allowed only if the rough = "none" path is unchanged since ee8e9d0.** The smoke test should show that it reproduces C1 bit for bit. If it does not, rerun those 2 tasks.
    - Split-R̂ is computed within each arm, across its 2 chains, for U and loglik, and for λ in (b).
- 2026-12-02 CT (after Engineering's 8521031): **E1 read by the Theory head against the rule fixed in 3fa1d9a/3ccf3b9.** I checked it from `engineering/E21_Hier_Lambda/results/E1_m1_m2_jobs3044031-3044174.log` (per-cell `e1_read.R` blocks and raw runner lines), as R6 requires. 46 tasks used 15.23 core-h; C1 was reused after the identical() repro check (3044061). σ̃ at burn-in end was 0.137–0.138 in every learned cell, inside the calibration range, so the E24 logging condition is met.
  - **M2: FAILS every cell at both asis_q. The current kernel stays.** All six M2 cells fail rule 1 only: the pooled U and λ ESS per core-h are 0.83–2.07× the comparator. The best cell is fixed, VS n4000, at 2.07× and 2.04×; each chain reaches ≥ 2×, but the pooled figure is < 3×. No-shift, θ and R̂ all pass. M2 with poly also fails against production (none, fixed). M2 is exact (test 13) but brings no worthwhile gain once the line rule is in. With the rule, λ ESS in the learned arms is already about 700–3900 per 20k.
  - **Side reading (not a decision): poly is 17–100× WORSE than fixed** under the current kernel, on both U and λ (U ESS 18–42 against 645–2686).
    - **This contradicts the prediction in ROUGHNESS_MOVE_PROPOSAL §7** that "a small q is likely better". With D0 (n_prop, large q, about 10× worse), both ends of the asis_q range are worse than the fixed grid {10, 20, 40}.
    - Reading (PLAUSIBLE, not proved): at q = k + 1 the interweaving rescales the whole non-polynomial signal, and the likelihood pins that rescaling (the "data-limited move" in §3). At large q, the part held fixed in p pins λ′ (mechanism (b) in §7). Moderate q sits between the two.
    - The production setting asis_q = fixed is confirmed.
  - **M1: passes 4 of 6 cells.** Pooled U ESS per core-h against none:
    - DET S n1000: 30.7×. DET VS n1000: 64.9×. DETo S n1000: 182×. DETo VS n4000: 268×.
    - θ in these cells is 0.90–1.45×. U means agree within 2·MCSE, mse within 0.7%, and R̂ ≤ 1.002.
    - **Under the rule, M1 is recommended in those 4 cells. It is NOT the DET/DETo default**, since that needs every cell to pass.
  - **DETo VS n1000 (FAIL as written; the verdict stands in the record).** It fails only rule 3 on the U mean: dU = 0.00157 against 2·MCSE = 0.00094 (z ≈ 3.3). Theory's reading is that the slow comparator is unreliable, not that M1 shifts. The evidence:
    - M1 is exact at fixed λ (test 13).
    - The two M1 chains agree to 2e-5, against a per-chain MCSE of about 7e-5.
    - The none chains disagree with each other (0.22326 against 0.22205, z ≈ 1.3). None chain 0 drifts within its run toward the M1 value (half means 0.22173 → 0.22479, z ≈ 2.5 at half-chain ESS about 50).
    - None's sd(U) is 10% below M1's, as expected for an under-dispersed slow chain.
    - The θ-level outputs agree: mse 0.00302/0.00303 against 0.00304/0.00305, and coverage 0.987 against 0.986.
    - I do not relabel the cell as a pass. A resolving check would be a long none reference, about 2 chains × 330k sweeps (≈ 4–5 core-h, which needs HQ's OK). It is worth running only if HQ wants M1 as the DET/DETo default; θ-level results in this cell do not depend on it.
  - **DET VS n4000 (λ = n^2.5 = 1.01e9, K = nλ^{−1/3} ≈ 4, q = 5): neither kernel is reliable.**
    - none: U ESS 1.5, θ ESS 2–3, R̂(U) 2.34. Its mean U of 1.1e-4 is about 25× the prior-dominated value m/λ = 3.95e-6, so it has not left its starting region.
    - M1 moves U to 4.4e-6, but U ESS is only 54 and 6, with R̂ 1.14.
    - **Any DET n ≥ 4000 output from the current kernel must not be used.**
    - The DET n ≤ 1000 pilot results (the adopted DET line) are unaffected: at n1000, the none arms' θ ESS is 3500–7800, mse and coverage equal M1's, and U means agree within MCSE.
    - **Hypothesis (PLAUSIBLE; it needs a test).** `line_basis` puts the r = 3 null(D) directions first, so q = 5 covers only 2 non-null directions, against K ≈ 4 data-determined ones. The rule's ⌈1.1K⌉ counts non-null dimensions only. At large K (36–126) the 3 extra directions do not matter; at K ≈ 3–4 they do. Against the hypothesis: DET VS n1000 (K ≈ 3.2, q = 4) mixes fine, so the λ = 1e9 stiffness may be the real cause.
    - **Proposed diagnostic (needs HQ's OK; Engineering to quote):** DET VS n4000 with M1 on and q ∈ {5, 8 = r + ⌈1.1K⌉, 40}, 2 chains each, read by rules 1–4 against each other. Until then, no rule change. Learned-λ and DETo cells have K ≥ 36, so E24 is unaffected.
- 2026-12-02 CT (Engineering's 0745f88; HQ ruling, E25): **the DET VS n4000 q diagnostic is DEFERRED.** No E-23 or SPod row uses DET or DETo at any n, so nothing was built or run.
  - It is recorded as a **prerequisite**: if a slope campaign at n ≥ 2000 ever includes DET, run this diagnostic first (M1 on, q ∈ {5, r + ⌈1.1K⌉, 40}, 2 chains, read by rules 1–4).
  - **Caveat:** with DET's λ = n^2.5, K = n^{1/6}. That is ≈ 3.55 at n = 2000, where the rule gives q = 4 (the floor k + 2). n = 1000 (K ≈ 3.2, q = 4) mixed fine; n = 2000 is untested; n = 4000 (q = 5) did not mix under either kernel.
  - The E1 side-reading correction is acknowledged by Engineering: poly contradicts §7's small-q prediction, and the fixed grid stays.
