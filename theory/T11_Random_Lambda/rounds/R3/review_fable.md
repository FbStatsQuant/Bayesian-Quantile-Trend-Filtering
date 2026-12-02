# T-11 round R3 · Reviewer 1 (Fable)

Reviewed: `rounds/R3/base/WRITEUP_52474ba.tex` (frozen copy). Line numbers refer to that file.
Read first: `R3_TASK.md`, `REVIEWER_BRIEF.md`, `rounds/R2/rulings.md`, my own R2 review. Under `rounds/` I opened nothing else.
No interpreter was run (no R, no Python). All numbers are hand arithmetic.
No proof in scope uses a lemma of Madrid Padilla and Chatterjee (2022).

**Result in one paragraph.** I found no mathematical error. The new `lem:grow`(c) holds as displayed, and its proof is complete. The onset arithmetic of Fix 1 and the Sobolev radius of VS check, with one slip in a secondary figure (claim 3). Ten of the eleven R2 fixes resolve their points; Fix 11 is not carried to two places (claim 1), and its new sentence on polynomial truths is stated more broadly than the remark it cites (claim 2). I file 3 claims: 0 fatal, 0 major, 3 minor. None touches a proof, a displayed statement or the kind of a label.

**How I found the changed text.** A line-number-only `git diff --no-index` of the R2 base against the R3 base, as the task allows, and the document's "after R2" marks. For six changed lines without a mark I looked at a word-level diff of those lines only. Every changed line was read.

---

## Part 1. New or changed since R2

"OK" means I re-derived the statement with the displayed constants.

