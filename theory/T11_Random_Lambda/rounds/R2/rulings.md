# T-11 · Round R2 · Judge's rulings (Fable, standing judge)

- **Text ruled on:** the frozen copy `rounds/R2/base/WRITEUP_671e0c6.tex`. All line numbers refer to it. The live `WRITEUP.tex` was not used.
- **Reviews:** `review_fable.md` (F1–F3), `review_neon.md` (Ne1–Ne6), `review_astra.md` (A1–A9). 18 claims.
- **Known lists:** R0 F1–F18; my R1 rulings (`rounds/R1/rulings.md`); HQ N1–N9 and S1–S5. Head's queued findings H1–H3.
- **How I checked:** each claim against the base text and the proofs it touches, by hand. No interpreter was run (no R, no Python). LaTeX was not needed.
- **Split:** F2 holds four points. Three go with Ne6 and A8, one with Ne5 and A9. It is counted once in the tally.

**What I did not check.**
- I ruled on the claims. I read the new proofs (prop:L2nn, prop:P12, cor:A1(b), lem:grow, cor:A2, cor:A2P4) while doing so and found nothing wrong, but I did not re-derive them line by line. The three reviewers agree that no displayed inequality in scope fails, and no claim says otherwise.
- The paper's appendix constants (C_I, C_sb, c_F, c_op) are taken as quoted in the base text. I confirmed in `paper/sections/appendix_theory.tex` (l.240–256) that the paper's localization uses T_n = (4/c)√n and ρ_n^{2r−2}T_n = (4/c)·n^{−13/14}(log n)² at r = 3.
- The Padilla PDF was not needed for any R2 claim.

---

## 1. Rulings

