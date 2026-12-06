# T32 Round 2 — judge rulings (fixes-only round)

**Judge:** independent (OWNER_RULES T23; `theory/T21_Natural_Prior/JUDGE_BRIEF.md`, scope for round 2 onward). A fresh Fable 5.2 on Claude Personal. I wrote none of the documents or reviews below.
**Ruled on:** `rounds/R2/merged.tex` (603 lines, 17 pp) at commit `98c63e9`, with `rounds/R2/unification.md` and `rounds/R2/sweep.md`. The working copy is identical to that commit.
**Council files:** `council_fable_cp.md` (F5–F7), `council_astra.md` (A1–A5), `council_neon.md` (N1–N3). 11 claim IDs, all rated minor by their authors. I did not open `council_fable.md`.
**Checked against:** `rounds/R1/rulings.md` (X1–X11); W16 `THEOREM1_PROOF.tex` (cited as W16:line; the working copy is identical to `f2be79b`); the paper at `4257cdc` (`appendix_theory.tex` l.355–392, `theory.tex` l.86–104, read with `git show`); T-11 at `cf5d81e` (l.318–336, l.1773); T21 `PHASE_A_FINAL.tex` l.235.
**Scope.** Whether the fixes resolve X1–X11, and the council's fix-introduced claims on changed lines. I add no claim of my own.
**Method.** I compared R1 and R2 `merged.tex` word by word (`git diff --no-index --word-diff`), re-read every changed line against the ruled text, and re-derived the X1 paragraph against W16 by hand. No interpreter was run. Nothing was committed. This is the only file written in the repo. "l.N" is a line of `rounds/R2/merged.tex`.

**Result in one paragraph.** X1–X11 are all RESOLVED. The ruled text is in place verbatim, the 23 hunks are those of `unification.md` §3, and the X1 justification paragraph (l.391–404) is correct against W16. The council filed 11 claim IDs, which are 7 distinct points: 5 SUBSTANTIATED, 2 NITPICK, 0 OUT OF SCOPE. All five substantiated points are wording in changed lines. Two of them sit in the R1 judge's own ruled wording (sweep flags F3 and F4), and all three reviewers sustained both. None touches the bound of Theorem J, the constants M and C, the onset clause, or a proof step of Theorem J. The four fixes below are trivial; a close-out pass with one independent checker is enough, and no round 3 is needed.

---

## 1. X1–X11

| X | Ruling | R2 line(s) | My check |
|---|---|---|---|
| **X1** | **RESOLVED** | 92, 389, 391–404, 458, 463, 465, 467, 536, 547, 598 | The six ruled places (a)–(f) carry the ruled text word for word. The statement of Theorem 1 (l.383–387) is unchanged. The justification paragraph is correct: T1–T11 imply the eleven thresholds of W16:704, none involves τ, each holds for all large n, and the list of where τ enters covers all 37 lines of W16 that contain τ (details under "My checks"). The wording slips in l.389, l.403, l.467 and l.598 are ruled as claims in Section 2; none changes the statement or the conclusion. |
| **X2** | **RESOLVED** | 363 | Ruled text present. W = [ℓ_n, κ′n^{r−1/2}] ⊂ [ℓ_n, ∞), so W′ = W for every law; this is W16:636, "without invoking the support condition". |
| **X3** | **RESOLVED** | 422, 428 | "0 < f̄ < ∞" is restored and matches the paper's `pf:lem:gap` (app:379). The status parenthesis now lists only the two real differences (F_i for F_{y_i}; the omitted clause of app:387). |
| **X4** | **RESOLVED** | 526, 528, 568 | Every remaining `q_j` in the note is the density (5): l.161–162, 200–222, 240, 526, 594. The ratio is written κ_j′/κ, and κ_j′/κ_j in Remark 12. |
| **X5** | **RESOLVED** | 524, 531 | Both Source cells read "display after (10)". ρ_n², T_n and α_n are in that display (l.294–296). No equation was numbered or renumbered. |
| **X6** | **RESOLVED** | 547 | W16:696–702: the five terms sum to at most (13/4 + C_o + C_sh)/x with x = 4ne_o², which is C₀/(ne_o²). The new description says this. |
| **X7** | **RESOLVED** | 553 | In the displayed C the only term that becomes common is (5J/16)(κ′)^{1/r}. The ratio κ′/κ, B_j and conditions (12) are named as common too. |
| **X8** | **RESOLVED** | 555, 559 | Heading and first sentence are the ruled text. The sentence on n_{I,j} matches T21 l.235, which speaks of n_I at κ = 10⁻⁴. |
| **X9** | **RESOLVED** | 143 | G_{n,j}((0, ℓ_n)) = 0 gives λ_{raw,j} = λ_j/σ_{0j} ≥ κn^{r−1/2}/σ_{0j} almost surely. The sentence states a bound, not an endpoint. |
| **X10** | **RESOLVED** | 572 | "in general" is in 13(iii). In 13(iv) the box of l.222 is bounded, so it has positive finite mass; its translates by 2h(1,…,1) at every level are disjoint (shift 2, side 1), stay in 𝒞, and have the same mass because D annihilates constants. So 𝒞 has infinite prior mass at fixed penalties, and the R1 issue (a wrong reason) is gone. A5 is a separate point on one added clause (Section 2). |
| **X11** | **RESOLVED** | 572 | "on Ω and for n ≥ n₀" is added. On Ω and for n ≥ n₀, Π_𝒞(E) ≤ Π^⊗(E)/Π^⊗(𝒞) ≤ 2Σ_jη_{n,j} by (18) and (20). |

