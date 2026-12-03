# T21 Round 2 — judge rulings (fix round)

**Judge:** independent (OWNER_RULES T23). I wrote none of the documents or reviews below.
**Ruled on:** `rounds/R2/merged.tex` (781 lines, 31 pp) with `rounds/R2/unification.md`, at commit 467d905, against the three council files (`council_fable.md`, `council_astra.md`, `council_neon.md`). The council reviewed commit 436d109; `git diff 436d109 467d905` is empty for `merged.tex` and `unification.md`, so the object is the same.
**Checked against:** `rounds/R1/rulings.md` §2 (X1–X18) and §4.4; the frozen T-11 text (`git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`, cited as W:line); `hq/T21_menu/PLAN_FINAL.md` (D3, D4 with the learned-σ clause, D8); `MERGE_NOTES.md`; `sweep.md`.
**Scope (JUDGE_BRIEF, "Round 2 onward").** I rule only on council claims, and only on whether the fixes resolve X1–X18. I add no claim of my own.
**Method.** Each fix and each fix-introduced statement was re-read and re-derived by hand from the cited lines. No interpreter was run. Nothing was committed. Line numbers "l.N" are lines of `rounds/R2/merged.tex`.

**Result in one paragraph.** The council filed one claim: Astra A1, minor, fix-introduced, on one sentence of the label of Proposition R2.3 (l.511). It holds. Fable and Neon filed no claim. Seventeen fixes are resolved. X11 is resolved in substance (the relabel to FALSE and both counterexamples are correct and are in all five ruled places); one sentence of its new scope note misdescribes N3 and must be corrected. No fix-introduced statement has a mathematical error. No R2 change touches a displayed inequality of Theorem I, Theorem II or Lemma 5, or a menu mass.

---

## 1. Rulings on council claims

| ID | Ruling | One-line reason |
|---|---|---|
| Astra A1 (X11, l.511; fix-introduced) | **SUBSTANTIATED** (minor) | l.511 lists N3 among "the necessity results at constant windows". N3 is T-11 `prop:C`(c) (W:543): its window is [c_n, 2c_n] with ⌈2^{r+3}c_n⌉ ≤ ½log_4 n, which allows c_n up to a_r log n, and its consequence is G_n((0, a_r log n]) = 0 for all large n. So N3 is not a constant-window result. The words "are not affected" are true, and both proofs of Prop. R2.3 stand. The sentence is new in R2 and lies inside the inserted range 490–511 (unification §4), so the claim is admissible. It is an inexact account of a frozen necessity result in a label; D3 and D8 require these to be exact, and round 1 ruled the same kind of defect SUBSTANTIATED (A6, F3, N3·A17). → R3-1 |
| Fable | no claim | All 18 RESOLVED. Its one wording note (l.386) and its two outside-scope lines are not claims; see Section 7. |
| Neon | no claim | All 18 RESOLVED. Its one outside-scope line is not a claim; see Section 7. |

**My check of A1.**
- *The frozen text.* W:543 states part (c) for a sequence c_n > 0 with ⌈2^{r+3}c_n⌉ ≤ ½log_4 n, "for instance c_n bounded, or c_n → 0, or c_n ≤ a_r log n". The proof (W:2248–2250) covers (0, a_r log n] by dyadic windows [c_n, 2c_n] with c_n ≤ ½a_r log n. A constant window is the special case c_n = c, which is what Cor. 10 uses.
- *Astra's example.* A prior with an atom at c_n = a_r log n and the rest of its mass at ℓ_n has every fixed window [c, 2c] empty for large n. At c_n = a_r log n, 2^{r+3}c_n = ¼log_4 n, so the constraint holds once log_4 n ≥ 4. N3 applies and rules out consistency uniform over the median A/B class with margins (1, ¼, ¼). No constant-window result (N1, N2, Cor. 10, Prop. 11) sees this prior.
- *Consistency with Prop. R2.3.* Example (a) has G_n((0, a_r log n]) = 0 for large n, so N3 does not apply to it. Example (b) has positive mass there, and N3 does apply; (b) claims contraction only over each class A/B ∩ (T)(H, t), not uniformly over A/B. Nothing in the proposition conflicts with N3.
- *Elsewhere in the fix.* l.488 (also changed by X11) already separates the two: "N3 concerns A/B, and the statements above concern mass at constants". The sheet (l.78) and l.435 state N3 correctly. Only l.511 is wrong.
- *Severity.* Minor, as Astra rates it. It changes no label, no statement and no proof.