| ID | Ruling | One-line reason |
|---|---|---|
| F1 | **SUBSTANTIATED** | All thresholds re-done by hand and confirmed (§2, Fix 1): at the plan's κ = 10⁻⁴ the proof's n₀ for thm:A, cor:A1, prop:P12(c) and cor:A1L is far above n ≤ 4000, and the text says so for P4 only; (D2) says "nothing is relaxed" (431) and sec:vss says the hypotheses "hold" with "any κ" (1092). Beyond HQ N2 (row (b)) and N3–N5 (P4). No proof step fails. |
| F2 (parts 1, 2, 4), Ne6, A8 | **SUBSTANTIATED** | The "Prediction" column of tab:pairing and l.1126 go beyond the results: "≈ −5/6" for P2 rests on an upper bound only; "no steeper" (V-b) rests on prop:B, which bounds posterior spread, not the error of a summary (its own label, 534); "flattens toward −1/4" is a finite-n reading of prop:fg, which its label (1199, HQ N9) calls PROVISIONAL; and the Gaussian first pilot has no proved rate for G at all (O2(iv)). The N9 fix was not carried into this new section. |
| F2 (part 3), Ne5, A9 | **SUBSTANTIATED** (minor) | VS is C^∞, so it is in W^{3,2}, and in arm F.3 (τ = 0.5, common scale) the truth is the design function. thm:V1 gives the Sobolev bound n^{−6/7} for VS and S alike. Row 6 (1116) gives VS "≈ −5/6", which contradicts row 4 (1114) and tab:vss (1063). A9's excess also holds: row (a) of cor:A2L is not disabled on VS by the failure of row (b)'s window. |
| F3, Ne1, A2 | **SUBSTANTIATED** (minor) | K(σ₀λ) = σ₀^{−1/r}K(λ), so a Gamma(s_K, b) law on the raw K induces rate σ₀^{1/r}b in unit coordinates. The original-coordinate threshold is 2σ₀^{−1/r}b_*(k, σ₀f̲). The label (704) drops σ₀^{−1/r}; the proof (1704), rem:relaxed (696, 2398) and cor:A2L(i) (711) have it. For σ₀ < 1 the label certifies a rate below what the proof needs. |
| Ne2, A1 | **SUBSTANTIATED** (minor). **Duplicates head's H1** | x = 4ne_o² carries the bias term, so V* ≥ (4A)^{−r}/κ is sufficient for K(ℓ_n) ≤ Ax, not necessary. The necessary cutoff is V* ≥ {4A(1+C_bv)}^{−r}/κ (from l.1694). The label (384) says "only when". Row (c) is exact. |
| Ne3 | NITPICK | Holds as a remark: the clause added at l.2296 is inexact when f̲ > 16√(r+1) (it is, at the endpoint s₊ in Step 4), because m₀ can then be below 1. The correct bound is x ≤ {f̲²/(256(r+1))}·C_x·n^{1/(2r)}·log n. The step itself is unaffected: any bound x = O(n^{1/(2r)} log n) is o(nρ_n²), and n_N already depends on (f̲, C_x). The clause followed my R1 advisory note 5, whose wording was too short; see §3, note 1. |
| Ne4 | **SUBSTANTIATED** (minor) | l.832 ends "the concrete prior of the headline is P4", after the sentence "Now the sheet's Version 2 … leads". As it stands it describes the current text and is false: the headline priors are P1 and P2 (64, 88, 363), and owner rule §0 bars P4 from leading. The statements section is the source for the next sheet. |
| A3 | **SUBSTANTIATED** (minor) | The example is correct (checked in §2, Fix 7): at a target with ne_o² = n^{1/(2r+1)} the tail C/(ne_o²) holds while (M) fails for every H. So "the tail C/(ne_o²) needs (M)" and "the order 1 + 1/(2r) is sharp for that tail" (100, 521, 915, 1317) are true only for the floor-order tail C/n^{1/(2r)}. This wording is the one I prescribed in R1 Fix 4; the fix as applied still overstates. |
| A4 | **SUBSTANTIATED** (minor) | (L4b) is one-sided: σ₀ > τ(1−τ)/f̲. The figures 0.32 and 0.46 are lower thresholds for two designs. "At a fixed σ₀ ≈ 0.3 to 0.5 only" (995) is false as written (σ₀ = 1 meets both; σ₀ = 0.40 fails the mixed-normal one), and "holds at a fixed σ₀ of about 0.3 to 0.5" (96, 127, 150, 388, 1094) reads as an interval. HQ ruling 3's conclusion is not affected. |
| A5 | **SUBSTANTIATED** | l.1037 says that under the paper's noise, "with σ sampled or fixed, no result of this note covers" G, Gn, Gg, B0. The note's own results say otherwise at a fixed scale: the paper's noise has a uniform exponential moment, so by prop:em(a) every large enough σ₀ satisfies (em), and thm:V2p then covers Gn and B0 on every row and Gg on the working-order rows. Also "the theorem that covers the four, Theorem V1" is wrong for G, which fails L2 (its result is prop:fg). Not certified at σ₀ = 0.15. |
| A6 | **SUBSTANTIATED** | "No lower bound either" (996) and "this note has no lower bound for an unfloored prior of this kind" (1136) are wrong. prop:knot applies as stated to Gg with c = 3/2, a_n = n. The general bound also holds (I checked the argument, §2, Fix 10): under exact ALD, for every Gg with a_n/n^{1/(2r)} → ∞ and every truth with V* ≤ V̄, polynomials included, the posterior mass of {Δ² ≤ c₀n^{−1+1/(2r)}} is O(n^{−1/(2r)}). So the head's reading "no adaptation" was right under exact ALD. |
| A7 | **SUBSTANTIATED** | The answer to Meng asserts saturation: "no gain beyond the working order: the rate saturates" (126), "No gain beyond order r" (1346), "exactly n^{−2r/(2r+1)}" and "The gain saturates" (1367). thm:V1 gives an upper bound on W^{r,2} and no lower bound. The same proof gives n^{−p} for every p < 1 at polynomial truths (checked: eq:approx is zero, lem:trans with w = 0, window cost O(log n) = o(d)). It affects the answer to Q2. |

H2 and H3 are not duplicated by any reviewer claim.

---

## 2. Fixes required (deduplicated)

Eleven fixes. None changes a proof step of an in-scope PROVED, CONDITIONAL or FALSE item. Fix 10 may add one short proof, at the head's choice.

**Fix 1 (F1). State the onset of the headline in κ. Statement and scope change.**

The thresholds, checked by hand (k = 2, r = 3; unit-scale floor constant σ₀κ):

| Step | Condition in the proof | V-a′ (κ = 10⁻⁴, σ₀ = 0.15) |
|---|---|---|
| lem:den (1494), quadratic shift | n ≥ 4/(σ₀κ) | n ≥ 2.7×10⁵ |
| lem:den (1494), K ≤ 1 | n ≥ 8^{7/4}·C_sb^{5/4}·(σ₀κ)^{−7/4} | n ≥ 1.05×10¹⁰·C_sb^{5/4} |
| lem:local(a) (1509), sup-norm ≤ s₀ | (4/(σ₀κ))·n^{−13/14}(log n)² ≤ (s₀/C_I)⁵; with s₀ ≤ ¾ and C_I ≥ 1 this needs n^{13/14}/(log n)² ≥ 16.9/(σ₀κ) | n ≳ 2.5×10⁹ |
| cor:A1L, Step 4 of thm:AL (2375) | the same step at floor constant s₋κ; s₋ ≈ 3.7×10⁻⁷ (l.742) or 1.6×10⁻⁷ (Gaussian design, H = 0.2) | n ≳ 10¹⁶ |