**Changes outside the ruled lines:** none. The 23 hunks are at l.66, 92, 143, 363, 389–404, 422, 428, 458, 463, 465, 467, 524, 526, 528, 531, 536, 547, 553, 555, 559, 568, 572, 598.

---

## 2. Rulings on council claims

Overlapping claims are ruled once. A3 and N3 each contain two points, so they appear in two rows. All claims are labelled fix-introduced and are confined to changed lines, so all are ruled normally.

| ID | Ruling | One-line reason |
|---|---|---|
| **F5 · A1 · N1** (sweep F3: "only through" at l.389 names three ways, l.403 four) | **SUBSTANTIATED** | W16:311, 784 and 790 contain τ through F_{Z_i}(s) − τ, and W16:721 has {τ(1−τ)}^{−n}; neither is one of the three things l.389 names. So "only" is false as written, and l.389 contradicts the paragraph that "writes out" its remark. The conclusion "n_I can be chosen free of τ" is unaffected. → Y1 |
| **F6 · A4 · N2** (sweep F4: "confirmed by the R1 council and judge" at l.467 and l.598, against l.75 and l.589) | **SUBSTANTIATED** | l.589 says "Nothing in this note has been checked", and l.598, in the same list, says "Confirmed in R1 … and by the judge"; l.467 says the same inside a status line tagged PRE-REVIEW. Each sentence is true of its own object (the R1 note; the R2 note), but they contradict each other as written. Status wording only; no label was upgraded. → Y3 |
| **F7 · A2 · N3 (interval)** (l.403(ii): ℓ_i(t) "in [−τt, (1−τ)t]") | **SUBSTANTIATED** | For t < 0 the interval as written is empty; W16:777 gives [(1−τ)t, −τt] for t < 0. The sentence says "of length \|t\|", so it is meant for both signs. A false statement in the fix-introduced proof paragraph; the length and the argument are right. → Y2 |
| **A3 (contraction; "constant")** (l.403, lead sentence and (ii)) | **SUBSTANTIATED** | "the contraction … steps use these lengths only" is false for the contraction step: W16:1072 uses that t ↦ ℓ_i(t) is 1-Lipschitz and vanishes at 0, not an interval length. "None of which gives … a constant" needs "that depends on τ": the bound ¼ of way (i) does give numerical constants (for example the 1/(4x) of W16:663). A wrong reason for one step and one loose qualifier; the conclusion is unaffected. → Y2 |
| **A3 (score moments)** (l.403(i) omits Var(ζ_i²) = v(1−4v)) | **NITPICK** | Item (i) is true as written. W16:1177–1181 uses v·tr(Q), Var(ζ₁²) = v(1−4v) ≤ 1/16 and 2v² ≤ 1/8; all are functions of v = τ(1−τ), bounded on [0, ¼], so they fall under way (i), "through τ(1−τ) ≤ ¼". Fable (§2.4) and Neon (§2.3) checked the same lines and reached this. No action. |
| **A5** (l.572, 13(iv): "its normalizing constant then depends on Λ") | **SUBSTANTIATED** | False as a general statement. Astra's example is correct: with proper level priors supported on (j, j+1)ⁿ every draw is ordered, so the mass of 𝒞 is 1 for every Λ. The dependence does occur for other choices (my check below), so "can depend" is the true statement. The clause is new in X10; the same remark needed "in general" in 13(iii) for the same reason. Not claimed, and not used by Theorem J. → Y4 |
| **N3 (text-search sentence)** (l.403: "returns τ at the lines cited"; "properness proof (l.728–741)") | **NITPICK** | The sentence is true on its natural reading: every one of the 37 lines of W16 that contain τ is at a cited line or in a listed group (my count below). That some cited lines (W16:663, 1072, 1092) hold no literal τ contradicts nothing. W16:728 is the first line of the proof of `lem:coord`(b), whose remainder (l.731–741) is the properness bound, so the group label is loose but nothing rests on it. Fable and Astra read the sentence the same way. No action. |

