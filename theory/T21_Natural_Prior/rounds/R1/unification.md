# T21 R1 unification record (Fable adviser, merge under T23; PRE-REVIEW)

**Output.** `rounds/R1/merged.tex` and `merged.pdf` (25 pages; page 1 is the decision sheet). Base text: the Fable proposal. Sol's rating: COMPATIBLE, six conflicts. No R or Python was run. Nothing is committed. As the merger I marked none of my own steps as checked.

## 1. Sol's six conflicts

| # | Conflict | Resolution in `merged.tex` |
|---|---|---|
| 1 | Theorem II: named hypothesis and class | One theorem, two forms. The hypothesis is the residual both proofs use: **Λ3S(H): p_n·exp{Hn + D₀d_n} ≤ C_R/d_n** from n_S on, with D₀ = B₁ + 4C_D·C₁′ and d_n = n^{1/(2r)}. Fable's hypothesis (D₀ + 1 in the exponent) and the e^{−(H+η)n} form are sufficient forms; Λ3S^∞ (−log p_n/n → ∞) is Λ3S(H) at every H (Lemma 2). (T)(H, t) keeps a general t_n → 0; Astra's class is the case t_n = C_T/d_n. Form (i): uniform over A/B ∩ (T)(H, t) at one H. Form (ii): under Λ3S^∞, every fixed (H, t), constants free of H, onset n₀(H); not uniform over H. |
| 2 | D4 and a finite exponent | HQ's revised D4 is quoted and used as given. A prior with p_n ≈ e^{−bn} and a preassigned b meets D4: b is a fixed number, not a noise-dependent constant. It is covered only for H < b, so its guarantee is conditional on the class: COND on H < b. Fable's "not tuning-free" is withdrawn. |
| 3 | Necessity status | Both labels kept, with scopes. Mass on a fixed small window, median: cor:N and prop:N are NEW, PROVED, pre-review, single-proposer (Fable). Total sub-floor mass on A/B ∩ (T): a matching exponent is OPEN (Astra's label). |
| 4 | Ramp-Pareto | NEW, PROVED, pre-review, single-proposer (Fable). Astra has no computation for it (OPEN there). No competing formula. On the check list. |
| 5 | Provenance | One convention: the conclusion carries its theorem's label (with the T-11 label when EXISTING); a mass computation that T-11 does not display is NEW. So P4 = "conclusion EXISTING (cor:A1(a)), floor-order window NEW"; half-Cauchy control = "conclusion EXISTING (prop:C(b)), mass line NEW". |
| 6 | Negative controls on the sheet | Rows now state the prop:C hypotheses: "no floor and G_n([c, 2c]) ≥ e^{−o(n)}" for (a), (b); "G_n((0, a_r log n]) > 0 infinitely often" for (c). The second row is a failure of uniformity over A/B, not of Λ3; it includes the soft-floor priors that satisfy Λ3S^∞. |

## 2. H2 answers (merged.tex §9; new at the merge; for the council and the judge)

- **Q1, coordinates with σ learned.**
  - Raw λ ⊥ σ: PROVED, EXISTING (cor:A1L, original coordinates, any fixed κ > 0). Its part (a): for every fixed H > 0 there are M, C and n₀, **all depending on H**, with tail C·n^{−1/(2r)} + P(n^{−1}Σᵢρ_τ(yᵢ − θ*ᵢ) > H). The check loss is T-11's unnormalised one; with σ learned there is no σ₀. Part (b): under (M), with the H of (M), the tail is C′·n^{−1/(2r)}.
  - Coverage: the hard-floor items 1–4, not items 5–7. Items 1–2: EXISTING (T-11's label names P1, P2, P3 and the point mass). Items 3–4: conclusion EXISTING (cor:A1L), window NEW; the general P4 bound is single-proposer (Fable).
  - ψ = σλ ⊥ σ: OPEN. It is not a reduction to cor:A1L, which needs λ ⊥ σ and a deterministic raw floor. It would be a new learned-σ statement redoing thm:AL; the convexity-in-1/σ step is lost.
  - Answer: raw λ ⊥ σ for the product now. The rate statement holds in every unit of y, because cor:A1L holds for every fixed constant; M, C, the onset and finite-sample behaviour depend on the units.
- **Q5, κ = 10⁻⁴.**
  - In Theorems I–II (and thm:A, cor:A1) κ is on σ₀λ. In cor:A1L it is on raw λ. PROVED, EXISTING in both, since each holds for every fixed κ; κ_u = σ₀κ at a fixed scale.
  - With σ learned only the raw reading is covered. A fixed number on raw λ meets D4's constant clause but has units; whether that satisfies D4 is the judge's ruling.
  - Stated default: κ = 10⁻⁴ on raw λ, units of y stated (κ_u ≈ 1.5×10⁻⁵ at σ₀ = 0.15).
- **Q3, P3's β.**
  - PROVED, EXISTING (prop:tlg, any fixed β); label unchanged; β_u = σ₀β.
  - The window bound of prop:tlg(b) does not contain β; only its onset ℓ_n ≥ β moves: n ≳ 40 for β = 1, n ≳ 630 for β = 1000, at k = 2 and κ = 10⁻⁴ (hand arithmetic). Before the onset, at a = α = 1, the exact mass is (q−1)ℓ_n/(β + qℓ_n).
  - Answer: keep the code's (1, 1, 1000) on raw λ.
- **G-L, learned σ with a soft floor.** OPEN, out of round-1 scope (D2), kept out of Theorem II. The sentence in Fable's Lemma 4 label about a learned-scale extension is removed. The menu memo's e^{−(1+η)n log n} expectation is recorded as unsketched.

## 3. Label and statement changes

**Against the Fable proposal**
- Λ3S(H): from "−log p_n ≥ Hn + C_S d_n" to the residual form; C_S − 1 is now D₀; C₋ = (5/16)κ′^{1/r} + C_R·r!/a_τ^r.
- Lemma 4(b): Astra's unit-scale constants H = 1 + J^{1/p}, t_n = 2J/d_n, with J = H₀/σ₀^p.
- Exponential-rate priors: "not tuning-free" → "passes D4 with a fixed default exponent; COND on H < b".
- D4 verdict for items 5 and 6 (and P2, log-uniform): "no, read literally" → yes under the revised D4.
- cor:N, prop:N, ramp-Pareto, item 5(e), the polynomial-scale half-Cauchy line: tag "single-proposer (Fable)" added. Labels otherwise unchanged.
- Item 5 window bound: 1 − 4/a_n → Astra's 1 − e^{−a_nψ(1/2)} − e^{−a_nψ(2)}.
- Proof: Astra's convention G_n⁺ = δ_{ℓ_n} at early indices; Step 1 algebra written out; a trace of where lem:den uses the floor added (both the merger's, unchecked).
- Negative-control rows reworded (conflict 6).

**Against the Astra proposal**
- Astra's "Λ3S" (diverging exponent) is named Λ3S^∞; the fixed-H condition is Λ3S(H).
- (T): from t_n = C_T/d_n with H > 0 to any t_n → 0 with H ≥ 0. Bounded errors: H = b → H = (1 − a_τ)U/σ₀.
- κ = 10⁻⁴ and q = 4 are defaults for the menu, not part of the assumptions.
- P4: "EXISTING, PROVED" → "conclusion EXISTING, window NEW". Half-Cauchy control: "EXISTING, FALSE" → "conclusion EXISTING, mass line NEW".
- Ramp-Pareto: OPEN → PROVED, NEW, single-proposer (Fable).
- D4 audit: the three "literal exceptions" (P2, log-uniform, item 5) pass the revised D4.
- Laplace witness and log-uniform verification: kept with Astra's labels (NEW, PROVED, pre-review); the Laplace witness is tagged single-proposer (Astra) and listed as item 7, outside the menu.

## 4. Independent-check list (D7; merged.tex §11)

**Theorem II, steps C1–C7, with Sol's coverage**

| Step | Sol: Astra's coverage | Left for the council |
|---|---|---|
| C1 evidence identity | independently establishes | confirm |
| C2 projected check-loss inequality | independently establishes | confirm |
| C3 flat-coordinate integral | independently establishes | confirm |
| C4 lem:den with sub-floor mass | only asserts the underlying scope | trace the floor through lem:den and lem:jc |
| C5 all-data posterior split | only states the inequality | check the Step 1 algebra |
| C6 cor:A1(a) on G_n⁺, constants free of p_n | independently establishes | confirm the reading of thm:A's constants |
| C7 exponent arithmetic | independently establishes the shared arithmetic | Lemma 2(b): Fable's D₀ + 1 calibration and e^{−d} ≤ 1/(ed) |

**Other NEW claims without two blind derivations**

| # | Claim | Proved by |
|---|---|---|
| S1 | cor:N (the laws of prop:C(c) are bounded; exponent b(H, c)) | Fable |
| S2 | prop:N(a) (evidence comparison at θ̃ = y, from eq:evcomp) | Fable |
| S3 | prop:N(b) (bounded law at T = 4H̄ − 1; inconsistency) | Fable |
| S4 | Ramp-Pareto masses | Fable |
| S5 | P4 floor-order window: general bound; exact value at (1, 1), q = 4 | Fable; Astra (default) |
| S6 | Laplace witness: masses and Λ3S^∞ | Astra (re-derived at the merge) |
| S7 | Log-uniform window mass | both, same value |
| S8 | Item 5(e): no faster rate for the unfloored growing-shape Gamma | Fable |
| S9 | Half-Cauchy mass on [c, 2c] for a polynomial scale | Fable |
| S10 | Lemma 2: forms of the soft floor in the residual formulation | merge |
| S11 | Lemma 4(b) with unit-scale constants | Astra (constants); both (argument) |
| S12 | Exact P3 window mass at a = α = 1, general β | merge; Astra at β = 1 |
| S13 | H2 answers Q1, Q5, Q3 and the G-L statements, including the cor:A1L coverage of items 3–4 (conclusion EXISTING, window NEW) | merge |
| S14 | Onset table (hand arithmetic) | Fable; Laplace row merge |

Remarks 8 (tightness) and 9 (oracle form) are in the Fable proposal only and are not round-1 claims.

## 5. Pre-council corrections (sweep.md, PLAN_FINAL D8)

Wording only. No new claim, no change to any displayed inequality or proof argument, no label upgrade. Line numbers are those of `merged.tex` after the pass. The decision sheet still fits on page 1; its page margins and table column widths were adjusted for that (l.49, l.77), with no change of content.

**Must-fix**

| ID | Line | Fix |
|---|---|---|
| A-1 | l.276 | Theorem II, last sentence: "cannot be" is now restricted to tau = 1/2, priors with G_n((0, a_r log n]) > 0 infinitely often, and the A/B class with margins (1, 1/4, 1/4) (N3). |
| A-2 | l.363 | "What cannot be had": at the median, for priors with mass below a_r log n infinitely often; prop:C(c)'s scope stated (tau = 1/2, unit scale, zero truth, margins (1, 1/4, 1/4)); "nothing is proved at tau != 1/2" added. |
| A-2 | l.538 | prop:neg(b): "At tau = 1/2 (fixed scale, zero truth)" added. |
| A-2 | l.560 | tab:verif row 10: "uniformly over A/B at tau = 1/2, margins (1, 1/4, 1/4)". |
| A-3 | l.73 | Sheet, Necessity: now "for c < 2^{-(r+2)}, on a bounded law with mean check loss H-bar, mass above exp{-[(1-gamma)(H-bar - eps) - C_N(c)] n} on [c, 2c] is fatal; C_N(c) ~ log(1/c)"; "fatal" defined as failure of consistency. |
| A-4 | l.574 | H2 Q1: cor:A1L(a) restated with "M, C and n_0 all depending on H", the display of its bound, and T-11's unnormalised check loss (no sigma_0; not the Q_* of Section 1); part (b) under (M). |
| A-4 | l.93 | Sheet, H2 line: "with M, C, n_0 depending on the H of (M)". |
| A-4 | unification §2 | Q1 bullet rewritten the same way. |

**Should-fix**

| ID | Line | Fix |
|---|---|---|
| A-5 | l.574–578, l.93, l.654; unification §2 and §4 (S13) | cor:A1L coverage split by provenance: items 1–2 EXISTING; items 3–4 "conclusion EXISTING, window NEW", general P4 bound single-proposer (Fable). S13 now lists this split. |
| A-6 | l.63 | Sheet, Lambda3S(H) row: D_0 "is explicit and depends on the margins and on V-bar". |
| A-6 | l.187 | "Which draft form": the residual form and form (b) also depend on (L, f-bar) and V-bar through D_0; lower order; absent from form (c); Lambda3S-infinity carries no noise constant. |
| A-6 | l.351 | Flag section: same statement added after "H is a property of the noise law". |

**Minor and nits**

| ID | Line | Fix |
|---|---|---|
| A-7 | l.91 | "H is a level above the average check loss" (was "is the average check loss"). |
| A-8 | l.81 | Sheet row 3: "(general bound single-proposer, Fable)" restored. |
| A-9 | l.86 | Sheet negative row: "(polynomial scale: single-proposer, Fable)" restored. |
| A-10 | l.358 | Flag (i), last bullet: tau = 1/2, sigma_0 = 1, zero truth, margins (1, 1/4, 1/4), c < 2^{-(r+2)}, H-bar >= 1/2 stated; the window exponent renamed b' to separate it from b. |
| A-11 | l.73 | Sheet: "uniformly over the A/B class with margins (1, 1/4, 1/4)". |
| A-12 | l.255 | rem:sharp: "at least of order"; "is at most e^{CK} on the localization set K_n". |
| A-13 | l.349, l.96 | D4 quote completed with "This mirrors Large Prior's dimension-dependent deterministic scale."; the heading and the Status paragraph now say the dated revision note is omitted ("word for word" removed). |
| A-14 | l.55 | Sheet scope: "A and B only for Theorem I; Theorem II adds (T)". |
| A-15 | l.558 | tab:verif row 8: mean 2 l_n stated; psi(x) written as psi(1/2). |
| B, sec:sigma | l.570 | Note on which conversions T-11 displays (kappa, K-rate in sec:sigma; b_0 in the proof of prop:P12(c); beta not displayed, same reduction). |
| B, lem:shell(b) | l.135 | Ledger: "lem:shell(b) as used in the proof of thm:A". |
| B, lem:under(ii) | l.136 | Ledger: "The lemma also assumes L1 and L3". |
| B, lem:bias(b) | l.303 | Step 3, citation only: lower bound from the definition of e_o^2, upper bound from lem:bias(b), as in the proof of cor:A1. The display (5) is unchanged. |
| B, notation | l.114 | Note that D_0 and C_I here are not T-11's D_0 (thm:AL) and C_I (interpolation constant). |

One line inside the proof of Theorem II was touched (l.303), for the citation only. Not applied: nothing; every sweep item has a fix above.
