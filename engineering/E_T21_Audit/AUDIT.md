# E-T21-1: sampler audit for the natural-prior track (hand-off H1)

Engineering, 2026-12-03. Read-only: no fits, no NOTS, no R run on the PC. Sources:
- `hq/T21_menu/PLAN_FINAL.md` (7a953b8; §1 D4–D5, §3, §4), `menu_fable.md`, `menu_astra.md`, `ASSUMPTION_TRACKER.md`;
- `hq/OWNER_RULES.md` T21–T26;
- the WRITEUP (frozen cf5d81e): prop:P12, prop:tlg, cor:A1, cor:A1L, thm:AL, cor:A2P4, prop:gibbs, tab:sampler, sec:sigma, sec:algo;
- `theory/T11_Random_Lambda/ENG_THEORY_PLAN.md` (P4 and `p4eff` rulings);
- the E-21 working sampler `engineering/E21_Hier_Lambda/sampler/Individual_Sampler_PMALA_Augmented.R` (HEAD 9f2476f) and the E-21 result logs.

Gap labels follow T25:
- **type 1**: pragmatic and accepted;
- **type 2**: a Large-Prior-τ-style gap, where the theory's requirement is not met in practice. Type 2 needs approval from Fable, Astra, HQ and Felipe.

"Generic" gaps are those every prior shares (§1.3). They are listed once and not repeated per prior.

## 0. Summary

| # | Prior | Theorem | In code now | What the prototype still needs | Type-2 gaps | Effort (eng-days) |
|---|---|---|---|---|---|---|
| 1 | P2, floored rescaled Gamma | I | **Yes, complete.** `hyper="p2"`: exact truncated-Gamma draw, floored ASIS. Signed-off test 11. Piloted, σ learned and σ fixed | Nothing in the individual sampler. A ≥2-chain runner and split-R̂ readout. Joint-sampler port if the product needs it | none | 0.5 (individual); +1–2 (joint port) |
| 2 | P3, two-level Gamma, joint law floored | I | Half. `hyper="gamma_rate"` is the **unfloored** B0 | Allow the floor with `gamma_rate`, about 5 lines. A test-11 analogue | none | 1 |
| 3 | P4, capped Gamma on K(λ) | I | Yes. `hyper="p4"` (raw λ, independence MH), test 9. Never piloted with raw λ. `p4eff` has no theorem | Resolve the floor-binding KS p = 0.008 row of test 9, or switch to ARS | Only if faster rows are claimed at β = 1 | 1–1.5 |
| 4 | Log-uniform on [ℓ_n, n^r] | I | No | Two-sided truncated Gamma(m, U). Upper bound in the ASIS slice. Test | none | 1 |
| 5 | Growing-shape Gamma(a_n, a_n/(2ℓ_n)), a_n = n log(en), no floor | II | **Yes, as configuration only:** `hyper="fixed"` with (a0, b0) = (a_n, a_n/(2ℓ_n)) | Runner settings, start at 2ℓ_n, a sanity test | none at fixed σ; learned σ has no theory (G-L) | 0.5 |
| 6 | Ramp-Pareto (soft floor) | II | No | Two-component truncated-Gamma mixture draw. Upper-truncated Gamma. Piecewise-linear ASIS term. Tests | none at fixed σ; learned σ as #5 | 1.5–2 |

**Recommendation:** P2 as the first prototype (§4), subject to the round-1 judge (H3). It is PROVED under Theorem I for fixed σ (prop:P12, cor:A1(a)), and for σ learned under (M) (cor:A1L). Of the menu priors it is the closest to the current product, the only one with complete, signed-off code and a pilot, and it needs no new sampler code. Its pilot accuracy matches or beats the current Gamma arm.

**The one coordinate decision HQ must route (Q1, §2).** The theorem states the prior on the unit-scale penalty σ₀λ. Every floored prior in the code puts its floor on the **raw** λ. At fixed σ₀ the two differ only by constants, so nothing is lost. With σ learned, the existing learned-σ theorem (thm:AL / cor:A1L) is itself stated on raw λ, independent of σ, so the code matches it exactly. The cost is that a raw-λ prior is not scale-equivariant: it is calibrated to data on the scale of our designs. A prior on σλ would be equivariant, but it has no theorem. This is a D4 question, not a type-2 gap.

