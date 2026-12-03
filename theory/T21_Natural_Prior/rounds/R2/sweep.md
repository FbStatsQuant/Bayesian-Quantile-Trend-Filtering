# T21 R2 — pre-council statement sweep (PLAN_FINAL D8) — PRE-REVIEW

**Role.** Support sweep (OWNER_RULES P4). I check statements; I prove nothing.
**Object.** `rounds/R2/merged.tex` at commit 1cf7adf, against `rounds/R1/merged.tex`, `rounds/R1/rulings.md` (§2 X-list, §3, §4.4 H2 rulings), `rounds/R2/MERGE_NOTES.md`, `rounds/R2/unification.md`, `hq/T21_menu/PLAN_FINAL.md` D4, and T-11 at cf5d81e (`git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`, cited W:line).
**Scope.** Only the changed line ranges of unification.md §4, and every summary elsewhere that restates a changed statement. Unchanged R1 material is not re-swept (see `rounds/R1/sweep.md`).
**Method.** `git diff --no-index` (line and word level) of R1 against R2 merged.tex; every changed line read against its source. No interpreter was run. Nothing was committed. Line numbers are R2 merged.tex unless marked R1 or W.

**Severity.** **must-fix**: a summary or quotation that drops a hypothesis or condition, or a quotation that is not verbatim. **should-fix**: provenance or label bookkeeping. **nit**: wording or record-keeping with no change in meaning.

---

## A. Summary vs statement

Each changed or new statement, with every summary of it I found. "OK" means that the hypotheses, quantifiers, conclusion, label and numbers agree with the body.