- The other rows of F1's lem:local table also check: 2.5×10⁸ (σ₀κ = 10⁻⁴), 9×10⁶ (1.5×10⁻³), 2.4×10⁴ (0.15).
- The radius also checks: M ≥ 256(r+1)/(σ₀f̲)² ≈ 7×10⁴ at σ₀f̲ ≈ 0.12, and the proved squared radius is at least about 2×10⁶·n^{−5/6}, below 1 only for n ≳ 3×10⁷.
- lem:den's two thresholds are loose, because the proof uses ε ≥ n^{−1/2}. With the ε of the floor-order target I get n ≳ 10⁴ for the first and n ≳ 10⁷·C_sb^{1.1} for the second (my arithmetic). They stay above the grid. The binding step is the localization.
- The localization threshold is not special to a prior on λ. The paper's Theorem 1 has the same step with c in place of κ (paper appendix, l.240–256). For the deterministic control V-b at c = 1, σ₀ = 0.15 it gives n ≳ 2.4×10⁴, and at c = 10⁻² it gives n ≳ 9×10⁶.

What to write. One statement, parallel to the P4 onset bullet (742):
- n₀ of thm:A, cor:A1, prop:P12(c) and cor:A1L grows as κ decreases, through n_D and n_L.
- With the constants of the proof, at the plan's κ it is far above the plan's n (250 to 4000), for V-a′, V-a and also for the deterministic control V-b.
- The constants are sufficient, not necessary. They are artefacts of the proof.
- So, as proved, the headline makes no statement at the plan's sample sizes, and −5/6 is the asymptotic slope of an upper bound.
- The trade-off: a larger κ lowers n₀ and raises κV* (row (b) fails on VS; the radius carries κ′^{2−1/r}V̄²).

Where (the head asked):
- **sec:vss, "Summary for the headline" (1092): yes.** Put the full statement and the arithmetic here, where κ and σ₀ of the plan are.
- **Summary: yes, one sentence with a cross-reference.** In "What the user supplies" (89), after "any value is allowed"; and in "Empirical checks" (136).
- **Headline section: yes, one sentence.** After the sentence on n₀ in thm:A (325) or in the label of prop:P12 (363). In (D2) (431), replace "so nothing is relaxed" by the statement that the theorem holds for n ≥ n₀(κ).
- Also l.742: reword the last sentence so that it does not suggest that the floor-order results are informative at practical n. And tab:pairing rows 1–3 (with Fix 2).

**Fix 2 (F2 parts 1, 2, 4; Ne6; A8). tab:pairing and the sequencing paragraph. Statement change.**
- Rename the column "Prediction" to "Asymptotic benchmark (slope of the proved bound)".
- Rows 1 and 2 (1111–1112): "−5/6: an upper bound on the posterior radius; no lower bound is proved for P2 at a fixed scale, nor for any prior with σ sampled".
- Row 3 (1113): drop "and no steeper", or write "prop:B bounds the posterior spread from below, not the error of a posterior summary".
- Row 7 (1117): "asymptotic exponent −1/4 at fixed b₀ under exact ALD; whether it shows on the grid is PROVISIONAL (label of prop:fg)". Mark "S is the informative signal" PROVISIONAL too.
- l.1126: keep the Gaussian first pilot apart from arm F.3. For G under Gaussian noise nothing is proved (O2(iv)), so no theorem predicts a flattening there. Attribute the separability sentences ("can separate −5/6 from … −1/4", "a verdict needs n ≥ 2000") to the plan as planning judgments; no uncertainty calculation supports them here.
- l.136: "the two benchmark slopes". Lines 96, 388, 1094: "slope −5/6" is the slope of the bound.
- Say once, above the table, what the empirical column measures (which summary, which loss) and that the theorems bound a posterior tail (deviation D6).
- Optional: status of V-c "pending (gated)".