---

## 2. X1–X18 status

"Council" gives the three reviewers' verdicts (Fable / Astra / Neon). "Judge" is my own check of the changed lines.

| Fix | Council | Judge | Status |
|---|---|---|---|
| X1 | R / R / R | l.199: t_n in [0, ∞), t_n → 0; one convention. C_H/d_n, 2J/d_n, 2H_0/d_n, 4H̄²/(ε²n) are admissible unclipped, and l.206 (min{1, C_T/d_n}) stays true. | **RESOLVED** |
| X2 | R / R / R | l.557, 564, 566, 666: G_n = δ_{ℓ_n} for r < n ≤ κ², the log-uniform density for n > max{r, κ²}, where n^r/ℓ_n = √n/κ > 1. Λ0 and Λ3H hold at every n > r. The draw and the `cor:A1L` use carry the branch. | **RESOLVED** |
| X3 | R / R / R | l.285 is the ruled sentence and agrees with n_0 of Step 6 (l.340). | **RESOLVED** |
| X4 | R / R / R | l.597: default α = 1. l.606–610: g_nλ^me^{−Uλ} gives k_− = ϱ^{−a_n}λ^{m+a_n−1}e^{−Uλ} and k_+ = ϱ^{α}λ^{m−α−1}e^{−Uλ}; weights I_±/(I_− + I_+); Gamma branch for m > α and U > 0, scalar draw otherwise; at U = 0, k_+ is integrable only for m < α. Sheet row 6 and `tab:verif` row 6 carry α = 1. | **RESOLVED** |
| X5 | R / R / R | Option (a). Lemma R2.1 re-derived (Section 3). l.425 uses ψ(½) and says the bound is on the onset of the hypothesis. l.594 is one-sided at x ≠ ½. l.689 rests on two-sided exponents. | **RESOLVED** |
| X6 | R / R / R | l.647: "FALSE under A/B at τ = ½". l.652: "2c < ℓ_n". | **RESOLVED** |
| X7 | R / R / R | l.78 and l.763 as ruled; `prop:B` (W:527–534) is a spread lower bound at every τ. | **RESOLVED** |
| X8 | R / R / R | l.448 is the ruled sentence. | **RESOLVED** |
| X9 | R / R / R | l.96, l.622, `tab:verif` l.637–648: D4 split into tuning-free and natural; rows 5–7 as ruled. | **RESOLVED** |
| X10 | R / R / R | (a) Lemma 2(f) at l.190, proof l.193, on the sheet at l.68. (b) l.196: "need" and "names exactly that" are gone; slack (2/√x)^r ≤ κ′^{1/2}d_n^{−r/2} from x ≥ 4κ′^{−1/r}d_n. (c) D_0 uses the unit-scale constants, hence σ_0 (l.68, 196, 360). | **RESOLVED** |
| X11 | R / **NR (A1)** / R | The relabel to FALSE is in all five ruled places (l.78, 264, 488, 698, 762) and in the Status paragraph (l.104). Both examples of Prop. R2.3 check (Section 3). OPEN is kept only for the two items the ruling names. The scope sentence at l.511 misfiles N3 (A1). | **RESOLVED in substance; one sentence at l.511 not resolved** → R3-1 |
| X12 | R / R / R | b(κ) at a named floor (l.362–366); three cases with witnesses (Prop. R2.2); "covered only for H < b" and "no universal H" are gone (I searched the file); row 8 gives both thresholds (l.646, 652). The every-H coverage is not claimed (§13, item 2), which the ruling allows. | **RESOLVED** |
| X13 | R / R / R | l.96, 203, 360, 425, 761: H is an exceedance level of the realised average; (T) does not bound the mean; a mean is compared only under concentration; too small a σ_0 raises H. | **RESOLVED** |
| X14 | R / R / R | l.264. I repeated the denominator step of W:2223–2228 at θ̃ = y, λ_a = c, λ_b = 2c: with ‖Dy‖_1 ≤ 2^{r+1}Q_*, the window evidence is at least g·exp{(1 − 2^{r+2}c)Q_* − Cn}, C depending only on (c, r). The account of `lem:under`(ii) matches W:1692 and W:1712–1714. | **RESOLVED** |
| X15 | R / R / R | l.554 and l.666 carry the ruled sentence; it agrees with `rem:kappaV` (W:393–400). | **RESOLVED** |
| X16 | R / R / R | l.681. Recomputed at k = 2, κ = 10⁻⁴, q = 4, B_1 = 1: n = 30, β = 1: 0.498 against 0.172. β = 1000: n = 150, 0.0745 against 0.0998; n = 200, 0.138 against 0.089. The mass increases and e^{−d_n} decreases, so the onsets are as stated. | **RESOLVED** |
| X17 | R / R / R | l.530 tags the exact P2 default mass NEW (W:352 displays only the bound). `tab:sp` rows E1–E5 at l.744–748 with the ruled proposers. | **RESOLVED** |
| X18 | R / R / R | l.662 has the full hypotheses of `cor:A1L` (W:454). l.667: "that device is lost" is gone; the replacement is marked "Sketch: unchecked, not claimed; the option stays OPEN". | **RESOLVED** |