| # | Statement (body) | Summary checked | Result |
|---|---|---|---|
| A-ok1 | Lemma 2(f) (190; proof 193) | sheet 68; "Which draft form" 196; 360; §10 item 1 (696); editorial note 101; unification §1 X10, §3 | OK. The sheet drops "C_R = 1/e" and "−log 0 = ∞", which does not change the claim. The sheet's "which p_n ≤ e^{−(H+η)n} implies" is a special case of "(c) implies (f)", and it is true. The proof checks: (c) gives η with −log p_n − Hn ≥ ηn, and ηn/d_n → ∞. |
| A-ok2 | "Which draft form" note (196): slack (2/√x)^r ≤ κ′^{1/2}d_n^{−r/2} | §10 item 1 (696); Status 104 | OK. This follows from x ≥ 4κ′^{−1/r}d_n (eq:x, 314). "Sufficient, not claimed minimal" appears in all three places. This is the wording of X10(b). |
| A-ok3 | Def. 3: t_n ∈ [0, ∞) (199); H as an exceedance level (203) | sheet 70, 96; 206 (min{1, C_T/d_n} still admissible); 360; 425; 761; unification §1 X1, X13 | OK. Def. 3 lists C_H/d_n, 2J/d_n, 2H_0/d_n and 4H̄²/(ε²n), and each of them is used in the document (209, 211, 224, 462). "Does not bound the mean" appears at 96, 203 and 360. The direction of the σ_0 effect at 761 (too small a σ_0 raises H) is the wording of X13. |
| A-ok4 | Theorem II, onset sentence (285) | sheet 76; §6(ii) 412; §10 item 1 | OK. It matches X3 verbatim. I checked it against n_0 = max{n_I, n_1, n_D(κ,r), n_S, κ′², 2r+2, n_b} (340): n_I depends on (κ, κ′, B_1, n_1) and on class constants that are not properties of the prior. |
| A-ok5 | Remark 6 (264): constant-window evidence ≥ e^{(1−2^{r+2}c)Q_*−Cn} × prior mass; account of `lem:under`(ii) | unification §1 X14, §2 X14; §13 item 6 | OK. I re-traced the denominator step of W:2219–2228 at θ̃ = y, λ_a = c, λ_b = 2c. It gives C = \|log min(1,c)\| + log((1+2^{r+2}c)/2), which depends only on (c, r) and agrees with §13 item 6's "C(c,r) − log 2". The pointwise bound 3r!V_r(2M_2)^{r/2}e^{(C_3+1)K(λ)} on Λ_u = {λ ≥ ℓ_n : K(λ) > Ax} is W:1714 and W:1692. The text says "its proof bounds", which is exact. |
| A-ok6 | Lemma R2.1 (374–396) | 366 (b(κ) = c_aψ(½)); Prop. 16(b) 572; 584; 689; unification §1, §3 | OK. Hand check of the constant: (2/√(2π))e^{1−1/48−3} = √(2/π)e^{−2−1/48} = c_Γ. The step (a−1)log(1−2/a) ≥ −2(a−1)/(a−2) ≥ −3 holds for a ≥ 4, and Γ(a) ≤ √(2π)a^{a−1/2}e^{−a+1/(12a)}. At 366, b(κ) = c_aψ(½) needs a_n = c_an ≥ 4, which holds eventually, so the liminf is unaffected. |
| A-ok7 | Prop. 16(b), second sentence (572) | sheet row 5 (88, p_n ≤ e^{−0.193 n log(en)}, valid since ψ(½) = 0.1931…); 425; 689 (G-L); unification | OK. In the proof (584), n ≥ 3 gives a_n ≥ 3 log(3e) ≈ 6.3 > 4. |
| A-ok8 | Prop. 16(f) (576–580; proof 586–590) | 425; unification §1 X5, §3 | The statement checks: −log p_n ≥ Hn − log C_R at n = n_S^min, a_n ≤ n², ½log a_n ≤ n/e, and log(C_R/c_Γ) ≤ (n/3)log⁺(C_R/c_Γ) for n ≥ 3. See **A2** for the summary at 425 and **A5** for the provenance. |
| A-ok9 | Prop. R2.2 (398–410) | sheet 96; §6(i) bullets 368–370; §10 item 2 (697); unification §1 X12, §2 | OK at 96, 370 and 697: three cases at a named floor; fails for H > b(κ) by Lemma 2(d); either case at H = b(κ). Witnesses: (log 2 + √n)/d_n ≥ n^{1/2−1/(2r)} → ∞ because r ≥ 2. Residual ½e^{D_0d_n} ≥ ½ while C_R/d_n → 0. Window mass 1 − p_n ≥ ½ ≥ e^{−d_n}. The summary at **368** drops a hypothesis: see **A1**. |
| A-ok10 | Prop. R2.3 (491–511) | sheet 78; Remark 6 (264); 488; §10 item 3 (698); §12 (762); Status 104; unification §1 X11 | The statement checks. (a): Theorem I at floor κ/2, κ′ = κ, B_1 = 0, window mass 1. (b): the mass below ℓ_n/2 is ≤ e^{−n²}, so Λ3S^∞ holds at κ/2; Λ1 holds with B_1 = log 2; n_0(H) does not depend on t. Summaries: see **A3** and **A4**. |
| A-ok11 | Prop. 15, early branch (557, 564, 566) | H2 Q1 (666); unification §1 X2, §2 | OK. "No such index when κ² < r+1" is exact for integer n. The sheet row 4 keeps the family name only. Unification §2 records this, and p_n = 0 still holds. |
| A-ok12 | Prop. 17: α = 1, the two kernels, draw (597, 606–610) | sheet row 6 (89); `tab:verif` row 6 (644); sheet 96; unification §1 X4 | OK. The kernels follow from g_n·λ^m e^{−λU}. Integrability at U = 0 holds for m < α only. Abs. continuity gives U > 0 a.s. The asymmetric-Laplace rates are (a_n, α). |
| A-ok13 | Prop. 12 label: exact default mass NEW (530) | `tab:sp` E1 (744) | OK. W:344–352 (`prop:P12`(b)) displays only the bound. |
| A-ok14 | Prop. 14 label, X15 sentence (554) | H2 Q1 (666) | OK. Verbatim X15 in both places; see B. |
| A-ok15 | "The analysis level is free" (594) | `tab:sp` E2 (745); §13 item 1 | OK. "At least ψ(x)log(en)": the lower bound only, and two-sided at x = ½ only. |
| A-ok16 | `tab:verif` (637–648) and its note (652) | sheet 96; Prop. 16–18 labels; `tab:sp` E3 | OK. D4 is split into tuning-free and natural; row 6 at α = 1; row 7 "a witness; not assessed" (the body at 622 says "not assessed as natural"). Row 8 gives the two sufficient thresholds and no "fails" claim. Row 9 has "at τ = ½" and "2c < ℓ_n". |
| A-ok17 | G-L comparison (689) | unification §1 X5 | OK. For item 6, −log p_n = a_n log 2 + log((a_n+α)/α). The Laplace witness has −log p_n ≥ ℓ_n. It stays "conditional … decides nothing". |
| A-ok18 | Q3 numbers (681) | sheet 98; unification §2 X16 | OK by hand at k = 2 (r = 3), κ = 10⁻⁴, q = 4. n = 30, β = 1: mass 1.479/2.972 = 0.498 against e^{−30^{1/6}} = 0.172. n = 150, β = 1000: 82.67/1110.23 = 0.0745 against 0.0998. n = 200: 169.7/1226.3 = 0.138 against 0.0891. n = 100: 30/1040 ≈ 3%. The mass increases and the threshold decreases, so "n_1 below 40" and "between 150 and 200" follow. |
| A-ok19 | §12 (760–763), §13 (768–779) | unification §3 | OK. Each deferred item matches a §3 row. The "10^19 illustration" of unification §3 is §13 item 5's "numerical illustration at H = 10" (fix_fable.tex l.437; with c_1 < 1.12, exp{(10−1.12)/0.1931 − 1} ≈ 3×10^19). |
| **A1** | Prop. R2.2(a) (401): "if **in addition Λ1 holds at that floor** …, Theorem II(i) applies" | §6(i), first bullet (**368**): "If H < b(κ), Λ3S(H) holds at the floor κ and Theorem II covers A/B ∩ (T)(H,t)." | **must-fix (drops a hypothesis).** The bullet states Theorem II coverage from H < b(κ) alone. Theorem II needs Λ1 at the same floor (270), and R2.2(a) states that condition. Fix: "… and, if Λ1 holds at that floor, Theorem II covers …". |
| **A2** | Prop. 16(f) (576–580), with its closing caveat "This bounds the onset of the hypothesis … it does not say that the posterior fails to contract at a smaller n." | 425: "so the onset is also bounded from below: for a fixed C_R, the minimal onset of Λ3S(H) …" | **nit.** The statement is true as read: n_0 ≥ n_S ≥ n_S^min. But "the onset" without a qualifier, together with "the onset bound above grows with it", can be read as a bound on contraction. Fix: add 16(f)'s caveat, or write "the onset of the hypothesis". |
| **A3** | Prop. R2.3: (a) holds at every τ (511) | sheet 78, under the heading "**Necessity** (median only)" | **nit.** The scope is understated, not overstated. The FALSE label is placed under a "median only" heading. The upper-tail item in the same paragraph carries its own "(every τ)", so this item can carry the same. |
| **A4** | OPEN after X11: "mass at orders above log n and o(n^{r−1/2}), **or a converse quantified over the analysis floor**" (488, 511, 698; X11) | sheet 78 and Remark 6 (264) list only the first OPEN item; §12 (762) lists neither | **nit.** No proved claim is strengthened. The floor-quantified converse is dropped from two of the five OPEN summaries. Fix: add "; a floor-quantified converse: OPEN" at 78 and 264. |
| **A5** | Prop. 16(f), explicit constant c_1 | label of Prop. 16 (592); `tab:sp` | **should-fix (provenance).** Unification §1 X5 says 16(f) is the Fable fix's. The Astra fix has only the asymptotic form (fix_astra.tex l.377, deferred as §13 item 3). The label at 592 gives no proposer, while the labels of Lemma R2.1 (396), R2.2 (410) and R2.3 (511) do. Status 104 requires single-proposer claims to keep the proposer's tag. Fix: add "(f) in this form: Fable fix; the Astra fix gives the asymptotic form (Section 13, item 3)". |
| **A6** | `tab:sp` caption: "NEW claims that have not had two independent derivations in the blind proposals" | row E4 (747), "Proved by: both" | **nit.** The row is listed because X17 orders it, but under this caption "both" reads as a contradiction. S7 has the precedent note "listed at the head's request". Fix: add "listed by X17" to E4, or to the note at 752. |
| O1 | rulings §3: C1–C7, S1–S14 and E1–E5 are **checked** by the council | sheet 76 ("two of its seven steps have no second derivation yet"); §12, first bullet (759, unchanged R1 line: C4, C5 "and every line of `tab:sp`" unchecked) | **Observation, not a finding.** This is conservative and strengthens nothing. No X-item orders the update, so it is out of fix-round scope. I record it for the Theory head's later use. |