## 1. What the existing code implements

### 1.1 The sweep (common to every prior)

The E-21 sampler is `gibbs_pmala_aug`. With prior_scale "none", which every floored prior requires, the working model is:

- p(θ | λ, σ) ∝ λ^m exp(−λ‖Dθ‖₁) on the raw λ, with a flat measure on the null space of D;
- the ALD(σ, τ) likelihood, via the Kozumi–Kobayashi augmentation z;
- σ ~ IG(a_σ, b_σ), independent of λ.

This is the WRITEUP's model (sec:setting; sec:algo, "the penalty is the raw one").

One retained sweep runs these blocks in order:
1. P-MALA on θ | z, λ, σ, with the square-root metric (the cap fix).
2. Optional: the M1 amplitude move.
3. Collapsed exact line draws on θ | λ, σ, with z integrated out. The line count q is set by the E24 rule and frozen after burn-in.
4. A z refresh.
5. The λ block (§1.2).
6. A floored ASIS move on λ.
7. σ | θ, z ~ IG, or σ held under `sigma_fixed`.

The step size δ is frozen after burn-in (`adapt_all=FALSE`). The invariance argument and the signed-off kernel tests are in WRITEUP sec:algo (Q:inv, Q:test).

### 1.2 The λ blocks in code

| `hyper` | Prior | λ draw | ASIS term (prop:gibbs) | Floor | Tests and runs |
|---|---|---|---|---|---|
| `"fixed"` | Gamma(a0, b0) on raw λ (the product; G arm: a0 = 1, b0 = 1e-3) | exact Gamma(a0 + m, b0 + U) | a0·η − b0·e^η | none | product; every pilot |
| `"p1"` / `"p2"` | Gamma(a0, b0) or Gamma(a0, b0·n^{−r}) on raw λ, truncated to λ ≥ ℓ_n = `floor_kappa`·n^{r−1/2} | exact `rtgamma_lower(a0 + m, b + U, ℓ_n)`: tangent-envelope rejection past the mode, else inverse CDF on the log upper tail | same, on η ≥ log ℓ_n | **hard, raw λ** | test 11 (signed off); pilot1 arms P2 and VAp |
| `"gamma_rate"` | λ \| b ~ Gamma(a0, b), b ~ Gamma(α, β) (B0, beta-prime marginal) | exact Gamma(a0 + m, b + U); Block 3c draws b \| λ ~ Gamma(α + a0, β + λ) | conditional form, b held | **none** (the floor is refused for this `hyper`) | signed off; pilot1 arm BP |
| `"p4"` | K = nλ^{−1/r} ~ Gamma(v, β_n) capped at K(ℓ_n), raw λ; defaults κ = 1e-2, β_n = log n, v = 1 | independence MH from `rtgamma_lower(m − v/r, U, ℓ_n)`, weight exp(−β_n n λ^{−1/r}); exact, no tuning; F8 guard keeps U > 0 | −(v/r)·η − β_n·n·e^{−η/r} on η ≥ log ℓ_n | hard, raw λ | test 9 (final suite). Not piloted on raw λ |
| `"p4eff"` | P4 law on ψ = σλ with prior_scale "sigma" | as `p4`, on ψ | `asis_psi_step` | hard, on ψ | test 9; recovered cf pilot. **No theorem** (ENG_THEORY_PLAN: exploratory only, "A2e" lost) |

Other settings:
- **Fixed arms.** `sigma_fixed` and `lambda_fixed` hold σ or λ.
- **Rough moves.** `rough="m1"` works with any prior. `rough="m2"` needs a closed-form λ marginal: `fixed`, `gamma_rate`, `p1`, `p2`, prior scale "none". It handles the floor through log Q(A, (b* + W)ℓ). E25 rules M2 not adopted and M1 not a default.