**Count:** 17 RESOLVED. X11 resolved in substance, with one sentence outstanding.

The changed ranges of unification §4 match `git diff --no-index -U0` of R1 against R2 exactly; I ran the diff. No line outside them changed.

---

## 3. Fix-introduced statements: check status

Each was checked by all three council reviewers and repeated by me. Neon belongs to neither proposer's family, so every item has a check from outside its author's family.

| Statement | Lines | Council | Judge | Status |
|---|---|---|---|---|
| Lemma 2(f) | 190, 193 | correct ×3 | The quotient eventually exceeds D_0 + 1, which is (b). Under (c), −log p_n − Hn ≥ ηn and ηn/d_n → ∞. | **checked** |
| Lemma R2.1 and c_Γ | 374–396 | correct ×3 | y^{a−1}e^{−y} increases on (0, a−1] ⊃ [a/2−1, a/2]; Binet's bound; (a−1)log(1−2/a) ≥ −2(a−1)/(a−2) ≥ −3 for a ≥ 4; c_Γ = (2/√(2π))e^{1−1/48−3} = √(2/π)e^{−2−1/48}. | **checked** |
| Prop. 16(b), second sentence | 572, 584 | correct ×3 | a_n ≥ 3 log(3e) ≈ 6.3 > 4 at every n > r. | **checked** |
| Prop. 16(f) and c_1 | 576–580, 586–590 | correct ×3 | At n = n_S^min: Hn − log C_R ≤ −log p_n. With R2.1, a_n ≤ n², log n ≤ n/e and n ≥ 3: H ≤ ψ(½)log(en) + c_1. The bound is free of D_0. | **checked** |
| b(κ) = c_aψ(½) for shape c_an | 366 | correct ×3 | From R2.1 once c_an ≥ 4. | **checked** |
| Prop. R2.2 | 398–410 | correct ×3 | (a) is Lemma 2(c),(d). (b): window mass 1 − p_n ≥ ½ ≥ e^{−d_n}; (log 2 + √n)/d_n → ∞ for r ≥ 2; residual ½e^{D_0d_n} ≥ ½ against C_R/d_n → 0. | **checked** |
| Prop. R2.3(a) | 494, 507 | correct ×3 | Theorem I at floor κ/2, κ′ = κ, B_1 = 0 (allowed, W:335). The atom at ℓ_n/2 is not below that floor. p_n = ½ at the prescribed floor. | **checked** |
| Prop. R2.3(b) | 498, 509 | correct ×3 | Mass below ℓ_n/2 is at most e^{−n²}; window mass ≥ 1 − e^{−n²} ≥ ½ ≥ e^{−(log 2)d_n}; Theorem II(ii) with C_R = 1. | **checked** |
| Scope note of Prop. R2.3 | 511 | A1 (Astra) | See Section 1. | **does not stand as written** → R3-1 |
| Early log-uniform branch and draw | 557, 564, 566, 666 | correct ×3 | See X2. | **checked** |
| Ramp-Pareto kernels, weights, α = 1 | 597, 606–610 | correct ×3 | See X4. | **checked** |
| H2 rulings and the D4 quotation | 98, 358, 521, 656, 668, 674–675, 683, 760 | correct ×3 | l.358 compared with PLAN_FINAL l.33–35: the three clauses are verbatim and the one omission is declared. Q1, Q5 (both conditions in full) and Q3 agree with R1 rulings §4.4. | **checked** |
| X18 sketch; §13 deferred list | 667, 768–780 | labels checked ×3 | Both are marked unreviewed and not claimed. No claimed statement rests on either. Their mathematics is not reviewed and is not part of this ruling. | **not claimed** |