---

## B. Quotations and T-11 citations on changed lines

| # | Item | Source | Result |
|---|---|---|---|
| B-ok1 | D4 tuning-free paragraph (358) | PLAN_FINAL.md l.33 | OK. Verbatim; only the revision note is omitted, as the text says. |
| B-ok2 | Learned-σ clause (358) | PLAN_FINAL.md l.34 | OK. The body is verbatim: raw λ independent of σ, the object of `cor:A1L`; κ = 10⁻⁴ on raw λ; type-1 gap (T25); the two conditions; ψ = σλ OPEN. Only the bold is dropped. The heading parenthetical "(HQ, 12-03, after the R1 judge's flag)" is omitted. The text calls that omitting "their headings' dates", but the parenthetical also contains "after the R1 judge's flag". Folded into B1. |
| **B1** | "κ is not a user setting" clause (358) | PLAN_FINAL.md l.35 | **must-fix (not verbatim).** The merged text closes the quotation after the first sentence ("In the product κ is a fixed default that the user never sets."). It drops the clause's remaining two sentences: "T-11's wording "a user constant" (WRITEUP l.226) means a free constant in the theorem. HQ routes it to the v1.1 errata (T22) as a wording item." It gives no ellipsis, and the text says the clause is "quoted here". MERGE_NOTES item 1 asks for the revised D4 verbatim. Fix: quote the clause in full, or end it with "…" and say "first sentence". |
| B-ok3 | D4 fragment in Q5 (674) | PLAN_FINAL.md l.34 | OK. "…a type-1 gap (T25) … not unit-equivariant." is verbatim, with a leading ellipsis. |
| B-ok4 | Q1 ruling (668; sheet 98) | rulings §4.4 Q1 | OK. Raw λ independent of σ; `cor:A1L` covers items 1–4, not 5–7, which run at fixed σ only; ψ = σλ OPEN, not a product option, not a reduction to `cor:A1L` (667). |
| **B2** | Q5 ruling (674; sheet 98) | rulings §4.4 Q5, condition 2 | **must-fix (condition truncated).** The ruling's condition 2 is "the write-up says that the same default on data cy acts as floor constant cκ on y, **and that κ changes M, C and the onset but not the validity of either theorem**". At 674 the ruling stops after "cκ on y". The dropped content appears at 675, but only as a statement of the document, not as part of the ruling's condition on the product write-up. Fix: append the clause to condition 2 at 674. The rest of the Q5 text matches: "in part", the clauses about constants, the coordinate clause at fixed σ_0 through κ_u = σ_0κ, "not as D4-compliant", condition 1 with "break Λ0". |
| B-ok5 | Q3 ruling (683; sheet 98) | rulings §4.4 Q3 | OK. (1, 1, 1000) on raw λ; β has the same D4 status as κ; β/κ = 10⁷; ℓ_n < β at the pilot sizes, about 3% at n = 100; β = 1 only for the closed-form check; β_u = σ_0β (680). |
| B-ok6 | H2 intro pointer (656) | rulings §4.4 | OK |
| B-ok7 | `cor:A1L` hypotheses (662) | W:454–469 | OK. A/B, V* ≤ V̄, σ ~ IG(a_σ, b_σ) independent of λ, L1 and L3 at any fixed κ, window on raw λ, every τ. Part (a): M, C, n_0 all depend on H. Part (b) under (M). Nothing is strengthened. |
| B-ok8 | `cor:A2P4`, `rem:kappaV`, `cor:A2L` (554, 666) | W:704–710, W:393–400, W:712 | OK. `cor:A2P4` concerns the rows of `cor:A2`, the faster rows. `rem:kappaV` requires κV* > ¼ under the hypotheses of `cor:A2` or of `cor:A2L`, with comparison penalty 4ℓ_n (its label, W:399). The P4 reading "only … under the hypotheses of `cor:A2L`" is exact. |
| B-ok9 | `lem:grow`(b) (377, 386, 584, 652), (e) and (a) (584, 592) | W:963–985 | OK. (b) is the Chernoff bound for x < 1 and x > 1. (e): the upper tail of the restricted Gamma is ≤ 2e^{−χa_n} for κ′ > max(κ, c). (a): 1 − 4/a_n. |
| B-ok10 | `eq:evcomp` and its denominator step (264) | W:2219–2228 | OK (see A-ok5). The setting τ = ½, σ = 1, θ* = 0 is W:2213. |
| B-ok11 | `lem:under`(ii) and its proof (264) | W:1691–1716 | OK (see A-ok5) |
| B-ok12 | `prop:P12`(b) displays only the bound (530) | W:344–352 | OK |
| B-ok13 | `thm:AL`, `lem:scaleloc`, `lem:cden` (667) | W:673, W:2422 (small-scale step uses λ ≥ ℓ_n, W:2440), W:2446 | OK. All three exist. The sketch is labelled "unchecked, not claimed" and nothing is strengthened. |
| B-ok14 | `cor:A1`(a) (511), `prop:C` (264, 448, 647), `prop:tlg` (681–683), `sec:sigma` (unchanged mentions) | W:334, W:536, W:636, W:1406 | OK. All exist; the uses are unchanged in kind. |
| B-ok15 | No citation of Padilla Lemma 19 or Lemma 24 | whole file | OK. The only mention is "No lemma of Madrid Padilla and Chatterjee is used" (104, unchanged). |