**Not ruled (outside scope).** The reviewers' own outside-scope notes: the header box (l.73) still describes the R1 merge; "lower end of the support" at l.300 and l.568; `COUNCIL_TASK.md` gives the paragraph as l.390–404 (l.390 is blank). One note of mine, tied to H1: l.79 says `appendix_theory.tex` "was unchanged" at the time of the merge, which is no longer true of the paper at HEAD (Section 4).

### My checks

**The 23 hunks.** `git diff --no-index` of R1 against R2 `merged.tex` gives 23 hunks, at the lines of `unification.md` §3. I read the word-level diff of each long line (l.389, 547, 572, 598), so a change hidden inside a long line would have shown. There is none.

**X1 paragraph, thresholds (l.392–400) against W16:704.**
- T1–T3 are the three Step 3 thresholds (W16:592–597). T4 and T5 are n₁ and n_D(κ, r); the bound on K at W16:1342–1347 contains only (κ, n, r, C_sb). T6 is n_L, and W16:506 says "depending only on (κ, r, L, f̲, f̄, V̄)".
- T7: the right side of `eq:out-Kn` (W16:645–648) contains x only in e^{(C_D+B)x} with C_D + B > 0, so it is at most η_n; then X_nη_n ≤ 1 gives at most 1/X_n ≤ 1/x.
- T8: J_o = ⌊(f̲²/128)M₁x⌋ − r ≤ (f̲²/128)M₁X_n − r ≤ n − 2r ≤ m (W16:654).
- T9 and T11 are W16's own forms. T10: 64X_n ≤ f̲²nρ_n² gives 64/(f̲²nρ_n²) ≤ 1/X_n ≤ 1/x.
- I read Steps 3–7 (W16:588–704) for a "for large n" that is not among the eleven. There is none: J_o ≥ 1 follows from x ≥ 4 and the first term of M₁; the hypothesis of `lem:shell` (W16:519) is T9; 1/(2n) ≤ 1/(2x) is T11.
- 4 ≤ x ≤ X_n holds under T1–T3 (W16:593–597) and is uniform over the truth, because C₁′ contains V̄ and not V*.

**X1 paragraph, eventuality (l.401).** (n/2)^r/(κ′n^{r−1/2}) = √n/(2^rκ′) → ∞; X_nη_n ≤ 4C₁′nη_n → 0; d_n log(2n) = o(n); and 1/(2r) < 2/(2r+1), so d_n = o(nρ_n²). All correct.

**X1 paragraph, constants (l.402).** W16:323 (c_F, c_op), 336 (C_sb), 356 and 477 (C_s, C_bv), 397 (C_int), 498 (C₁); table rows at W16:621–628 for q, C₁′, B, A, C_D, C_f, M₁, M. Correct.

**X1 paragraph, where τ enters (l.403).** A text search of W16 returns 37 lines: l.84, 90, 92, 94, 131, 141, 201; l.238, 261, 262, 302; l.287; l.309, 311; l.576, 581; l.721; l.728, 731, 737, 741; l.761, 766–768, 772–774, 777, 779, 784, 786, 790, 792; l.1175, 1190, 1306. Each is at a line cited in (i)–(iv) or in one of the five listed groups. I found no fifth way.

**The six merge-own wording items (`unification.md` §2).** Items 1–5 are correct as written. Item 6 (the text-search sentence) is correct on its natural reading (N3, NITPICK).

**F7 · A2 · N3.** W16:777: for t > 0, ℓ_i(t) ∈ [−τt, (1−τ)t]; for t < 0, ℓ_i(t) ∈ [(1−τ)t, −τt]. Both have length |t|.

**A3.** W16:1072 (contraction: 1-Lipschitz map, zero at 0); W16:1088 (Efron–Stein: "the same deterministic interval of length |δ̂_i|"); W16:1190 (Hoeffding: ζ_i in an interval of length 1); W16:1306–1316 (proof of `lem:jc`: Var(ℓ_i(z)) ≤ z²/4 from the interval length, then Chebyshev). The Chebyshev steps at W16:663 and W16:1183–1187 use variances, which is way (i) and is cited there.