---

## 4. Fixes required

One fix. Nothing else reopens.

| # | From | Where | Fix |
|---|---|---|---|
| **R3-1** | Astra A1 | l.511, label of Proposition R2.3, the one sentence beginning "The necessity results at constant windows" | Replace that sentence by: "The necessity results are not affected. N1, N2, Corollary~\ref{cor:N} and Proposition~\ref{prop:N} concern mass on a constant window. N3 is not a constant-window result: its window $[c_n,2c_n]$ may grow, up to $c_n\le a_r\log n$, and it still rules out $G_n((0,a_r\log n])>0$ infinitely often for a posterior that is consistent uniformly over the A/B class at $\tau=\frac12$ with margin constants $(1,\frac14,\frac14)$." |

Astra's suggested wording is also acceptable; the wording above is Astra's with the class of N3 named, as D3 asks. No other line needs to change: l.78, l.435 and l.488 already state N3 correctly.

If a round 3 is run, its scope is this sentence alone, and its council checks only this sentence. Whether one sentence warrants a full T23 round is for the Theory head and HQ; I rule only that the sentence must change.

---

## 5. Tracker updates

Only the rows that the R2 fixes change. Rows not listed stand as in R1 rulings §5.

### Assumptions

| id | Statement as ruled | Encoded? | Sufficient? | Label |
|---|---|---|---|---|
| Λ3S | **Residual form** Λ3S(H): p_n·exp{Hn + D_0d_n} ≤ C_R/d_n from n_S on, D_0 = B_1 + 4C_DC_1′. D_0 uses the unit-scale margins and radius, so it also depends on σ_0; the term is of lower order. **Class-free form** (Lemma 2(f), on the sheet): (−log p_n − Hn)/d_n → ∞ implies Λ3S(H) with C_R = 1/e, and is implied by liminf(−log p_n)/n > H. It can be checked from the prior alone. **Λ3S^∞:** −log p_n/n → ∞; it is Λ3S(H) for every H. | reviewed; X10 and X12 resolved | council-checked. Sufficient for Theorem II. Not claimed minimal: the proof leaves slack of order d_n^{−r/2}. Not necessary: decay of p_n below a prescribed floor is FALSE (Prop. R2.3). | NEW, PROVED, council-checked |
| Λ3S at a named floor (X12) | With b(κ) = liminf(−log p_n)/n at the analysis floor κ: Λ3S(H) holds for H < b(κ), fails for H > b(κ), and either can happen at H = b(κ) (Prop. R2.2, with two-point witnesses for every b ≥ 0). b(κ) belongs to the prior and the analysis floor together, not to the prior alone. | reviewed | council-checked. Theorem II(i) applies when Λ1 also holds at that floor. | NEW, PROVED, council-checked; COND on H < b(κ) at a named floor |
| (T) | (T)(H, t): P(Σρ_τ(y_i − θ*_i) > Hσ_0n) ≤ t_n, with t_n in [0, ∞) and t_n → 0. A value t_n ≥ 1 imposes nothing at that index. H is the level that the realised average check loss in units of σ_0 exceeds with probability at most t_n. (T) does not bound the mean; a level is compared with a mean only when the average concentrates. For the same losses, a smaller σ_0 raises H. | reviewed; X1 and X13 resolved | council-checked (used only with Λ3S) | NEW |
| (M) ⇒ (T) | (M) with (H_M, C_H) gives (T) at every fixed σ_0 with H = H_M/σ_0 and t_n = C_H/d_n, admissible as it stands. Moment form: H = 1 + J^{1/p}, t_n = 2J/d_n. Bounded non-ALD errors: t_n = 0. | reviewed; X1 resolved | council-checked | PROVED |

