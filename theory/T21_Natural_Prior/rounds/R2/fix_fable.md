# T21 R2 fix record: Fable (blind)

**Output.** `rounds/R2/fix_fable.tex` and `fix_fable.pdf` (32 pages; page 1 is the decision sheet). Base: a copy of `rounds/R1/merged.tex`. It applies the judge's fixes X1–X18 (`rounds/R1/rulings.md` §2) and states the H2 rulings as ruled (§4.4).

**Method.** Hand derivations only. No interpreter was run. Nothing is committed. I did not open `fix_astra.*` or `MERGE_NOTES.md`. pdflatex was run in a scratch folder (three passes, no undefined reference, no overfull box); only the PDF was copied here.

**Numbering.** No round-1 number moves. New statements are either the last part of an existing statement or carry the numbers R2.1–R2.3 (a separate counter). Every changed passage is marked in the text with its fix ("round 2, fix Xn").

Line numbers below are lines of `fix_fable.tex`. "l.N (R1)" in the last section refers to `merged.tex`.

## 1. One row per fix

| Fix | Lines changed | What changed | New statements added |
|---|---|---|---|
| **X1** | 70, 210, 212, 219, 226, 297, 474, 715, 759 | Chose the first option: `t_n = min{1, ·}`, applied everywhere a value of `t_n` is given. Def. 3 keeps `[0,1]`. Changed: Lemma 4(a) `min{1, C_H/d_n}`, Lemma 4(b) `min{1, 2J/d_n}`, its label `min{1, 2H_0/d_n}`, Prop. 11(b) `min{1, 4H̄²/(ε²n)}`; also the sheet row for (T), the label of Theorem II, Section 10 item 1 and row S11, which state the same sequences. One sentence added to the proof of Lemma 4: the minimum is free because a probability is at most 1. | none |
| **X2** | 569, 576, 678 | Chose the first option. Prop. 15 now defines `G_n` at every `n > r`: the log-uniform density for `n > max(r, κ²)` and `G_n = δ_{ℓ_n}` for `r < n ≤ κ²`. One sentence in its proof. In H2 Q1, "verbatim" now names this convention with the raw κ. | none (a convention) |
| **X3** | 295 | Theorem II: "The onset n_0 depends on the prior only through (κ, κ′, B_1, n_1, n_S), and on H only through n_S." | none |
| **X4** | 89, 618–622, 656 | Label of Prop. 17: the two kernels with their prefactors, `ϱ_n^{−a_n}λ^{m+a_n−1}e^{−Uλ}` on `(0, ϱ_n)` and `ϱ_n^{α}λ^{m−α−1}e^{−Uλ}` on `[ϱ_n, ∞)`, each weighted by its integral; Gamma draws for `m > α` and `U > 0`, a scalar draw otherwise; `U > 0` almost surely. "Scale-invariant" replaced by "log(λ/ϱ_n) is asymmetric Laplace with rates (a_n, α)". Chose the second option for α: D4 test (iv) is "yes once α has a default"; no number is proposed. Same verdict on sheet row 6 and in `tab:verif` row 6. | none |
| **X5** | 384–405, 437, 584, 588–592, 596–602, 604, 606, 708 | Chose option (a). Added the lower bound and the minimal onset. Section 6: "n_S(H) grows at least like exp(H/0.193)" replaced by the proved bound with ψ(½) = log 2 − ½. Prop. 16(b) is now two-sided. "The analysis level is free": the exponent ψ(x) log(en) is called a lower bound. G-L: "would not meet" is now supported by the two-sided bound (item 5) and the exact p_n (item 6), and is scoped to the floor ℓ_n. "b < ∞ for the Gamma with shape c_a n" (l.353 R1) is now `b(κ) = c_aψ(½)`, proved in R2.2(c). | **Lemma R2.1**; **Prop. 16(b)**, second sentence; **Prop. 16(f)** |
| **X6** | 659, 664 | `tab:verif` row 9: "FALSE under A/B at τ = ½". Note below the table: "2c < ℓ_n". | none |
| **X7** | 78, 782 | Sheet: "Upper tail (every τ; a lower bound on the posterior spread, not a necessity statement): EXISTING prop:B". Section 12: "τ ≠ ½: nothing is proved for the sub-floor results N1 to N3, Corollary 10 and Proposition 11; N4 holds at every τ". | none |
| **X8** | 460 | Cor. 10, last sentence: "…consistent uniformly over A/B ∩ (T)(H, 0) at τ = ½, σ_0 = 1, zero truth, with margin constants (1, ¼, ¼), then…". | none |
| **X9** | 96, 649–660, 664 | D4 verdict split. Sheet: tuning-free yes for rows 1–7 (row 6: test (iv) once α has a default); natural yes for rows 1–4, row 5 weak on test (vi), row 6 a non-standard family with a one-dimensional draw, row 7 a witness, not assessed. `tab:verif`: the column "D4 (revised)" is now two columns with the same verdicts. Row 8 (not on the menu): tuning-free yes, natural not assessed. | none |
| **X10** | 68, 103, 190, 193, 195, 197, 370, 715 | (a) Lemma 2(f) added, and put on the sheet as the condition that can be checked from the prior. (b) "need" and "names exactly that" replaced: the residual is what Step 5 leaves after bounding `(2/√x)^r` by one; keeping the factor (at most `κ′^{1/2}d_n^{−r/2}`) leaves slack of order `d_n^{−r/2}`; (2) is sufficient and not claimed minimal. Same wording in the Status paragraph ("weakest form") and in Section 10 item 1. (c) The margins and radius in D_0 are the unit-scale ones, so D_0 also depends on σ_0: stated on the sheet, in Section 3 and in Section 6. | **Lemma 2(f)** |
| **X11** | 78, 104, 266–274, 500, 502–523, 717, 781 | Relabelled: "a decay rate of the total mass p_n below a prescribed floor κn^{r−1/2} is necessary" is **FALSE**, with the two-point example and its floor-free variant. OPEN is kept only for mass at orders above log n and o(n^{r−1/2}), or for a converse quantified over the analysis floor. Changed on the sheet, in Remark 6 (last sentence), in the second bullet of "Sufficient and necessary", in Section 10 item 3 and in Section 12. The Status paragraph, which records what the merge took from the Astra proposal, has a parenthesis on the relabelling. | **Prop. R2.3** |
| **X12** | 96, 372–381, 407–423, 606, 658, 716 | `b = b(κ)`, the exponent at the analysis floor κ. Section 6(i) rewritten with the three cases at a named floor. "Covered only for H < b" and "there is no universal H" replaced by statements about that floor. `tab:verif` row 8: at the floor half the mean, Λ3S(H) for H < c_aψ(½); at the floor x times the mean, for H < c_aψ(x); the every-H coverage is claimed and proved, with constants depending on H (not form (ii)). A11 (optional) taken up in the D4 bullet: a fixed exponent meets the clauses of D4 that concern the exponent; the verdict for a prior is per specification. | **Prop. R2.2** |
| **X13** | 96, 204, 370, 437, 780 | H is defined everywhere by the exceedance probability of the realised average `n^{−1}Σρ_τ(y_i − θ*_i)/σ_0`. Def. 3 states that (T) does not bound the mean, with the one-line array of claim A5 as evidence, and that H may equal the bound for bounded errors. Section 6 compares H with a mean only for laws with `Q_*/n → μ/σ_0` in probability. Section 12: a σ_0 that is too small raises H; a larger σ_0 lowers it. | the A5 example in Def. 3 (one line, derived there) |
| **X14** | 266–274 | Remark 6 rewritten. `lem:under`(ii) is quoted as it is: a bound on `E[1_{Ω_u}∫_{Λ_u}G_n(dλ)N_λ(K_n)]`, `Λ_u = {λ ≥ ℓ_n : K(λ) > Ax}`, empty at the headline target. Sharpness just below the floor is an open question. The constant-window lower bound now cites the denominator step of `eq:evcomp`, with the inequality written out. | the displayed evidence inequality (EXISTING step, written out) |
| **X15** | 566, 678 | Provenance sentence replaced by the judge's text, in the label of Prop. 14 and in H2 Q1: "T-11 displays no mass bound for P4 on [ℓ_n, κ′n^{r−1/2}]. cor:A2P4 treats the faster rows. rem:kappaV treats P4 at the target 4ℓ_n, only for κV* > ¼ and under the hypotheses of cor:A2L." | none |
| **X16** | 699 | "still far above e^{−B_1 d_n} for large n" replaced by the exact mass `(q−1)ℓ_n/(β + qℓ_n)` and the onsets at B_1 = 1, k = 2, κ = 10⁻⁴, q = 4: n_1 below 40 for β = 1, between 150 and 200 for β = 1000, with the supporting numbers. "About 3ℓ_n/β" is removed (A14). | none |
| **X17** | 542, 762–767, 771 | Five rows S15–S19 added to `tab:sp`, each with its proposer: exact P2 default mass (Astra); "the analysis level is free" (Fable); `tab:verif` row 8 and the row-9 note (merge); the `prop:C`(c) laws leave every (T)(H, t) under Λ3S^∞ (both); the draws for items 4 and 6 (Fable). The exact P2 default mass is tagged NEW in the label of Prop. 12. | none |
| **X18** | 674, 679–683 | H2 Q1. "That device is lost" replaced: convexity in t = 1/σ survives once t^m is absorbed into the scale weight (the one-line computation is written out); scale localization and the common denominator need a new proof. The ψ option stays OPEN; the passage is marked as an unchecked sketch with no label. The hypotheses of `cor:A1L` are listed in full: A/B, V* ≤ V̄, fixed positive IG parameters, independence, L1 and L3 on raw λ, the window. | the convexity sketch (unchecked, no label) |