---

## C. Scope

**C.1 Every changed range maps to an X-item, a MERGE_NOTES item, or editorial.** I took the hunks of `git diff --no-index -U0 rounds/R1/merged.tex rounds/R2/merged.tex` and matched them one by one with unification.md §4.

| R2 lines | Hunk (R1 → R2) | Mapped to | Result |
|---|---|---|---|
| 12–15 | +11 | editorial (R2.n counter) | OK |
| 53–55, 60 | 49–50, 55 | editorial (layout, header) | OK. Content: "Round 2", "blind fixes X1–X18" |
| 68 | 63 | X10 | OK |
| 78 | 73 | X11, X7 | OK |
| 88–89 | 83–84 | X5, X4 | OK |
| 96 | 91 | X9, X12, X13 | OK |
| 98 | 93 | H2 rulings | OK |
| 101–104 | 96 (+101–103 inserted) | editorial note; X10, X11 | OK |
| 190, 193, 196 | +181 (190 inserted), 184, 187 | X10 | OK. See C-nit1 |
| 199, 203 | 190, 194 | X1, X13 | OK |
| 264 | 255 | X14, X11 | OK |
| 285 | 276 | X3 | OK |
| 358 | 349 | MERGE_NOTES 1–2 | OK |
| 360 | 351 | X13, X10(c) | OK |
| 362–366, 368–371 | 353, 355–358 (367 unchanged) | X12 (A11 optional) | OK. The fourth bullet changes only b → b(κ), as stated |
| 374–411 | inserted after 360 | X5(a) (Lemma R2.1), X12 (Prop. R2.2) | OK |
| 425 | 374 | X5, X13 | OK |
| 448 | 397 | X8 | OK |
| 488 | 437 | X11 | OK |
| 490–511 | inserted after 438 | X11 (Prop. R2.3) | OK |
| 521 | 448 | MERGE_NOTES 1 | OK |
| 530 | 457 | X17 | OK |
| 554 | 481 | X15 | OK |
| 557, 564, 566 | 484, 491, 493 | X2 | OK |
| 572, 576–580, 584–590, 592 | 499, +502, 506, 508 | X5(a) | OK |
| 594 | 510 | X5 | OK |
| 597, 606–610 | 513, 522 | X4 | OK |
| 622 | 534 | X9 | OK |
| 637–648, 652 | 549–560, 564 | X9, X4, X12, X6 | OK |
| 656, 662, 666–668 | 568, 574, 578–580 | rulings; X18, X2, X15 | OK |
| 674–675 | 586–587 | rulings; MERGE_NOTES 1–2 | OK |
| 681, 683 | 593, 595 | X16; rulings | OK |
| 689 | 601 | X5 | OK |
| 696–698 | 608–610 | X10, X12, X11 | OK |
| 743–748, 752–753 | 655, +658 | X17 | OK |
| 760–763 | 665–668 | rulings; X13, X11, X7 | OK |
| 768–780 | +672 | MERGE_NOTES 3 (§13 Deferred results) | OK. See C-nit1 |