**Fix 3 (F2 part 3; Ne5; A9). VS is in the Sobolev class. Statement change.**
- Row 6 (1116): the Sobolev benchmark −6/7 for both VS and S, with a larger constant for VS; |σ − σ_*| shrinks.
- Row 8 (1118), P4: on VS row (a) of cor:A2L also applies, with radius β_n·n^{−6/7}, once its onset holds. The failure at κ = 10⁻⁴ concerns the window of row (b) only.
- Lines 96, 389, 1061: "only the floor-order fallback of Remark kappaV applies" on VS is true for row (b). Restrict it to row (b). Row (a) on VS is not excluded; its B_S is not computed in the text (1063, 1088).
- Advisory, my hand estimate: the bump of VS gives ‖f‴‖₂ ≈ 1.95×10⁴ (and ‖f‴‖₁ ≈ 7.27×10³, which matches the quoted V*). Then (2κ)^{14}B_S^{12} ≈ 0.5 at κ = 10⁻⁴, so the printed onset of row (a) would not bind on VS either; at κ = 10⁻² it is about 5×10²⁷. The adviser should confirm this before using it.

**Fix 4 (F3, Ne1, A2). cor:A2P4, original-coordinate threshold. Label change.**
- Label (704): "in the original coordinates, for a rate placed on K of the raw λ, b_K ≥ 2σ₀^{−1/r}·b_*(k, σ₀f̲)".
- l.742: name the coordinates of b_n. For a rate in the original coordinates the bound is 180·σ₀^{−1/r}/(σ₀f̲).
- l.1704: stay in unit-scale coordinates in the proof and give the conversion once, for cases (i) and (ii). l.1307: add the conversion of the rate next to "b_* in (L4a) is b_*(k, σ₀f̲)".