## 2. New statements, in full reference, with labels

All are **fix-introduced**. Proofs are in the document.

1. **Lemma 2(f)** (X10(a); l.190, proof l.193). If `(−log p_n − Hn)/d_n → ∞` (with −log 0 = ∞), then Λ3S(H) holds with C_R = 1/e. The hypothesis of (c) implies it. It contains H and no other constant of the class. **NEW, PROVED, pre-review.**
2. **Lemma R2.1** (X5(a); l.384–405). For `Y ~ Gamma(a, 1)`, `a ≥ 4`: `c_Γ a^{−1/2} e^{−aψ(½)} ≤ P(Y ≤ a/2) ≤ e^{−aψ(½)}`, with `c_Γ = √(2/π)·e^{−2−1/48} ≈ 0.1058`. Consequence for a Gamma prior with shape a_n and mean 2ℓ_n: `ψ(½)a_n ≤ −log p_n ≤ ψ(½)a_n + ½ log a_n + log(1/c_Γ)`. **NEW, PROVED, pre-review** (upper bound EXISTING, `lem:grow`(b)).
3. **Prop. 16(b), second sentence, and Prop. 16(f)** (X5(a); l.584, l.588–592, proof l.596–602). (b): for item 5, `−log p_n = ψ(½) n log(en) + O(log n)`. (f): for a fixed C_R, the minimal onset of Λ3S(H) at the floor ℓ_n satisfies `n_S^min(H) ≥ exp{(H − c_1)/ψ(½) − 1}`, `c_1 = 1/e + ⅓ log⁺(C_R/c_Γ)`. It bounds the onset of the hypothesis, not the behaviour of the posterior. **NEW, PROVED, pre-review.**
4. **Prop. R2.2** (X12; l.407–423). At a named floor κ, with `b(κ) = liminf(−log p_n)/n`: (a) Λ3S(H) holds for H < b(κ) and fails for H > b(κ); (b) at H = b(κ) either: `p_n = e^{−bn−√n}` passes and `p_n = e^{−bn}` fails (two-point priors); (c) the Gamma prior with shape c_a n has `b(κ_x) ≥ c_aψ(x)` at the floor x times the mean, `b(κ) = c_aψ(½)` exactly at half the mean, and is covered at every H < ∞ by Theorem II(i) at a floor that depends on H, with constants that depend on H (not form (ii)). **NEW, PROVED, pre-review.**
5. **Prop. R2.3** (X11; l.502–523). (a) `G_n = ½δ_{ℓ_n/2} + ½δ_{ℓ_n}` has p_n = ½ for every n and the headline rate uniformly over A/B (Theorem I at floor constant κ/2, κ′ = κ, B_1 = 0). (b) With weight `e^{−n²}` on a fixed exponential law the prior has no floor, p_n → ½, and Theorem II(ii) applies at floor constant κ/2. So the claim "a decay rate of p_n below a prescribed floor is necessary" is **FALSE**. The examples are **NEW, PROVED, pre-review**.
6. **Def. 3, the A5 example** (X13; l.204). An array with margins (1, ¼, ¼) that satisfies (T)(1, n^{−2}) and has mean average check loss at least n²/2. One line, derived in place. No label of its own; it supports "(T) does not bound the mean".
7. **Remark 6, displayed inequality** (X14; l.266–274). `∫_{[c,2c]} G_n(dλ)N_λ(ℝⁿ) ≥ G_n([c,2c])·exp{(1 − 2^{r+2}c)Q_* − (C(c,r) − log 2)n}` at the median, unit scale, zero truth: the denominator step of T-11's `eq:evcomp` at θ̃ = y, written out. EXISTING step.
8. **H2 Q1, the convexity sketch** (X18; l.679–683). Marked in the text as an unchecked sketch with no label. The ψ = σλ option stays **OPEN**.