### Theorems and necessity

| Item | Status | Label |
|---|---|---|
| Theorem II | Unchanged in statement and proof. The onset sentence now reads: n_0 depends on the prior only through (κ, κ′, B_1, n_1, n_S), and on H only through n_S (X3). Fixed σ only. | NEW, PROVED, council-checked |
| Cor. 10, Prop. 11 (constant-window necessity, τ = ½) | X1 and X8 resolved. Cor. 10 names its class: τ = ½, σ_0 = 1, zero truth, margins (1, ¼, ¼). | NEW, PROVED, council-checked |
| N3 = `prop:C`(c) (τ = ½, margins (1, ¼, ¼)) | Not a constant-window result: it covers windows [c_n, 2c_n] with c_n up to a_r log n and forces G_n((0, a_r log n]) = 0 for large n under consistency uniform over that A/B class. Not affected by Prop. R2.3. The sentence at l.511 that files it under constant windows is to be corrected (R3-1). | EXISTING, PROVED (T-11) |
| Necessary decay of the total mass p_n below a prescribed floor | **FALSE** (Prop. R2.3). (a) G_n = ½δ_{ℓ_n/2} + ½δ_{ℓ_n}: p_n = ½ for every n, headline rate uniformly over A/B at every τ, by Theorem I at floor κ/2. (b) The same with weight e^{−n²} on Exp(1): no floor, p_n → ½, headline rate on A/B ∩ (T)(H, t) for every H, by Theorem II(ii). Both examples checked by three reviewers and the judge. | **FALSE**; examples NEW, PROVED, council-checked |
| Mass at orders above log n and o(n^{r−1/2}); a converse quantified over the analysis floor | Nothing proved (O5). | OPEN |
| N4 = `prop:B`, upper tail | Every τ. A lower bound on the posterior spread, not a necessity statement (X7). | EXISTING, PROVED (T-11) |
| τ ≠ ½ | Nothing is proved for the sub-floor results N1–N3, Cor. 10 and Prop. 11. N4 holds at every τ. | OPEN (sub-floor side) |

### Priors (headline rate, σ fixed)

| Prior | Floor | Status | Label |
|---|---|---|---|
| 1. P2 | hard | Unchanged, except that the exact default mass 1 − exp(−3κn^{−1/2}) is now tagged NEW (X17, row E1). | PROVED, EXISTING (`prop:P12`); exact default mass NEW, council-checked |
| 3. P4, Gamma on K, capped | hard | X15 resolved: T-11 displays no mass bound for P4 on [ℓ_n, κ′n^{r−1/2}]; `rem:kappaV` treats P4 at the target 4ℓ_n only. Nothing pending. | PROVED; conclusion EXISTING, window NEW, council-checked |
| 4. Log-uniform on [ℓ_n, n^r] | hard | X2 resolved: G_n = δ_{ℓ_n} for r < n ≤ κ², the log-uniform law for n > max{r, κ²}. Λ0 and Λ3H hold at every n > r. No early index exists at the default κ = 10⁻⁴. Nothing pending. | PROVED; conclusion EXISTING, window NEW, council-checked |
| 5. Gamma, shape n log(en), mean 2ℓ_n | soft, Λ3S^∞ | X5 resolved. p_n is now two-sided: −log p_n = ψ(½)·n log(en) + O(log n), ψ(½) = log 2 − ½ (Lemma R2.1). For fixed C_R the minimal onset of Λ3S(H) at the floor ℓ_n is at least exp{(H − c_1)/ψ(½) − 1}; this bounds the onset of the hypothesis, not of contraction. Tuning-free yes; natural: weak on test (vi). | PROVED, NEW, council-checked |
| 6. Ramp-Pareto, knee 2ℓ_n (optional) | soft, Λ3S^∞ | X4 resolved. Default α = 1, so D4 test (iv) is yes. The draw is stated: two kernels with their weights; Gamma branches for m > α and U > 0, a scalar draw otherwise. Natural: a non-standard family with a one-dimensional draw. Nothing pending. | PROVED, NEW, council-checked |
| Laplace at 2ℓ_n, spread 1 | soft, Λ3S^∞ | Unchanged. As a witness it is not assessed as natural (X9). | PROVED, NEW, council-checked |
| Gamma, shape c_an, mean 2ℓ_n, c_a a fixed default (not on the menu) | soft, Λ3S(H) | At the floor ℓ_n (half the mean): Λ3S(H) for H < c_aψ(½), and b(κ) = c_aψ(½) exactly. At the floor x times the mean: Λ3S(H) for H < c_aψ(x). Coverage of every H at an H-dependent floor is deferred and not claimed (§13, item 2). | COND at a named floor, on H below that floor's threshold |
| Negative control (a): no floor, G_n([c, 2c]) ≥ e^{−o(n)} | none | X6 resolved: "FALSE under A/B at τ = ½"; Λ3S(H) fails for every H > 0 once 2c < ℓ_n. | **FALSE**, EXISTING (`prop:C`(a),(b)) |

