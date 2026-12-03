# T21 natural-prior track: FINAL plan (HQ CEO decision, 2026-12-03)

**Inputs:**
- Felipe's rules T21 and T23–T26, and P1/P5/P6;
- the two blind menu memos (`menu_fable.md`, `menu_astra.md`);
- the two plan-feedback memos;
- `ASSUMPTION_TRACKER.md`.

This plan replaces `PLAN_DRAFT.md`.

## 0. The final product (T24) and the critical report (T26)

The track delivers:
1. a Ghosal-style contraction theorem that relies only on stated properties of the prior on λ;
2. several natural priors, each with a proof that it satisfies them;
3. at least one working end-to-end prototype, with every theory–practice gap listed and justified;
4. answers to "which priors?" and "how is the whole model sampled in practice?".

**The critical item** (T26) is whether the prior assumptions are encoded correctly, whether they suffice for the theorem, and whether they hold for specific priors. HQ tracks this in `ASSUMPTION_TRACKER.md`, from judge rulings only.

## 1. Decisions (HQ as CEO)

**D1. Statement classes.** There are two theorems, both at fixed σ₀, at the working order k, and with V* ≤ V̄.
- **Theorem I (hard floor).** Uniform over the A/B class. The assumptions are Λ0 (proper, data-free), Λ1 (window) and Λ3H (no mass below ℓ_n). This is thm:A / cor:A1 restated in assumption form. It is EXISTING work: every restated item carries its T-11 label and is checked against the frozen text at cf5d81e.
- **Theorem II (soft floor), the NEW result.** Uniform over A/B ∩ (T). The assumptions are Λ0, Λ1 and Λ3S (sub-floor mass p_n super-small). Here (T) is an explicit check-loss tail condition on the noise, chosen so that **(M) implies it**; the later learned-σ extension then needs no new noise condition. Bounded non-ALD errors must satisfy (T).
- Pointwise-in-law statements are out of scope for round 1.

**D2. Target.** Round 1 targets the **headline rate** only. Faster rows (Λ2 / the key property KP) are round 2+. Learned σ, the minimal floor (O5), rougher truths (O4) and uncalibrated faster rows (O1) are out of the first deliverable.

**D3. Necessity.** Round 1 delivers the sub-floor necessity statement from prop:C (a), (b) and (c), and prop:B for the upper tail, each with its class, quantifiers and τ = ½ scope stated. We do **not** promise that every assumption is individually necessary. No window-necessity claim is made under A/B.