## 3. Changes that no single fix names

| Lines | Change | Why |
|---|---|---|
| 98, 666, 668, 685, 693, 701–702, 779 | The H2 section and the sheet's H2 paragraph state the judge's Q1, Q5 and Q3 rulings as ruled (rulings §4.4). Each ruling is a last bullet "Ruling (round-1 judge, Qn)". "The judge fixes it" is removed; the section title now names the rulings. | Required by FIX_TASK, item 1. |
| 12–15 | Two theorem environments with the counter R2.n. | So that no round-1 number moves. |
| 54, 101 | Header line identifies this copy; a three-sentence "Round 2" note before "Status and method". | Identification only. |
| 53, 56, 58, 60 | Decision sheet layout: margins 0.5in / top 0.3in / bottom 0.4in, body text at `\footnotesize`, two negative vertical spaces around the heading. | The fixes add text to the sheet. With the round-1 layout it ran nine lines onto page 2. No content was cut for this. |
| 649 | `tab:verif` column widths. | The D4 column is split in two (X9). |

Nothing else differs from `merged.tex`. No label was upgraded. The round-1 status words ("pre-review", "two of its seven steps have no second derivation yet", "single-proposer") are left as they were.

## 4. Choices where the judge gave two options

- **X1:** `min{1, ·}`, not `[0, ∞)`. It matches the tracker row for (M) ⇒ (T) and l.197 (R1).
- **X2:** `G_n = δ_{ℓ_n}` at early indices, not the restriction κ² < r + 1. It matches Step 0's convention for `G_n^+`.
- **X4:** "yes once α has a default". I propose no number for α.
- **X5:** option (a), the two-sided bound.