**Fix 5 (Ne2, A1; head's H1). cor:A2 label, row (b) cutoff. Label change.**
- l.384: replace "only when V* ≥ (4A)^{−r}/κ" by "always when V* ≥ (4A)^{−r}/κ, and only when V* ≥ {4A(1+C_bv)}^{−r}/κ". The row (c) cutoff is exact and stays. The conclusion "within a constant factor of the floor" stays.

**Fix 6 (Ne4). Stale sentence. Statement change.**
- l.832: replace "the concrete prior of the headline is P4" by "the concrete priors of the headline are P1 and P2 (prop:P12); P4 is in sec:notimpl as a prior that is not implemented". Point the "Reason" to the last item of the list.

**Fix 7 (A3). What (M) is needed for. Statement change. This corrects the wording of my R1 Fix 4.**
- The example, as I checked it: zero truth, median, d = n^{1/(2r+1)}; each error is uniform on [−1, 1], except with probability 1/(nd), when it is ±n². A and B hold with (L, f̲, f̄) = (1, ¼, ½). With no outlier n⁻¹Q_* ≤ ½; with one, n⁻¹Q_* ≥ n/2. So P(n⁻¹Q_* > H) ≈ 1/d for every fixed H, and (M) fails because n^{1/(2r)}/d → ∞. At the target λ* = n^{2r²/(2r+1)} (row (a), fixed-rate P4, H = 1), ne_o² = d and thm:AL gives the tail C/d + 1/d.
- Lines 100, 521, 915, 1317: write, in substance, "The tail C/(ne_o²) is proved under (M). At a target with ne_o² below the order n^{1/(2r)} the proof needs only P(n⁻¹Q_* > H) = O(1/(ne_o²)), which can hold when (M) fails. Among uniform power moments the order 1 + 1/(2r) is sharp for the floor-order tail C/n^{1/(2r)} (prop:sharp(a))."
- l.469: "The tail Cn^{−1/(2r)} is proved under (M)" in place of "needs (M)". Line 590 is already correct.

**Fix 8 (A4). The calibration is a lower threshold. Statement change.**
- Lines 96, 127, 150, 388, 995, 1060, 1094: replace "at a fixed σ₀ of about 0.3 to 0.5" by "at a fixed σ₀ above an indicative threshold: about 0.32 (Gaussian design) and 0.46 (mixed-normal design) at the median". Delete "only" at 995.
- Keep the window condition of row (b) separate, as now. The conclusion of HQ ruling 3 stays. The phrase may be HQ's own; the head should tell HQ of the change.

**Fix 9 (A5). The unfloored candidates at a fixed scale. Statement change.**
- l.1037: replace "with σ sampled or fixed, no result of this note covers them" by the split:
  - σ sampled, the paper's noise: nothing is proved for the four (O2(iv)).
  - σ fixed at a sufficiently large σ₀: the paper's noise has a uniform exponential moment, so (em) holds there (prop:em(a)), and thm:V2p covers Gn and B0 on every row and Gg on the rows with h^r = n^{r−1/2} (lem:grow(a)). The scale is not certified, and it is not 0.15: prop:em(d) requires σ₀·f_i(θ*_i) > τ(1−τ). A fixed large scale is not the algorithm as run.
  - G: thm:V2p does not apply (L2 fails).
- Same paragraph: thm:V1 covers Gn, B0 and Gg (working-order rows). G fails L2; its exact-ALD result is prop:fg.
- tab:g1: row Gn, column "σ fixed" (993): add "Under (em): adaptive rates (thm:V2p; COND)", as row B0 has. Row Gg (996): add "Under (em): rate of Theorem 1 (thm:V2p on that row)".

**Fix 10 (A6). Gg has a lower bound under exact ALD. Statement change; one short proof if the bound is added.**
- Required: remove "no lower bound either" (996) and "this note has no lower bound for an unfloored prior of this kind" (1136), and the sentence that "No adaptation" is not proved, for the exact-ALD case.
- prop:knot applies as it stands to Gg with c ∈ (1, 2): by Chebyshev, G([h^r, 2h^r]) ≥ 1 − 9/a_n at c = 3/2.
- The general bound, as I verified it. Let h = n^{1−1/(2r)}, d = n/h, u² = c₀/h, and let the truth have V* ≤ V̄.
  - Denominator: lem:grow(a) gives L2 on the working row, so lem:evid gives Den ≥ e^{−C_E·d} off an event of probability C/d, for known or IG scale.
  - Numerator: under exact specification the expected numerator of the ball {Δ² ≤ u²} equals ∫G(dλ)ν_λ(ball) (as at l.2100).
  - λ > 2ρ_n: ν_λ(ball) ≤ V_r(2nu)^r, and G((2ρ_n, ∞)) ≤ e^{−a_n·ψ(2)} by lem:grow(b).
  - λ ≤ 2ρ_n = 2c·h^r: lem:contrast with U = 2c·h^r gives the factor exp{−c_r·n/(1 + (2c√c₀)^{1/(r−1/2)}·h)}. The blocks fit because h = o(n). Choose c₀ small so that the exponent is at least (C_E + 3)d.
  - Result: E Π(Δ² ≤ c₀/h | y) ≤ C/d + C·n^r·e^{−3d}. It needs only a_n/n^{1/(2r)} → ∞, and it holds at polynomial truths.
- Whether this enters as a new part of lem:grow with its proof, or the text only stops denying it, is the head's call. A new statement is reviewed in the next round. Under A and B nothing changes: the argument uses exact specification.

**Fix 11 (A7). Saturation is not proved. Statement change.**
- l.126: replace "there is no gain beyond the working order: the rate saturates at n^{−2r/(2r+1)} on W^{r,2}" by "the proved rate does not improve beyond n^{−2r/(2r+1)}, which is an upper bound uniform over W^{r,2}; no lower bound is proved, so saturation is not established".
- l.1346: "No gain is proved beyond order r". l.1367: "n^{−2r/(2r+1)} with no extra factor" in place of "exactly"; and "The proved gain stops at the order r of the penalty" in place of "The gain saturates".
- Optional: note that at polynomial truths the same proof gives n^{−p} for every p < 1.

---

## 3. Verified, no action required (advisory)

1. **Ne3.** At l.2296 write "when x ≤ {f̲²/(256(r+1))}·C_x·n^{1/(2r)}·log n (from the hypothesis on m₀x and m₀ ≥ 256(r+1)/f̲²)". My R1 advisory note 5 gave the short form that was applied.
2. **H2, H3.** No reviewer raised them. They stay with the head.
3. **Computation requests (none is needed for a ruling).** F1 asks for n_D, n_L and M₀ on the plan's cells with the paper's values of C_I, C_sb, c_F, c_op. Fix 3 would use B_S for VS. Both are hand arithmetic or need Felipe's OK through HQ.

---

## 4. Tally

| | Claims | IDs |
|---|---|---|
| **Substantiated** | **17** (11 distinct fixes) | F1, F2, F3, Ne1, Ne2, Ne4, Ne5, Ne6, A1, A2, A3, A4, A5, A6, A7, A8, A9 |
| **Nitpick** | **1** | Ne3 |
| **Already known** | **0** | — |

18 claims. None is fatal. No ruling overturns a displayed inequality of an in-scope item. The substantiated points are statements, labels and scope: six concern the framing of sec:g1g2, sec:pairing and the Summary (Fixes 1, 2, 3, 8, 9, 10), two the answers on necessity and on Meng's Q2 (Fixes 7, 11), and three are label or wording slips (Fixes 4, 5, 6).

## 5. Status of this round

R2 is not clean: 17 claims survive, so the cycle does not close and a fix pass and a further round are needed.