**C.2 Every X-item's ruled location was handled.** X1 (via Def. 3, the "[0, ∞)" option, so R1 l.200, 202, 215, 411 need no edit), X2 (557, 666), X3, X4 (597, 606–610, 89, 644), X5 (425, 366, 594, 689, 572), X6, X7 (78, 763), X8, X9 (96, `tab:verif`), X10 (68, 104, 190–196, 360, 696), X11 (78, 264, 488, 698, 762), X12 (96, 362–371, 646, 697), X13 (96, 203, 360, 425, 761), X14, X15 (554, 666), X16, X17 (530, `tab:sp`), X18 (662, 667). None is missing.

**C.3 Lines that unification.md calls unchanged.** The diff shows no hunk outside the ranges of §4, so every other line is byte-identical to `rounds/R1/merged.tex`. **No unlisted change.**

**C.4 Minimal-fix principle (MERGE_NOTES 3).** Each kept NEW statement is needed by its X-item:
- Lemma 2(f) by X10(a).
- Lemma R2.1 and Prop. 16(b)(f) by X5(a), which asks for the lower bound and the minimal onset through Lemma 2(d).
- Prop. R2.2 by X12, for "H = b either".
- Prop. R2.3 by X11, for the two-point example and its floor-free variant.
- The early point mass and α = 1 are fixes, as MERGE_NOTES 3 says.

