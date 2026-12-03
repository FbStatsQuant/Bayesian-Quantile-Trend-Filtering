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
  - Raw λ ⊥ σ: PROVED, EXISTING (cor:A1L, original coordinates, any fixed κ > 0, under (M)). It covers the hard-floor items 1–4, not items 5–7.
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
| S13 | H2 answers Q1, Q5, Q3 and the G-L statements | merge |
| S14 | Onset table (hand arithmetic) | Fable; Laplace row merge |

Remarks 8 (tightness) and 9 (oracle form) are in the Fable proposal only and are not round-1 claims.