| Item (lines) | What I checked | Result |
|---|---|---|
| `lem:grow`(c) (966–970; proof 980–1006) | *Denominator.* A truth with V* ≤ V̄ is on the discrete row, h = n^{1−1/(2r)}. Part (a) gives the window [(c/2)h^r, 2ch^r] mass ≥ ½, so L2 holds there with B = 1. `lem:evid`(a)/(b) applies (its hypotheses: L1, L2 on that row, E ℓ_i(z) ≤ C₁z², true for exact ALD; `lem:mass`, discrete row; `lem:trans` for h ∈ [√n, n]). C_E does not depend on c₀. *Numerator.* E R_y(θ, σ) = 1 under exact ALD, so by Tonelli E Num = ∫G(dλ)ν_λ(𝓑₀). λ > 2ρ_n: ν_λ(𝓑₀) ≤ V_r(2n)^r (last claim of `lem:contrast`, u ≤ 1) and G((2ρ_n, ∞)) ≤ e^{−a_n(1−log 2)}, with a_n/d → ∞. λ ≤ 2ρ_n: `lem:contrast` at centre θ*, U = 2ch^r; (uU)^{1/(r−1/2)} = γ₀h; block length ≤ C″h + 1 with C″ free of c₀ (as c₀ ≤ 1), so (r+1)l ≤ n/2 for large n; exponent c_r·n/(1 + γ₀h) ≥ (c_r/(2γ₀))d once γ₀h ≥ 1; the choice of c₀ is the displayed one. *Conclusion.* E Π(𝓑₀ ∣ y) ≤ C/d + 2V_r(2n)^r e^{−3d}. Uniform over V* ≤ V̄; polynomials included. Constants depend on (r, τ, σ_*, a_σ, b_σ, c, V̄); n₀ also on the sequence (a_n). | OK. The label and its scope note (exact ALD only) are honest. |
| `lem:grow` label (1012), `prop:knot` at c = 3/2 | [h^r, 2h^r] = ρ_n ± ρ_n/3; Chebyshev gives 1 − 9/a_n. | OK |
| Onset of the headline (1140–1178; 89, 363, 431, 136) | See the arithmetic table below. | OK, except one figure (claim 3) |
| B_S for VS (1130–1134, 1104) | f‴(u) = 64g‴(x); ‖f‴‖₂² = 1024∫g‴². φ‴ = (12a²x − 8a³x³)φ = −(2a)^{3/2}(t³ − 3t)e^{−t²/2}. ∫(t³ − 3t)²e^{−t²}dt = (15/8)√π. (15/8)√π·60^{5/2} = 9.27·10⁴. The cross term vanishes by parity. ∫g‴² = 3.71·10⁵; ‖f‴‖₂² = 3.80·10⁸; B_S = 1.95·10⁴. The check ‖f‴‖₁ = 16·{8a(1 + 4e^{−3/2}) + 2.2} ≈ 7.3·10³ (the first term is exact; antiderivative −(t² − 1)e^{−t²/2}). (2κ)^{14}B_S^{12} ≈ 0.49 at κ = 10⁻⁴ and ≈ 4.9·10²⁷ at κ = 10⁻². | OK |
| `cor:A2P4`, conversion (706, 744, 1407, 1812, 175) | K(σ₀λ) = σ₀^{−1/r}K(λ); a Gamma(s_K, b_raw) law on the raw K has unit-scale rate σ₀^{1/r}b_raw; the truncation maps to the unit-scale floor; thresholds b_raw ≥ 2σ₀^{−1/r}b_*(k, σ₀f̲) and 1 ≤ σ₀^{1/r}b_raw ≤ log n. The proof is now in one coordinate system and applies `rem:relaxed` at unit scale. | OK |
| `cor:A2`, row (b) cutoff (384) | V*^{1/r}n^{1/(2r)} ≤ ne_o² ≤ (1 + C_bv)V*^{1/r}n^{1/(2r)}, so "always when V* ≥ (4A)^{−r}/κ, only when V* ≥ {4A(1 + C_bv)}^{−r}/κ". Row (c) exact. | OK |
| (M) wording and the example (100, 469, 521, 917, 1417) | The example: density (1 − 1/(nd))/2 on [−1, 1], so A and B hold with (1, ¼, ½); without an outlier n⁻¹Q_* ≤ ½, with one ≥ n/2; exceedance probability 1 − (1 − 1/(nd))^n ~ 1/d; (M) fails since n^{1/(2r)}/d → ∞. The zero truth is in row (a); λ* = n^{2r²/(2r+1)} gives ne_o² = d; `thm:AL` gives C/d + (1 + o(1))/d. | OK |
| One-sided calibration (96, 127, 150, 388, 1030, 1101, 1180, 1251, 1379, 1476) | No "0.3 to 0.5" remains. "Only" is gone from Table `tab:g1`. | OK |
| Unfloored candidates at a fixed scale (1072–1078; 1028, 1031) | The three noise families have a uniform exponential moment, so `prop:em`(a) gives (em) at every large σ₀; `thm:V2p` then covers Gn and B0 on every row and Gg on the rows with h^r = n^{r−1/2}; G fails L2. `prop:em`(d) at the Gaussian median: σ₀ > ¼√(2π)·s_max = 0.313. | OK |
| Saturation and the polynomial remark (126, 615, 1446, 1467, 806, 1492) | The remark: with Dθ* = 0, (approx) is zero; `lem:trans` covers h ∈ [√n, n] with w = 0; the beta-prime window cost is O(log n) = o(n^{1−p}); Step 3(iii) needs e ≥ n^{−1/2}, true for p < 1. I re-read Steps 1 to 3 and the start of Step 4 of the proof of `thm:V1` for the places where the row enters and found no other; for Steps 5 to 7 I rely on my R1 reading, in which the row enters through h, d and (approx) only. The case p < ½ by inclusion of tail events. | I found nothing against the remark as scoped (beta-prime prior, fixed p < 1). I did not re-derive it in full, and it carries no label. See claims 1 and 2 for where the rest of the text departs from it. |
| Table `tab:pairing` and the paragraph below (1184–1226); Section `sec:stored` (1519–1527) | Column is "Asymptotic benchmark (slope of the proved bound)". Every slope status is "pending". Each empirical item is marked quoted and directional. I checked every quoted number against the plan's log (`ENG_THEORY_PLAN.md`, Section E, entries of 2026-12-03): the first pilot (64 cells; DET at c = 1: 0.13 to 0.19, flat, against 0.0006 to 0.019); F.3 (σ̃ 0.117 to 0.118); the DET-oracle arm (the four pairs of means, "30 to 130 times", the paired readings, coverage 0.87 to 0.91 against 0.95); the λ-against-n study (both rows of λ̃, ESS ≥ 386); the suite (job 3038003, 12:00Z) and the gate (job 3038016). All agree. I recomputed the eight ratios of Section `sec:stored` (2.91, 2.64, 2.28, 0.99; 0.74, 0.84, 0.93, 0.83) and the cap range (2.5·10⁵ to 2·10⁶). | OK |

**The onset arithmetic** (k = 2; unit-scale floor constant σ₀κ).