### 1.3 Generic gaps (every prior)

| id | Gap | Type | Note |
|---|---|---|---|
| G-σ | Theorems I and II fix σ₀; the prototype learns σ ~ IG(0.1, 0.1) | **1** (T25 (2)) | Hard-floor priors: cor:A1L covers learned σ at the headline rate under (M), raw λ ⊥ σ. Soft-floor priors (#5, #6): **no** learned-σ result; see G-L |
| G-mc | A finite MCMC run approximates the posterior | 1 | Reported through split-R̂ and ESS (WRITEUP Q:run) |
| G-num | z clipped to [1e-8, 1e4]; `rtgamma_lower` nudges a rounding miss to ℓ(1 + 1e-12) while the tail mass is representable, and stops otherwise | 1 | WRITEUP D:num |
| G-burn | Burn-in only: σ guard (reset if σ > 10σ₀), λ held during the 200 warm sweeps, δ adapted, data-based start | none | Not part of the retained kernel |
| G-onset | Theorems are asymptotic; T-11's n₀ is far above our n | 1 | As in every contraction paper |
| G-cov | Credible-band coverage | not a gap | No theorem covers it. Reported as exploratory (PLAN_FINAL §3) |
| G-τ | One quantile per fit (individual sampler) | 1 | The joint sampler needs the same λ block (E-23 prerequisite 1) |

## 2. Coordinates: does the sampler's floor and scale match the theorem's?

**What the theorem states.** PLAN_FINAL D4 and WRITEUP sec:Lambda state Theorems I and II at fixed σ₀ in unit-scale coordinates: y, θ and θ* are divided by σ₀, and the prior is the law of σ₀λ. The floor there is ℓ_n = κ n^{r−1/2} on **σ₀λ**, and K(·) is evaluated at σ₀λ.

**What the code does.** Every floored `hyper` ("p1", "p2", "p4") puts the floor and the law on the **raw** λ, the coefficient of ‖Dθ‖₁ in p(θ | λ) ∝ λ^m e^{−λ‖Dθ‖₁}. The code enforces prior_scale "none" for "p1" and "p2". The θ conditional's effective penalty in check-loss units is σλ: Σρ/σ + λ‖Dθ‖₁ = σ^{−1}(Σρ + σλ‖Dθ‖₁).

**Map at fixed σ₀ (sec:sigma, PROVED reduction).** A raw-λ prior G_n is the unit-scale prior of σ₀λ. Its constants convert as follows.

| Prior | Code argument (raw λ) | Theorem constant (unit scale) |
|---|---|---|
| floor | `floor_kappa` = κ_raw, ℓ_raw = κ_raw n^{r−1/2} | κ_u = σ₀·κ_raw |
| P2 rate | `b0`: λ ~ Gamma(a0, b0 n^{−r}) | b_u = b0/σ₀, since σ₀λ ~ Gamma(a0, (b0/σ₀) n^{−r}) |
| P3 rate scale | β | β_u = σ₀β |
| P4 rate on K | β_raw | β_u = σ₀^{1/r} β_raw, since K(σ₀λ) = σ₀^{−1/r} K(λ) (sec:sigma, R2 Fix 4) |
| LU endpoints | [ℓ_raw, U_raw] | [σ₀ℓ_raw, σ₀U_raw] |
| Gg mean | 2ℓ_raw | 2σ₀ℓ_raw |

The theorems hold for any fixed constants, so a raw-λ prior at fixed σ₀ is a compliant unit-scale prior with converted constants. **No gap at fixed σ₀.** The only D4 point is that the unit-scale constants then carry a factor of σ₀. For example, the pilot's P2 (κ_raw = 1e-4, b0 = 1) at σ₀ = 0.15 is κ_u = 1.5e-5 and b_u ≈ 6.7.

**Map with σ learned.** The only learned-σ results with a floor (thm:AL, cor:A1L, cor:A2L) are stated *in the original coordinates*: λ ~ G_n on the raw λ, **independent** of σ ~ IG. The code's "p1", "p2" and "p4" are exactly that law. So the "σ₀λ" statement maps to the sampler as follows:
- **For the theorem (fixed σ₀):** apply the table above with σ₀ the fixed scale. A run with `sigma_fixed=σ₀` (arm VAp) is the theorem's object.
- **For the prototype (σ learned):** the raw-λ prior is the object of cor:A1L, under (M). No σ₀ enters the prior. In unit-scale terms the effective floor is σκ_raw n^{r−1/2}, which moves with the sampled σ. In our designs σ settles at 0.13–0.15 (σ̃ logged at 0.137–0.138 in E1), so effectively κ_u ≈ 0.14κ_raw.
- **`p4eff`** (prior on ψ = σλ ⊥ σ) breaks the raw-λ ⊥ σ independence that thm:AL assumes. ENG_THEORY_PLAN rules it "exploratory, no theorem". It is not used for any menu item.

**Consequence: scale equivariance (Q1, for Theory and the advisers through HQ).** A raw-λ prior with fixed numeric constants is not equivariant under rescaling the data. If y → cy, the equivalent raw penalty is λ/c, but the floor κ_raw n^{r−1/2} and the P2 rate b0 n^{−r} stay put. Their meaning therefore depends on the units of y. Our designs have σ ≈ 0.14, and the current product has the same property: its Gamma(1, 1e-3) is also on raw λ.

There are three options:
- **(A)** Keep raw λ ⊥ σ (the code now). It is covered by cor:A1L, but it is unit-dependent. The write-up would state that the constants are for data on the designs' scale.
- **(B)** Put the prior on ψ = σλ ⊥ σ (prior_scale "sigma"). It is equivariant and matches D4's wording "stated on σ₀λ" literally. It has no learned-σ theorem. It also needs the floored truncated draw on ψ. The plain "sigma" scaling had a σ-runaway mode in 1 of 60 cell-runs (sampler header note).
- **(C)** Raw λ ⊥ σ, with constants set in unit coordinates at a fixed reference scale. This is (A) with a documented conversion. It is equivariant only if the user supplies that scale.

**Engineering's recommendation is (A) for prototype 1.** It is exact for the existing theorem and the signed-off code. Theory should then say whether (B) is provable; it is the natural "tuning-free" reading of D4. This is not a type-2 gap: under (A) the theorem and the code agree. It is a definition question for D4.

**The line rule (E24)** uses the raw λ under prior_scale "none". The σ^{−1/r} factor of the unit-scale K is absorbed into c = 1.1, calibrated at σ ≈ 0.13–0.15 (ENG_THEORY_PLAN, Theory 12-02). That is why σ̃ is logged. It affects mixing only, never the target law.

## 3. Per prior

### 3.1 P2: floored rescaled Gamma (Theorem I)

**(a) In code.** Complete in the individual sampler:
- `hyper="p2"`, prior_scale "none", raw λ ~ Gamma(a0, b0·n^{−r}) truncated to λ ≥ ℓ_n = `floor_kappa`·n^{r−1/2}.
- λ block: an exact `rtgamma_lower(a0 + m, b0 n^{−r} + U, ℓ_n)`. ASIS is restricted to η ≥ log ℓ_n. M2 handles the floor. The start is clamped to 1.01ℓ_n.
- Test 11 (P1/P2: truncated block, (θ, λ) Gibbs + ASIS against a grid, the sampler against IS, with WRONG controls) is in the final suite (job 3038003) and signed off by Theory (WRITEUP sec:algo).

Pilot1 (job 3038875) ran the P2 and VAp arms on VS and S at n = 250 and 1000, three data seeds, one chain each, with a0 = 1, b0 = 1, κ = 1e-4:
- **VAp** is P2 with σ fixed at 0.15.
- The floor never bound: floor share 0 in every fit. At n = 1000, ℓ_n = 3.16e3 against a posterior λ̃ of 1.4e4 (VS) and 5.4e5 (S).

Mean MSE over three seeds (post-processing of the logged lines):

| Cell | G (product prior) | P2, σ learned | P2, σ = 0.15 (VAp) |
|---|---|---|---|
| VS n250 | 0.0140 | 0.0141 | 0.0137 |
| VS n1000 | 0.00451 | 0.00473 (+5%) | 0.00479 |
| S n250 | 0.00495 | 0.00326 | 0.00313 |
| S n1000 | 0.00347 | 0.00098 | 0.00094 |

Coverage (exploratory only): P2 ran 0.87–0.97, against 0.91–0.94 for G. Split-R̂ across chains was **not** measured, because pilot1 ran one chain per cell.

**(b) End-to-end route.**
- θ: the sweep of §1.1 (P-MALA with the square-root metric, frozen-q line draws, z refresh, optional M1).
- λ: the exact truncated Gamma above, plus floored ASIS (asis_q "fixed").
- σ: the IG block, or held at σ₀ to match the theorem.
- Floor: hard, on raw λ.
- Defaults: a0 = 1, b0 = 1 (Astra's λ/n^r ~ Gamma(1, 1)), κ_raw = 1e-4, line_c = 1.1, 30k sweeps with 10k burn-in.

**(c) Gaps.** Generic only (§1.3). G-σ is covered at the headline rate by cor:A1L under (M). Further notes:
- **Not claimed.** The faster rows need (L4b) (cor:A2), which fails at the scale the sampler settles at (WRITEUP, paragraph after cor:A2). The prototype claims the headline rate only, as D2 says. *No gap; scope.*
- **The floor is numerically invisible on our designs.** The chain never reaches it, so P2 here behaves as the unfloored rescaled Gamma B1. This is what Felipe's decision 2 asks for ("a counterpart that is invisible to the user"). It also means the pilot does not test the floor. *No gap.*
- **No type-2 gap.**

**(d) Coordinates.** Raw λ, as §2. Unit-scale equivalent at σ₀ = 0.15: κ_u = 1.5e-5, b_u ≈ 6.7. With σ learned it is cor:A1L's object exactly.

**(e) Effort.**
- Individual sampler: no sampler code. A ≥2-chain runner plus the split-R̂ readout (rhat_chains.R exists): about 0.5 day.
- Joint sampler: if the product prototype must be the joint sampler, port the truncated draw and the floored ASIS (E-23 prerequisite 1): +1–2 days, plus a test-11 analogue.

### 3.2 P3: two-level Gamma, joint law floored (Theorem I)

**(a) In code.** `hyper="gamma_rate"` is the **unfloored** two-level Gamma (B0):
- Block 3c draws b | λ ~ Gamma(α + a0, β + λ).
- The λ draw is Gamma(a0 + m, b + U), untruncated.
- ASIS uses the conditional form with b held.
- Defaults (a0, α, β) = (1, 1, 1000). Signed off, and piloted as arm BP.

The code **refuses** a floor with `gamma_rate`: `flr` is only "p1"/"p2", and `p4ell = 0` otherwise.

**(b) Route (tab:sampler P3).**
- The floor goes on the joint density, ∝ b^{a+α−1} e^{−b(β+λ)} λ^{a−1} 1{λ ≥ ℓ_n}.
- b | λ ~ Gamma(a + α, β + λ), unchanged.
- λ | b, θ ~ `rtgamma_lower(a + m, b + U, ℓ_n)`.
- ASIS with b held, on η ≥ log ℓ_n.
- M2 also works (bstar = b, ell = ℓ_n).

Code change: add "p3" = `gamma_rate` plus the floor (allow `flr` with `hier`, and set `p4ell`), about 5 lines. Add a test-11 analogue: Gibbs of (b, λ) against the joint grid at small n, with a WRONG "truncate λ | b" control (tab:sampler remark (ii)).

Defaults: Astra's (a, α, β) = (1, 1, 1), or the code's (1, 1, 1000). This needs a ruling, and β is in λ units (§2).

**(c) Gaps.** Generic only. The cross-check of prop:tlg under the floor is a Theory item (D5), not a sampler gap. No type-2 gap.

**(d) Coordinates.** As P2. β converts as β_u = σ₀β.

**(e) Effort.** About 1 day including the test.

### 3.3 P4: capped Gamma on K(λ) (Theorem I)

**(a) In code.** `hyper="p4"`:
- Raw λ; K = nλ^{−1/r} ~ Gamma(v, β_n) capped at K(ℓ_n).
- Defaults: v = 1, β_n = log n, κ = 1e-2.
- λ block: an exact independence-MH step from `rtgamma_lower(m − v/r, U, ℓ_n)` with weight exp(−β_n n λ^{−1/r}), no tuning. The F8 guard keeps ‖Dθ‖₁ > 0, because the conditional is improper at U = 0.
- ASIS with the P4 log prior on η ≥ log ℓ_n. M2 is not available, since the marginal is not closed form.

Test 9 (final suite) has one row to check before any use. It compares the kernel with the density:
- floor free: correct KS p = 0.77, against 0 for WRONG;
- **floor binding: correct KS p = 0.0082** (acceptance 0.99), against 0.87 for WRONG. The test cannot tell correct from WRONG in this regime. Its p-value for the correct kernel is low.

**P4 on raw λ has never been piloted.** The recovered cf pilot ran `p4eff` only, which has no theorem. ENG_THEORY_PLAN gates the P4 campaign on R1/Felipe and asks for ARS if MH acceptance is below 20%.

**(b) Route.**
- λ: the independence MH above, or ARS on η, which is strictly log-concave (prop:gibbs).
- θ and σ: as P2.
- Floor: hard (the K cap).
- Defaults: v = 1, with either β = 1 (practical) or β_n = log n (cor:A2L's oracle-free choice). κ_raw = 1e-4 to match the menu's ℓ_n, or the code's 1e-2.

**(c) Gaps.**
- **Headline only (Theorem I):** generic gaps only.
- **If faster rows are claimed** with a practical fixed β (for example 1): the theorem needs β ≥ 2b_*(k, f̲), which ENG_THEORY_PLAN and the WRITEUP call astronomically large. **This is a type-2 gap**, the exact analogue of Large Prior's τ, and needs the four approvals. With β_n = log n there is no threshold, but there is a factor of β_n and a late onset (type 1).
- **Over-smoothing risk.** At n = 500 a K near 40 costs about 250 nats under β_n = log n (ENG_THEORY_PLAN). That is a performance risk, not a gap.

**(d) Coordinates.** Raw λ. The rate on K converts as β_u = σ₀^{1/r}β_raw (sec:sigma). cor:A2L (learned σ) is stated for raw λ ⊥ σ, which is `p4` and not `p4eff`.

**(e) Effort.** 1–1.5 days:
- rerun test 9 with more draws at the binding floor, or implement ARS and test it;
- check acceptance at our n;
- add the 2-chain runner.

### 3.4 Log-uniform on [ℓ_n, n^r] (Theorem I)

**(a) In code.** Not implemented. The pieces exist: `rtgamma_lower` and `asis_step` with `lprior` and `eta_lo`.

**(b) Route.**
- λ | θ ~ Gamma(m, U) truncated to [ℓ_n, U_n] with U_n = n^r. Proper since U > 0 almost surely; use the F8 guard as for P4.
- Draw by inverse CDF on the log scale between the two tail masses (a new `rtgamma_2s`), or by `rtgamma_lower` with rejection above U_n. The posterior sits far below n^r on our designs (S n1000: λ̃ 5e5 against 1e9), so rejection is cheap.
- ASIS: lprior(η) = 0 on [log ℓ_n, r log n]. This needs an `eta_hi` argument in `asis_step`, about 2 lines.
- M2 would need a two-sided log Q; leave it off.
- θ, σ and the floor as P2. No shape or rate hyperparameter; κ only.

**(c) Gaps.** Generic only. The upper end n^r (K = 1) binds only for a near-polynomial truth, where it caps smoothing at one effective parameter. That is the prior as stated, not a gap. No type-2 gap.

**(d) Coordinates.** Raw: [ℓ_raw, U_raw]. The log-uniform shape is scale-free, so only the endpoints carry units (§2).

**(e) Effort.** About 1 day: the draw, `eta_hi`, a test-11 analogue with WRONG controls, and the runner.

### 3.5 Growing-shape Gamma(a_n, a_n/(2ℓ_n)), a_n = n log(en), no floor (Theorem II)

**(a) In code.** Available **as configuration only**, with no code change: `hyper="fixed"`, prior_scale "none", a0 = a_n, b0 = a_n/(2ℓ_n).
- The λ draw is the product's exact Gamma(a_n + m, a_n/(2ℓ_n) + U). The ASIS term is a_n·η − b0·e^η, and M2 is available.
- Only the start needs care: `lambda_init = 2ℓ_n` instead of m, so the chain does not begin far from a prior with relative sd a_n^{−1/2} ≈ 1.1% at n = 1000.
- Never run.

**(b) Route.**
- λ: an exact Gamma. In practice λ is pinned near its prior mean (2ℓ_n = 2κn^{r−1/2}), so it behaves as the deterministic λ with c = 2κ, which is the "deterministic rule in disguise" (Fable).
- θ: as P2. The line rule sets q from λ̃ ≈ 2ℓ_n. That is small λ, so q is moderate (about 60 at n = 1000 with κ_raw = 1e-4). This is the easy end for mixing, unlike DET's huge λ (E25).
- σ: IG or fixed.
- Floor: none (soft, through the shape).
- ASIS slice: width w = 1 in η against a posterior sd of about 0.01. It is correct but wastes a few evaluations; w could be set to a_n^{−1/2}.

**(c) Gaps.**
- **(T), the noise tail condition:** an explicit hypothesis of Theorem II, not a sampler gap. Our Gaussian designs satisfy Fable's form by the LLN, and Astra's O(n^{−1/(2r)}) form by Chebyshev, since the noise has finite variance.
- **G-L (learned σ with a soft floor): no theory at all.** cor:A1L needs the hard floor L3. Fable expects a learned-σ version to need ι_n ≤ e^{−(1+η)n log n}, but has not sketched it. This prior's p_n ≤ e^{−a_n(log 2 − 1/2)} ≈ e^{−0.19 n log(en)} may not reach that. **Type 1 by T25 (2)**, but without cor:A1L as support. Flag for Theory. If HQ wants support, the prototype can run it at σ fixed.
- **Accuracy risk (performance, not a gap).** Pinned at λ ≈ 2κ_raw n^{2.5} (6.3e3 at n = 1000), it would under-smooth S badly: P2's posterior λ̃ there is 5.4e5. It probably fails "accuracy ≥ G" on S. In unit coordinates with σ₀ ≈ 0.14 the raw mean is 7× larger (§2), so the coordinate choice (Q1) changes this prior's behaviour materially.
- No type-2 gap.

**(d) Coordinates.** Theorem II is at fixed σ₀ only. The unit-scale mean 2ℓ_n maps to a raw mean of 2ℓ_n/σ₀.

**(e) Effort.** About 0.5 day: runner settings, the init, one small-n check of the Gamma block at a large shape, and the 2-chain runner.

### 3.6 Ramp-Pareto, soft floor (Theorem II; optional in round 1)

**(a) In code.** Not implemented.

**(b) Route (menu_fable §3.4).** The prior is g(λ) ∝ λ^{−1} min{(λ/ρ_n)^{a_n}, (λ/ρ_n)^{−α}}, with ρ_n = c n^{r−1/2} and a_n = n log n.

λ | θ is a two-component mixture:
- Gamma(m + a_n, U) upper-truncated to (0, ρ_n);
- Gamma(m − α, U) lower-truncated to [ρ_n, ∞).

The weights are computed in logs from lgamma and pgamma(log.p):
- log w₁ = −a_n log ρ_n + lgamma(m + a_n) − (m + a_n) log U + log P(G₁ < ρ_n);
- log w₂ = α log ρ_n + lgamma(m − α) − (m − α) log U + log P(G₂ ≥ ρ_n).

New pieces: an `rtgamma_upper` by inverse CDF on the log lower tail, and the mixture selection.

ASIS: a piecewise-linear lprior(η) = a_n(η − log ρ_n) below log ρ_n and −α(η − log ρ_n) above. This plugs into `asis_step` as is. M2 is off.

θ and σ as P2. Defaults (c, α) need a ruling: c plays the role of κ, and α > 0.

**(c) Gaps.**
- (T) and G-L as for #5. The soft-floor lemma is an unreviewed sketch (a Theory status, not a sampler gap).
- **Numerics:** a_n ≈ 6.9e3 at n = 1000. While the posterior is above ρ_n, w₁ is negligible, and the log-sum-exp handles it. If the posterior sat below ρ_n, λ would pile at ρ_n.
- No type-2 gap.

**(d) Coordinates.** ρ_n is on σ₀λ in the theorem, and on raw λ = ρ_n/σ₀ in code.

**(e) Effort.** 1.5–2 days: the mixture draw, `rtgamma_upper`, two tests (the mixture against a grid, and ASIS against a grid, with WRONG weight controls), and the runner.

## 4. First prototype (T25), for the round-1 judge (H3)

**Engineering recommends P2.** The judge decides.

1. **Complies with the final theorem, as far as it is fixed now.** P2 sits under Theorem I (hard floor; prop:P12 and cor:A1(a), PROVED, frozen text). cor:A1L (headline rate with σ learned, under (M)) applies to any hard-floor prior with the window, so for P2 (as for P3, P4 and LU) learned σ is a type-1 gap with supporting theory. That is not true of #5 or #6.
2. **Closest to the product.** The product's λ block is the exact conjugate Gamma(a0 + m, b0 + U). P2 is the same draw with the rate rescaled to n^{−r} and a lower truncation. It needs no new block and no MH step. It is already in the individual sampler with signed-off tests. It has been piloted with σ learned and with σ fixed.
3. **Expected to "work well"** (PLAN_FINAL §3 criteria):
   - **Accuracy:** pilot1 MSE is at or below G on S (0.98e-3 against 3.47e-3 at n = 1000), and within 5% on VS.
   - **Mixing:** not yet measured across chains. The prototype pilot must run ≥2 chains per cell and report split-R̂ ≤ 1.01. The nearest evidence: C1 (G prior, line rule, n = 4000, VS) gave split-R̂ 1.005. The line rule has not been run under P2 (E-23 PLAN evidence scope).
4. **Runner-up:** P3. It needs about 1 day of code, and its default β needs a ruling. LU is the cleanest "natural" hard-floor alternative, at about 1 day.

A rough pilot size for the prototype, to be measured and quoted through HQ after H3: VS and S × n ∈ {1000, 4000} × 4 chains. From pilot1 (about 0.15 core-h per chain at n = 1000) and C1 (about 1.05 core-h per chain at n = 4000), that is about 10 core-h. It is not launched (E2).

## 5. Questions for HQ to route (H2)

- **Q1 (coordinates, §2):** raw λ ⊥ σ (covered by cor:A1L, unit-dependent), or ψ = σλ ⊥ σ (equivariant, no theorem)? Engineering proposes raw for prototype 1.
- **Q2 (#5, #6):** with σ learned there is no supporting theory for a soft floor. Run the soft-floor prototypes at fixed σ only, or accept G-L as type 1?
- **Q3 (P3 defaults):** β = 1 (Astra) or 1000 (the code, E-21 Theory default), and in which coordinates?
- **Q4 (P4):** headline only (β fixed, no type-2 gap), or faster rows (β_n = log n, or a type-2 gap at β = 1)?
- **Q5 (κ):** the D4 default is κ = 1e-4. Is it on raw λ (the code and the pilots) or on σ₀λ? At σ ≈ 0.14 the two differ by a factor of 7.