## 5. Points for the merger and the council

- **X16, one digit.** At n = 150 the exact mass is 82.67/1110.23 = 0.0745. I print 0.074. The rulings (F6 row) print 0.075. The onset "between 150 and 200" does not depend on it.
- **X16, β = 1.** I added the check that supports "below 40": at n = 16 the mass is 0.218 against e^{−d_n} = 0.204.
- **X5, constant.** `c_Γ` is named so because Prop. 16(e) already uses `c_0`.
- **X5 and X12 interact.** The lower bound on the onset, and "item 5 would not meet" in G-L, are statements at the floor ℓ_n. At a lower analysis level the Chernoff exponent is larger. The text says so in both places.
- **X12, R2.2(a).** Λ3S(H) contains D_0, which depends on (κ′, B_1). Part (a) holds for every value of these constants and says so.
- **X13.** The statement "(T) does not bound the mean" needed evidence, so the A5 array is in Def. 3. If the merger prefers the statement alone, the example can go without touching anything else.
- **X11, scope.** R2.3 concerns the contraction of the trend. Theorem II(a) is about the posterior mass below the floor the analysis uses and is not contradicted. The label says this.

## 6. Text for `unification.md` (not edited: I may write only my three files)

- **§1 row 1 (X10, X1).** Replace "The hypothesis is the residual both proofs use" by: "The hypothesis is the residual both proofs reach after bounding (2/√x)^r by one. It is sufficient and is not claimed minimal (slack of order d_n^{−r/2}). D₀ uses the unit-scale margins and radius, so it also depends on σ₀. Class-free form: (−log p_n − Hn)/d_n → ∞ gives Λ3S(H) with C_R = 1/e and is implied by the (H+η) form (Lemma 2(f))." Replace "Astra's class is the case t_n = C_T/d_n" by "t_n = min{1, C_T/d_n}".
- **§1 row 2 (X12).** Replace "It is covered only for H < b, so its guarantee is conditional on the class: COND on H < b" by: "With b(κ) the exponent at the analysis floor κ: Λ3S(H) holds for H < b(κ), fails for H > b(κ), and H = b(κ) can go either way. At a named floor the guarantee is COND on H < b(κ). The exponent depends on the floor; the Gamma with shape c_a n is covered at every finite H with H-dependent constants (Prop. R2.2)."
- **§1 row 3 (X11).** Replace "Total sub-floor mass on A/B ∩ (T): a matching exponent is OPEN (Astra's label)" by: "Total mass below a prescribed floor: 'a decay rate is necessary' is FALSE (Prop. R2.3). OPEN only for mass at orders above log n and o(n^{r−1/2}), or for a converse quantified over the analysis floor."
- **§2 Q1 (X18).** Replace "the convexity-in-1/σ step is lost" by: "convexity in 1/σ survives once t^m is absorbed into the scale weight (unchecked sketch); scale localization and the common denominator need a new proof." Add the full hypotheses of cor:A1L (A/B, V* ≤ V̄, fixed positive IG parameters). Add the ruling: raw λ independent of σ.
- **§2 Q5.** Add the ruling: κ = 10⁻⁴ on raw λ is the product default; with σ learned a type-1 gap on two conditions, not "D4-compliant".
- **§2 Q3 (X16).** After "the exact mass is (q−1)ℓ_n/(β + qℓ_n)" add: "At B₁ = 1, k = 2, κ = 10⁻⁴, q = 4 the onset n₁ of Λ1 is below 40 for β = 1 and between 150 and 200 for β = 1000." Add the ruling: (1, 1, 1000) on raw λ.
- **§3 (X1).** Lemma 4(b): "t_n = min{1, 2J/d_n}".
- **§4 (X17).** Add S15–S19 as in `tab:sp`.