**D4 verdicts as now stated (X9).** Tuning-free: yes for rows 1–7, row 6 at α = 1. Natural: yes for rows 1–4; row 5 weak on test (vi); row 6 a non-standard family with a one-dimensional draw; row 7 a witness, not assessed.

**Bottom line of the tracker.** Replace "ramp-Pareto still needs its default α" by "ramp-Pareto at its default α = 1". The R2 additions to Λ3S are in: the class-free form and the trichotomy at a named floor. The defaults fixed by the R1 judge (H3) are unchanged, and the document now quotes D4's learned-σ clause verbatim (l.358).

---

## 6. Phase status (for HQ's T26 report)

Nothing substantive remains. The round-1 assumption set can be declared **settled** for the headline rate at a fixed σ: Λ0, Λ1 and Λ3H (EXISTING, T-11); Λ3S in its three forms, the residual form Λ3S(H), the class-free form of Lemma 2(f) and Λ3S^∞ (NEW, PROVED, council-checked); (T)(H, t) with t_n in [0, ∞) and H an exceedance level; and (M) ⇒ (T) (PROVED). They are encoded precisely, and they suffice: Theorem I is T-11's `cor:A1`(a), and Theorem II was checked step by step by three reviewers and the judge in round 1 and is untouched in round 2. The menu verifications can be declared settled too: items 1–4 under Theorem I on A/B; items 5 and 6 (default α = 1) and the Laplace witness under Theorem II(ii) on A/B ∩ (T); the two negative controls FALSE by `prop:C`. All 18 round-1 fixes are in, and every statement they introduced was checked by all three round-2 reviewers and by me. One correction is outstanding, R3-1: a single sentence at l.511 that files N3 under "constant windows". It sits in the scope note of the new FALSE result on the necessity side and touches no assumption, no theorem, no proof and no menu verification, so it does not hold up the declaration. What stays open is what was open before and is not blocking: learned σ with a soft floor, a prior on ψ = σλ, mass at orders between log n and n^{r−1/2} (O5), necessity away from τ = ½, and the faster rows.

---

## 7. Not ruled (outside scope)

No ruling and no fix is required for any of these.

- Fable, wording note (l.386): `lem:grow`(b) is stated for a_n → ∞ (W:964), and Lemma R2.1 cites it for one Gamma(a, 1); the Chernoff step in its proof (W:980) holds for every a > 0. Not filed as a claim.
- Fable, Neon and sweep O1 (l.76, 287, 717–718, 759): the document still calls C4 and C5 unchecked and every label "pre-review", against R1 rulings §3. No X-item covers it.
- Fable (l.681): "which is smaller" is R1 wording that was kept.
- Astra (l.96): the exponent-only wording carries R1 A11, which was optional under X12.
- Judge's own (l.414, an unchanged R1 line): it calls p_n′ of `prop:C`(c) "the mass of the constant window", the same looseness as A1, on material already reviewed.

---

## 8. Tally

| | Count | IDs |
|---|---|---|
| **SUBSTANTIATED** | 1 | Astra A1 (minor, fix-introduced, l.511) |
| **NITPICK** | 0 | none |
| **OUT OF SCOPE** | 0 | none |

One council claim, one ruling. Fable and Neon filed no claim. X1–X18: 17 resolved; X11 resolved in substance, with one sentence outstanding. One fix required (R3-1). Five items noted and not ruled.