**D4. Definitions, fixed before proofs.**
- **Tuning-free.** The prior is stated on the unit-scale penalty σ₀λ, or on K(λ). In those units it contains no constant that depends on the noise law or on V*. *(Revised by HQ, 12-03, after Astra's R1 proposal pointed out that the original wording, "its only n-dependence is the floor order", excluded P2, log-uniform and the growing-shape Gamma.)* It may depend on n and k only through explicit, fixed, known functions, such as the n^r scale, the floor order n^{r−1/2}, or a shape like n log(en). This mirrors Large Prior's dimension-dependent deterministic scale. Its default constants are fixed numbers, as κ = 10⁻⁴ is today, and the user never sets them. The floor constant is Theorem 1's c: it cannot be removed, and it is accepted as a fixed default.
  - **Learned-σ clause (HQ, 12-03, after the R1 judge's flag).** When σ is learned there is no σ₀, so the product states its prior on **raw λ, independent of σ**: the object of cor:A1L, the only form a theorem covers. κ = 10⁻⁴ applies to raw λ. This is a **type-1 gap** (T25), accepted on two conditions: the units of y are fixed by a data-free convention, and the write-up states that the default is not unit-equivariant. A prior on ψ = σλ stays OPEN.
  - **κ is not a user setting.** In the product κ is a fixed default that the user never sets. T-11's wording "a user constant" (WRITEUP l.226) means a free constant in the theorem. HQ routes it to the v1.1 errata (T22) as a wording item.
- **Natural.** A standard family, stated on σ₀λ or on K(λ), interpretable as a prior on the amount of smoothing, and conjugate or one-dimensional to sample.

**D5. Menu for round 1 (verification against Theorem I or II).**

| # | Prior | Theorem | Status going in |
|---|---|---|---|
| 1 | P2: floored rescaled Gamma | I | restate (prop:P12) |
| 2 | P3: two-level Gamma, beta-prime marginal, joint law floored | I | restate (prop:tlg); cross-check required |
| 3 | P4: Gamma on K, capped | I | restate (cor:A1(a); faster rows cor:A2P4 later) |
| 4 | Log-uniform on [ℓ_n, n^r] | I | new, short verification |
| 5 | Growing-shape Gamma, shape n log(en), mean 2ℓ_n, no floor | **II** | new, needs Theorem II |
| 6 | Ramp-Pareto, soft floor (Fable) | II | optional in round 1 |

- **Negative controls** (stated with their T-11 labels): the unfloored fixed Gamma, half-Cauchy and beta-prime (prop:C(a)/(b)); and any full-support prior, uniformly over A/B (prop:C(c)).
- **Dropped:** P1 (prop:B), the Gamma on λ², and unfloored heavy-tail priors.

**D6. Novelty.** Theorem I alone would relabel T-11. The paper's new content is:
- Theorem II with its sufficient sub-floor rate;
- the sharpened necessity statement;
- in round 2+, KP as the unifying property.
A sharp sub-floor exponent, matching Fable's reading of prop:C(c) within a constant factor, would be a strong result. It is a round-1 stretch goal and is not required.

**D7. Advisers.**
- The two menu advisers stay on as the standing proposers. Both feedback memos recommend this, and the context is expensive to rebuild. They are "fresh" in the sense Felipe asked for: neither worked on T-11.
- Neither adviser checks its own new claim. Fable's soft-floor lemma is checked first by the Astra adviser's independent proof, then by the council.
- Arbitration on divergence uses a fresh Fable. The council (Fable, Astra, Neon) and the judge are fresh each round, per T23.

**D8. Protocol (T23, unchanged)**, with two additions:
- the summary-vs-statement sweep before every council round;
- every restated T-11 result carries its label and is checked against cf5d81e.

Labels are PROVED / COND / OPEN / FALSE. No python or R anywhere in Theory. Delegates never commit or push.

## 2. Round 1: the assumption round (Theory runs it)

Each adviser writes one blind proposal (LaTeX + PDF), containing:
1. **Ledger.** One section on which property of the prior each step of thm:A uses (Fable's table is the starting point). No separate review cycle.
2. **Assumption set.** Λ0, Λ1, Λ3H/Λ3S and (T), stated precisely. This includes the exact required sub-floor rate (Fable: e^{−(H+η)n}; Astra: −log p_n / n → ∞) and the exact form of (T), with (M) ⇒ (T) shown.
3. **Theorem I** in assumption form, with labels.
4. **Theorem II** with a full proof. The core is the evidence lemma sup_λ N_λ(ℝⁿ) ≤ C e^{Q*}, which both advisers sketched independently.
5. **Necessity** (D3).
6. **Verification** for menu items 1–5, plus 6 if time allows, and the negative controls.
7. **A one-page decision sheet for Felipe** (Astra's format): theorem, classes, one row per prior, each with its label.

Then Sol rates divergence → merge or fresh-Fable ruling → council → judge. HQ updates the tracker from the rulings.

## 3. Engineering (starts today, in parallel)

- **E-T21-1, audit (read-only; no compute, no NOTS).** For each menu prior (items 1–6):
  - what the existing samplers already implement: E-21 P-MALA with floor and line rule, the conjugate truncated-Gamma λ draw, and the σ update;
  - what a complete end-to-end route needs: the λ draw, the θ draw, σ, the floor, and the coordinates;
  - every theory–practice gap, labelled type 1 (pragmatic, accepted, for example the prior on σ) or type 2 (Large-Prior-τ-style: avoid; needs approval from Fable, Astra, HQ and Felipe).
  It must check that the sampler's floor and scale coordinates match the theorem's (σ₀λ units, ℓ_n). With σ learned, it must say how the "σ₀λ" statement maps to the sampler.
  Output: `engineering/E_T21_Audit/AUDIT.md`.
- **E-T21-2, first prototype (after the round-1 judge).** The prior that complies with the final Theorem I/II and is closest to our product (T25; P2 is likely). It must run end to end on the VS and S designs.
  "Works well" means:
  - accuracy at least as good as the current Gamma arm;
  - well-mixed chains (split-R̂ ≤ 1.01, adequate ESS).
  Coverage is reported as exploratory, since no theorem covers it. Any pilot needs the usual measured pilot cost through HQ (E2/E23).
- **Later:** samplers for the other menu priors.

## 4. Hand-offs (HQ routes all of them)

| # | When | From → To | What |
|---|---|---|---|
| H1 | now | HQ → Engineering | menu items 1–6 and the D4 definitions, for the audit |
| H2 | audit done | Engineering → Theory | gap list. Type-2 gaps escalate to HQ, then to Felipe. Coordinate questions go to the advisers. |
| H3 | round-1 judge | Theory → Engineering | the ruled assumption set and the prior list. HQ picks the first prototype prior (T25). |
| H4 | prototype spec | Engineering → Theory | Theory checks statement-level compliance: a gap list against Theorem I/II |
| H5 | pilot results | Engineering → Theory → HQ | read-only summary; tracker and report to Felipe |

## 4b. HQ rulings on the E-T21-1 audit (2d7bd2c), 12-03 morning

- **Q4, P4: headline only.** No claim on faster rows at a practical β. That avoids the audit's only type-2 gap. Faster rows are round 2+ (D2).
- **Q2, soft-floor prototypes (#5, #6): σ fixed only,** until a theorem covers learned σ with a soft floor. This is consistent with "σ fixed first". Learned σ with a soft floor is NOT accepted as a type-1 gap, because no theorem backs it.
- **Prototype 1, provisionally P2 on raw λ, as in today's code.** Learned σ with raw λ independent of σ is exactly cor:A1L's object, so this is a type-1 gap. Final confirmation comes at H3, after the round-1 judge.
- **Routed to Theory** (for the merge or council step; the proposers are not interrupted):
  - **Q1:** raw λ versus ψ = σλ;
  - **Q5:** whether κ = 1e-4 applies to raw λ or to σ₀λ (a factor of about 7 at σ ≈ 0.14);
  - **Q3:** P3's default β and its coordinates.
  Q1 and Q5 bear on D4 (tuning-free). The judge's ruling fixes the product's default.
- **P4 test-9 row** (KS p = 0.008 with the floor binding, indistinguishable from the WRONG control): Engineering may examine it by reading the code only. Any rerun needs a pilot cost through HQ. P4 is not prototype 1, so this does not block anything.

## 4c. HQ rulings on the Astra alignment reviews (a42a2a8), 12-03

- **H01** (line_core cancellation, far-breakpoint case): GO on the one-line fix (stored F[i+1] for s > 0). It goes in the repo and in new-name NOTS snapshots. Rerun test 10 plus a far-breakpoint test. The patched kernel is used for VS v2, both soft-floor pilots and every later run. v1 stays as run and is reported with the caveat plus a |θ|-outlier scan. TD is informed (exact law unchanged).
- **H02/H03** (the IS references in P3 test 14 and the P4 G1 test may have infinite-variance weights): defensive heavier-tailed IS reruns are approved, whatever the reconciliation says. Results go to TD for G1/G2.
- **Readers** (H06–H09, SF-07/08/10): every v1 read is held until these are fixed. The frozen rule is unchanged.
- **H12:** P3 wording fix.
- **SF σ_or(n):** an oracle pilot setting. Comparisons are per size only, with no varying-scale claim. Any theorem-level use goes through TD.
- **VS v2:** pre-registered, with dispersed starts and a burn-in criterion stated in advance. It is held until the I4 ASIS-grid diagnostic (approved, about 2 core-h) reads out.
- **I4 (ASIS grid {25, 50, 100}, P2 VS n4000, df56077): INCONCLUSIVE.** MSE and the burn-in transient are unchanged; split-R̂ is still about 1.16, so the grid is not the bottleneck. HQ ruling: v2 keeps the grid {10, 20, 40}, with I4 recorded as inconclusive in the spec rationale, so that v2 tests only the dispersed-start and burn-in fix, without a confound.
- **FS-03 (soft-floor prototypes run `rough = "m1"` with λ sampled):** OK in principle (HQ, P8), because M1 is exact. This extends E25(b) beyond the fixed-λ arms, on one condition: before any SF pilot launches, an exactness test of M1 with λ sampled must pass in the actual SF configuration (RP with M1, and Gg with M1). Applies when SF resumes.

## 5. Not in scope now

- Learned-σ theory (later; cor:A1L is the bridge).
- O5, O4 and O1.
- The augmented Gibbs redesign: only if the audit shows it is needed.
- Writing and Lean: not engaged until a round-1 judge ruling exists.