| Figure in the text | My value | Agrees? |
|---|---|---|
| `lem:den`, quadratic shift, V-a′: 2.7·10⁵ | 4/(1.5·10⁻⁵) = 2.67·10⁵ | yes |
| `lem:den`, K ≤ 1, V-a′: 1.05·10¹⁰·C_sb^{5/4} | 8^{7/4}(1.5·10⁻⁵)^{−7/4} = 38.1 × 2.77·10⁸ | yes |
| `lem:local`(a), V-a′: 2.5·10⁹ | n^{13/14}/(log n)² ≥ 1.12·10⁶ first holds near 2.5·10⁹ | yes |
| The same at σ₀κ = 10⁻⁴, 1.5·10⁻³, 0.15: 2.5·10⁸, 9·10⁶, 2.4·10⁴ | the same | yes |
| V-b at c = 1/V*: σ₀c = 2.1·10⁻⁵ (VS), 9.6·10⁻⁴ (S); 2·10⁹, 2·10⁷ | 2.06·10⁻⁵, 9.5·10⁻⁴; ≈ 1.7·10⁹, ≈ 1.6·10⁷ | yes |
| `cor:A1L`: 10¹⁶ | ≈ 8·10¹⁵ at s₋κ = 3.7·10⁻¹¹; ≈ 2·10¹⁶ at 1.6·10⁻¹¹ | yes |
| Ranking: 0.24, and C_sb ≤ about 150 | 2.5·10⁹/1.05·10¹⁰ = 0.238; 250^{1/1.1} = 151 | yes |
| Refined second threshold of `lem:den`: 10⁷·C_sb^{1.1} (the judge's) | (6.96·C_sb)^{12/11}(1.5·10⁻⁵)^{−14/11} = 1.1·10⁷·C_sb^{1.09} | yes |
| Refined first threshold of `lem:den`: "about 2·10⁴" | 9.7·10³ | **no** (claim 3) |
| Radius: M ≥ 7·10⁴; 2·10⁶·n^{−5/6}; below 1 for n ≳ 3·10⁷ | the same | yes |

## Part 2. The R2 fixes

| Fix | Resolved? |
|---|---|
| 1 (onset of the headline) | Yes. Full statement in Section `sec:vss`; one sentence each in the Summary (89, 136), the label of `prop:P12` (363), (D2) (431); the P4 item reworded (744); Table `tab:pairing` rows 1 to 3. One secondary figure is off (claim 3). |
| 2 (benchmark column, sequencing) | Yes |
| 3 (VS in the Sobolev class) | Yes |
| 4 (`cor:A2P4` conversion) | Yes |
| 5 (`cor:A2` row (b) cutoff) | Yes |
| 6 (stale sentence) | Yes (834) |
| 7 ((M) wording) | Yes. No "needs (M)" remains. |
| 8 (one-sided calibration) | Yes |
| 9 (unfloored candidates) | Yes |
| 10 (lower bound for Gg) | Yes, as the new `lem:grow`(c), which I verified in full |
| 11 (saturation) | **Not fully.** Carried out at 126, 1446, 1467, 806, 1492. Two places keep "exactly" (claim 1). |

Ne3 (2404), H2 (885) and H3 (98, 424, 1056) are applied as described.

## Part 3. The core results

No displayed statement of `thm:A`, `cor:A1`, `prop:P12`, `cor:A1L`, `thm:AL`, `cor:A2L`, `thm:V1`, `prop:B`, `prop:B1`, `prop:C`, `prop:D`, `prop:fg` or `prop:tlg` changed, and no line of their proofs changed except the clause at 2404 (Ne3), which is correct. The only proof with changed text is that of `cor:A2P4` (1812), checked in Part 1.

---

## Part 4. Claims

### Claim 1. Fix 11 is not carried to two places: "exactly" remains

- **Location.** Section `sec:tradeoffs`, table "Floor versus no floor", row "Smoother truths" (1394): "n^{−2r/(2r+1)} on W^{r,2}, exactly (under ALD)". Section `sec:padilla`, closing sentence (1494): "Padilla's exponent on a smaller class; the latter exactly under exact ALD without a floor".
- **Claim.** These are the wording that R2 Fix 11 (ruling A7) replaced. `thm:V1` gives an upper bound on W^{r,2} and no lower bound, so "exactly" is not supported. The text removed the word for this reason at 1467 ("this is an upper bound"), at 806, and at 1492 ("so this is not a statement that the rate is exact"). Line 1494 is two lines after 1492 and says the opposite.
- **Evidence.** The two lines quoted, against 615, 1467 and 1492.
- **Severity.** Minor.
- **Suggested fix.** 1394: "n^{−2r/(2r+1)} on W^{r,2}, with no extra factor (an upper bound; under ALD)". 1494: "the latter with no extra factor, as an upper bound, under exact ALD without a floor".

### Claim 2. The sentence on polynomial truths is stated for every prior with L1 and L2, and as a result; the remark it cites is for the beta-prime prior and is not written out

- **Location.** Summary, "Meng's story", second item (126): "At a polynomial truth the same proof gives more: n^{−p} for every p < 1 (the remark after Theorem V1)". Section `sec:answers`, Q2 (1467): "Without a floor, under exact ALD, a polynomial truth already gets n^{−p} for every p < 1".
- **Claim.** The item at 126 is headed "Exact ALD, no floor, any prior with L1 and L2, the beta-prime included", and the sentence at 1467 names no prior. The remark (615) says: "The remark is for the beta-prime prior; it is not claimed for every prior that meets L2 only on the rows of Table rates", and "it is not written out as a theorem here" and "carries no label". For a prior that has window mass only at the scales of Table `tab:rates`, the proof of `thm:V1` gives a polynomial truth the Sobolev row and nothing faster, because the rate n^{−p} needs window mass e^{−o(n^{1−p})} at the scale h^r = n^{pr}. So the two sentences say more than the remark, in the answer to Q2.
- **Evidence.** Lines 126 and 1467 against 615.
- **Severity.** Minor.
- **Suggested fix.** In both places: "For the beta-prime prior, at a polynomial truth, the same proof gives n^{−p} for every p < 1 (the remark after Theorem V1; a pointer to the proof, not written out and without a label)". The same holds for any prior with window mass e^{−o(n/h)} at every scale h = n^p; the text may say so or not.

### Claim 3. One figure of the onset paragraph is off by a factor of about two

- **Location.** Section `sec:vss`, paragraph on the onset (1155): "With the ε of the floor-order target the first becomes about 2×10⁴ (my arithmetic)".
- **Claim.** The refined first threshold of `lem:den` is about 1·10⁴, not 2·10⁴. The value 2.09·10⁴ is the right side of the condition on n^{13/12}, before the power 12/13 is taken.
- **Evidence.** The condition is n^{r−2} ≤ λε/4 at λ = ℓ_n = σ₀κ·n^{5/2}, with ε = 2e_o and e_o² ≥ (λ*)^{−1/r} = (σ₀κ′·n^{5/2})^{−1/3}. At κ′ = κ this reads n^{13/12} ≥ 2(σ₀κ)^{−5/6}. With σ₀κ = 1.5·10⁻⁵: 2(σ₀κ)^{−5/6} = 2.09·10⁴, and n ≥ (2.09·10⁴)^{12/13} = 9.7·10³. The R2 ruling (Fix 1) has "n ≳ 10⁴". The sentence "Both stay above the plan's grid" stays true (9.7·10³ against 4000), and the localization entries, which carry the conclusion, are unaffected.
- **Severity.** Minor. No conclusion changes.
- **Suggested fix.** "the first becomes about 10⁴ (at κ′ = κ)".

---

## Part 5. Notes that are not claims

I do not file these. Each is a wording point with no effect on a statement, a label or a conclusion.

1. Line 1155: "is the largest entry of the table" compares the three fixed-scale entries. The table's fourth entry (`cor:A1L`, 10¹⁶) is larger. "The largest of the fixed-scale entries" would be exact.
2. Line 1519: "The cap is an asymptotic constraint". The bound E(λ ∣ y) ≤ (a₀ + n − r)/b₀ holds at every n, as the label of `prop:cap` says. What is asymptotic is its consequence for the growth exponent. The next sentence says this correctly.
3. Line 1216: the reading of the flat loss of DET at c = 1 through the constant of `cor:A1` is attributed to the log, as it should be. The constant of an upper bound does not by itself explain a large loss; one clause to that effect would keep the paragraph consistent with the sentence above the table.

## Part 6. The questions of the task

- **Labels.** Honest. `lem:grow`(c) is marked as new and not yet through a blind round. No heuristic is labelled PROVED; the polynomial remark carries no label (claim 2 is about two sentences that cite it).
- **Framing.** No finite-n prediction is drawn from an asymptotic bound in the Summary, the claim table, Section `sec:g1g2` or Section `sec:pairing`. Every slope status is pending. Every empirical item is quoted, marked directional, and agrees with the plan's log.
- **"Oracle-free".** Not used as a description of a result. The onset in κ is now stated wherever the plan's constants appear.
- **Meng's questions.** "Partly true" is correctly argued. The answer to Q2 no longer asserts saturation, except through the two leftovers of claim 1.

## Verdict

1. No mathematical error found: `lem:grow`(c) holds as displayed with a complete proof, the onset arithmetic and B_S(VS) check, and no core statement or proof changed.
2. Three minor wording points remain: two leftovers of "exactly" (claim 1), the scope of the polynomial-truth sentence (claim 2), and one figure of the onset paragraph (claim 3).
3. Recommendation: accept the mathematics; make the three small corrections.

**Claims filed: 3 — fatal 0, major 0, minor 3.**