The every-H coverage that X12 calls optional, Astra's general-x bound and asymptotic onset, the A5 array, and the explicit evidence constant are deferred to §13. That is consistent.

| # | Item | Result |
|---|---|---|
| **C-nit1** | unification.md §4 row "190, 193, 196 \| 184, 187" | **nit.** 190 is inserted after R1 181; it does not change R1 184. §3 and §4 give Section 13 as 767–779, while the diff inserts 768–780. The difference is blank-line alignment, not content. Record only. |

---

## Counts

| | must-fix | should-fix | nit | observation |
|---|---|---|---|---|
| A | 1 (A1) | 1 (A5) | 4 (A2, A3, A4, A6) | 1 (O1) |
| B | 2 (B1, B2) | 0 | 0 | 0 |
| C | 0 | 0 | 1 (C-nit1) | 0 |
| **Total** | **3** | **1** | **5** | **1** |

No mathematical error was found on a changed line. Each of the three must-fix items is a one-clause edit.

## Must-fix list

1. **A1 (l.368).** In "If H < b(κ), Λ3S(H) holds at the floor κ and Theorem II covers A/B ∩ (T)(H,t)", restore the Λ1 hypothesis of Prop. R2.2(a): "… and, if Λ1 holds at that floor, Theorem II covers …".
2. **B1 (l.358).** The "κ is not a user setting" clause of D4 is quoted without its last two sentences and without an ellipsis. Quote it verbatim in full (PLAN_FINAL l.35), or mark the cut ("…") and say that only the first sentence is quoted. The heading-parenthetical wording "without their headings' dates" should also say that "after the R1 judge's flag" is omitted.
3. **B2 (l.674).** The Q5 ruling's condition 2 is truncated. Append "and that κ changes M, C and the onset but not the validity of either theorem" (rulings §4.4 Q5, item 2).

Should-fix: **A5**, the proposer tag for Prop. 16(f) in the label at l.592.