**A5.** Astra's example: θ_{ij} ∈ (j, j+1) for all i forces θ_{i1} < … < θ_{iJ}, so the product prior gives 𝒞 mass 1 at every Λ. For the other direction I took r = 2, n = 3, J = 2, with standard normal priors on the two polynomial coordinates of each level and a Laplace prior with rate λ_j on the single difference. Write the difference of the two curves as (α−β, α, α+β+w), with α ~ N(0, 2/3) and β ~ N(0, 1) independent and w the difference of the two Laplace variables. As λ₁, λ₂ → ∞ the mass of 𝒞 tends to P(α ≤ −|β|) ≈ 0.218. As λ₁ = λ₂ → 0 it tends to ½·P(α ≤ min{0, β}) ≈ 0.180. The limits differ, so the mass of 𝒞 is not constant in Λ. This is a hand computation of two cone angles; it supports "can depend" and is not part of the note.

---

## 3. Fixes required (deduplicated)

Four fixes, **all trivial**: each replaces wording in a changed line, and none changes a statement, a constant, a threshold, or a step of the proof of Theorem J. Replacement text is exact LaTeX in the note's macros. Each "replace" string occurs exactly once in `merged.tex`.

I applied Y1–Y4 and the two H1 sentences to a scratch copy outside the repo and ran pdflatex twice. It compiles with no error and no warning; the number of every label is unchanged; the PDF grows from 17 to 18 pages; the copy differs from `merged.tex` in seven lines (389, 403, 416, 428, 467, 572, 598).

### Y1 — the summary of where τ enters (F5, A1, N1) — l.389

Replace

```latex
In the proof, $\tau$ enters only through the variance $\tau(1-\tau)\le\frac14$, through intervals whose length does not depend on $\tau$, and through the factor $\min\{\tau,1-\tau\}$ of the evidence bound, which is used for properness only.
```

by

```latex
In the proof, $\tau$ enters in four ways, written out in the paragraph that follows this status line, and none of them gives a threshold or a constant that depends on $\tau$: through the variance $\tau(1-\tau)\le\frac14$ of the score; through the Lipschitz constant $1$ of the loss $\rho_\tau$ and through intervals whose length does not depend on $\tau$; through the identity $F_{Z_i}(0)=\tau$ for the distribution function $F_{Z_i}$ of $Z_i$, after which $\tau$ appears only in differences of $F_{Z_i}$ from its value at $0$, which A and B bound without $\tau$; and through the factors $\min\{\tau,1-\tau\}$ and $\{\tau(1-\tau)\}^{-n}$, which are used for properness only.
```

The four ways are those of l.403, in the same order. The sentences before and after it in l.389 stay.

### Y2 — items of the X1 paragraph (F7, A2, N3; A3) — l.403

(a) Replace `In four ways, none of which gives a threshold or a constant.` by

```latex
In four ways, none of which gives a threshold or a constant that depends on $\tau$.
```

(b) Replace

```latex
(ii)~The loss $\rho_\tau$ is $1$-Lipschitz for every $\tau$; $\zeta_i$ lies in $[\tau-1,\tau]$ and the increment $\ell_i(t)$ in $[-\tau t,(1-\tau)t]$, intervals of lengths $1$ and $|t|$, and the contraction, Efron--Stein, Chebyshev and Hoeffding steps use these lengths only (W16 l.777, l.1072, l.1092, l.1190, l.1306).
```

by

```latex
(ii)~The loss $\rho_\tau$ is $1$-Lipschitz for every $\tau$, so each increment $\ell_i(t)=\rho_\tau(Z_i-t)-\rho_\tau(Z_i)$ is $1$-Lipschitz in $t$ and vanishes at $0$. The score $\zeta_i$ lies in $[\tau-1,\tau]$, an interval of length $1$, and $\ell_i(t)$ lies between $-\tau t$ and $(1-\tau)t$, an interval of length $|t|$ for either sign of $t$ (W16 l.777). The contraction step uses the Lipschitz property (W16 l.1072), and the Efron--Stein step (l.1088--1092), the Hoeffding step (l.1190) and the Chebyshev step in the proof of W16 Lemma \tl{lem:jc} (l.1306--1316) use these lengths; in each of these steps the bound obtained does not depend on $\tau$.
```

Items (i), (iii), (iv) and the text-search sentence stay. The text-search sentence remains true: the cited lines of (ii) that contain τ are still W16 l.777, 1190 and 1306.

### Y3 — the Round 1 record (F6, A4, N2) — l.467 and l.598

The record of R1 is kept, and it is tied to the R1 version of the note, so it no longer contradicts l.75 and l.589. The wording upgrades no label, and it stays true if the PRE-REVIEW tags are later replaced at sign-off.

(a) l.467, replace `It was confirmed by the three R1 council reviews (F2, A1, N5) and by the R1 judge.` by

```latex
Record of Round~1: on the R1 version of this note, the council claims F2, A1 and N5 and the judge (\tl{rounds/R1/rulings.md}, Section~4) each read this from W16 l.704, and the judge ordered the present wording. This is a record and not a label: it upgrades no label, and the justification written out after Theorem~1 (support condition) is new in Round~2.
```

(b) l.598, check-list item 7, replace everything after `The source statement does not say.` by

```latex
Record of Round~1, on the R1 version of this note: the council claims F2, A1 and N5, each from W16 l.704, and the judge (\tl{rounds/R1/rulings.md}, Section~4) found that $n_I$ can be chosen free of $\tau$. Item~(iv) of the onset list of Theorem~J now says so, and the levels enter $n_0$ through the spacing only. The justification is the paragraph after the status line of Theorem~1 (support condition); it is new in Round~2 and is the part of this item to check.
```

l.75 and l.589 are not edited by this fix.

### Y4 — the replacement prior in Remark 13(iv) (A5) — l.572

Replace `and its normalizing constant then depends on $\Lambda$.` by

```latex
and its normalizing constant can then depend on $\Lambda$.
```

The remark stays "not claimed". Nothing in Theorem J changes.

**Record.** The close-out pass records Y1–Y4 and H1 in `rounds/R2/unification.md` (or its own close-out note). No other line of `merged.tex` may change in that pass, apart from the Theory head's own sign-off edits to the review tags (Section 6).

---

## 4. H1 (head-directed; confirmation only)

**Confirmed: the edit changes no mathematics, and both proofs are self-contained.**

- **Lemma cond (l.410–419).** The proof uses (7) (`eq:tp`) and Lemma 2(c) (that Π^⊗(𝒞 | y) > 0), monotonicity of a measure, and that the j-th marginal of Π^⊗ is Π^G_j (the definition at l.165). It cites nothing from the paper.
- **Lemma gap (l.421–431).** The proof uses Assumption B at the level τ_j (the upper bound in (1)), the definition of θ*_{ij} as the τ_j-quantile (l.116), and that F_i is nondecreasing. I re-derived it: F(θ*_{ij}) = τ_j by continuity; d > 0; and if d ≤ L then τ_{j+1} − τ_j ≤ f̄d. Nothing is missing.
- **The fact stated.** `pf:lem:cond`, `pf:lem:gap` and `thm:joint` do not occur in `paper/sections/` at HEAD. `git log -S` shows the lemma was removed from `appendix_theory.tex` by commit `1fef7e3` ("Writing W17: paper updated to the new Theorem 1"). So "removed from the paper in W17" is accurate.
- **Text.** Append to the status lines at l.416 and l.428, before the closing brace: `The source proof was removed from the paper in W17; the statement and proof here are complete as written.` Both compile.
- **One note, for the head to decide.** The Sources box (l.79) says that at the time of the merge `appendix_theory.tex` "was unchanged". That described the working tree then; it is not true of HEAD now. The box pins the paper at `4257cdc`, so no citation breaks. If the head wants the box consistent with the H1 sentence, that is a provenance edit of the same kind.

---

## 5. Readiness

**Close-out, with no round 3.**

- X1–X11 are all RESOLVED, and all three reviewers say so. The one non-trivial R1 fix (X1) was checked in full by the three reviewers and by me: the statement of Theorem J's onset clause is as ruled, and its justification is correct against W16.
- Y1–Y4 are all trivial wording changes. They sit at l.389, 403, 467, 572 and 598, all of them lines changed in R2. No statement of a theorem or a lemma, no constant, no threshold and no step of the proof of Theorem J changes. Y2 edits the wording of the fix-introduced paragraph: it corrects how two facts are described and leaves the thresholds, the four ways and the conclusion as they are.
- The replacement text is exact, so the close-out pass is a verbatim application.
- **What the one independent checker verifies:** (1) the diff of the closed-out file against `rounds/R2/merged.tex` has exactly seven lines changed (389, 403, 416, 428, 467, 572, 598), plus any sign-off edits to the review tags that the head orders; (2) each replacement matches Section 3 and Section 4 word for word; (3) pdflatex runs twice with no error or warning, and every label keeps its number; (4) the PDF is 18 pages.
- No claim was ruled OUT OF SCOPE, and nothing is left open in the scope of the task.

### Independent-check status of the R2 additions

| Item | Checked by | Status |
|---|---|---|
| X1 justification paragraph (l.391–404): thresholds, rates, constants, where τ enters, conclusion | Fable (CP), Astra, Neon; and the judge | **Checked-correct** in substance by all three. Wording corrected by Y1 and Y2. |
| The six merge-own wording items (`unification.md` §2) | Fable (CP), Astra, Neon | **Checked-correct** (items 1–5 by all three; item 6 correct for coverage). The merge is Fable's, so the non-author checks are Astra's and Neon's. |
| X2–X11 as applied | Fable (CP), Astra, Neon; and the judge | **Checked:** verbatim and resolved. |

The R1 check list (`rounds/R1/rulings.md` §3) stands as ruled there; R2 changes none of its rows except item 7, which is now also checked in its written-out form.

---

## 6. Final status labels (once Y1–Y4 and H1 are applied)

No label is upgraded or downgraded by R2. "Reviewed" below means: exhaustive council and judge in R1, fixes-only council and judge in R2. Whether the word PRE-REVIEW is then removed from the note is the Theory head's sign-off edit; if it is, l.68, l.75 and l.589 and the tags in the status lines change in the same pass.

| Result | Final label |
|---|---|
| **Theorem J** (joint levels, random penalties, support condition) | **NEW, PROVED.** Reviewed in R1 and R2. Bound, M = max_j max{σ_{0j}, σ_{0j}²}M_{I,j}, C = Σ_j{2C_{I,j} + c_{S,j}} and n₀ by (16) stand as stated. It rests on the EXISTING Theorem 1 (support condition) and Lemmas 6, 7 and 8, used as proved. |
| Onset clause of Theorem J, item (iv): n_{I,j} can be chosen free of τ_j, so the levels enter n₀ through the smallest spacing only | **NEW, PROVED.** Justified at l.391–404; checked in R2 by three reviewers and the judge. |
| Lemma 1 (evidence at a fixed penalty) | EXISTING, PROVED (restated at a general scale, with proof). |
| Lemma 2 (truncated product) | **NEW, PROVED.** |
| Proposition 3 (properness and measurability) | **NEW, PROVED.** |
| Lemma 5 (unit-scale reduction) | EXISTING, PROVED (with proof). |
| Lemma 6 (oracle radius) | EXISTING, PROVED; the solved onset n_b is NEW arithmetic, checked in R1. |
| Lemma 7 (random-penalty denominator) | EXISTING, PROVED; used as proved, not re-derived. The erratum (m ≥ 2) is covered by n ≥ 2r+2. |
| Lemma 8 (localization) | EXISTING, PROVED; used as proved, not re-derived. |
| Lemma 9 (supremum-norm concentration) | Posterior bound EXISTING, restated; the arithmetic (η_n, c_S, n^pη_n → 0) is **NEW, PROVED.** |
| Theorem 1 (support condition) | EXISTING, PROVED; statement unchanged; used as proved. The remark that n_I can be chosen free of τ is NEW, PROVED (row 2). |
| Lemma 10 (conditioning) | EXISTING, adapted, PROVED. Complete inside T32 (H1). |
| Lemma 11 (separation of the true curves) | EXISTING, PROVED. Complete inside T32 (H1). |
| Remark 4 (why `pf:eq:proper` does not transfer) | Remark; no label. |
| Remark 12 (level-specific κ_j) | OPEN; not claimed, not used. |
| Remark 13 (i)–(iv) | Not claimed, not used. |

**Assumption tracker.** T32 changes no row, as in R1.

---

## 7. Tally

| | Distinct points | Claim IDs |
|---|---|---|
| **SUBSTANTIATED** | 5 | F5, F6, F7; A1, A2, A3 (contraction and "constant" part), A4, A5; N1, N2, N3 (interval part) |
| **NITPICK** | 2 | A3 (score-moment part); N3 (text-search part) |
| **OUT OF SCOPE** | 0 | — |

7 distinct points from 11 claim IDs; A3 and N3 are split. 4 fixes (Y1–Y4), all trivial, plus the H1 provenance sentence in two status lines. X1–X11: 11 of 11 RESOLVED.
