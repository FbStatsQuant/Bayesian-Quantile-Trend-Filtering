# T-11 · Round R6 · Judge's rulings (Fable, standing judge)

- **Text ruled on:** the frozen copy `rounds/R6/base/WRITEUP_6cbcd46.tex`. All line numbers refer to it.
- **Reviews:** `review_fable.md` (F1–F2), `review_neon.md` (Ne1–Ne3), `review_astra.md` (A1–A4). 9 claims.
- **Known lists:** R0 F1–F18; my R1–R5 rulings; HQ N1–N9 and S1–S5; the parked R3 A2–A4.
- **How I checked:** each claim against the base text and the displayed statements it summarises, by hand. No interpreter was run. Nothing was committed or pushed.

**The line I applied, the same as in R1 to R5.**
- A summary sentence that says what is proved, and for which priors and conditions, and that is false as written in its own setting, is substantiated, even when nothing else depends on it.
- A sentence that is true under a reading the document's own definitions support, and can be misread, is a nitpick. So is an inexact clause in an explanation of how a proof works, when the proof is right (R2 Ne3, R5 A2).
- A further result the text could add is not a defect.

**R6 is NOT clean: five claims are substantiated, all minor. After deduplication they make three fixes.**

---

## 1. Rulings

| ID | Ruling | One-line reason |
|---|---|---|
| F1, Ne3 | **SUBSTANTIATED** (minor) | l.824 ends with an "In one sentence" that is the uncorrected twin of l.132. As written, each clause drops a hypothesis: "a prior on λ adapts" (the fixed Gamma prior does not: prop:fg, and the same paragraph says so); "with a lower bound on λ … it keeps the Theorem 1 rate" (a floor alone supplies no window, l.302; with σ learned it fails without a moment, prop:B1); "and improves it on smoother truths" (P1 does not, prop:B; for P2 and P3 only under (L4b) at a fixed scale). It is in the statements section, the source for the next sheet. |
| F2, Ne2 | **SUBSTANTIATED** (minor) | Q2, l.1469: "random λ without a floor" gets n^{−(2s−1)/(2s)} "under exact ALD (PROVED) or (em) (COND)", with no L1 and L2. The method's current prior is a random λ without a floor and fails L2 on every row; prop:fg gives it the slower exact rate. This is the omission I ruled on in R5 for O4, in the answer to Meng's second question. The first form at l.1467 has the same shape. Ne2's further point also holds: "Polynomials get x_n/n with x_n ≥ (log n)²" drops the upper end of the range and "above a floor". |
| Ne1 | **SUBSTANTIATED** (minor) | The table "Floor versus no floor", l.1391: "A/B with (L4) for adaptation. σ learned: in addition the moment condition (M)". Read as it stands, A/B, (L4) and (M) give adaptation with σ learned. That is not proved for the (L4b) branch (thm:A says so at l.325; O2(i)), and the prior-tail branch needs (L4a′), which among P1 to P4 only P4 has. It is the misreading HQ ruling 3 guards against. l.1394 has the same fault under the heading "(P1 to P4)": it names "(L4)" with no scale and does not exclude P1. |
| A1 | NITPICK | The row for prop:tlg (169) says that where (L4) is triggered the route is (L4b). Part (c) of the proposition ends the same way ("therefore uses (L4b)"). Astra's example is right: in a thin range next to the floor (L4a) can also hold. So the row leaves out an alternative there; it does not claim anything unproved, and the rate in that range is the floor-order rate up to constants. The label of cor:A2 (384) states the exact range. |
| A2 | NITPICK | thm:V2p (618–623) assumes "L1–L2" and concludes "for each row". The definition of L2 says "for a single class only its window is required" (275), and thm:V1 says "for the truth's row". Read with the rows of the conclusion as the rows on which L2 is assumed, the statement is true, and that is the reading its proof and the claim table (168) use. Astra's example shows the other reading fails. One clause aligns the display (§4, note 2). |
| A3 | NITPICK | l.277: "L2 is a sufficient condition for the evidence bound. It is not necessary in general: Proposition L2nn … keeps every rate". The clause after the colon names what is kept, the rates. Astra is right that the example does not keep the absolute evidence bound. The sentence can be misread; nothing is claimed about the evidence bound elsewhere (105, 314, 402, 916, 931 all speak of rates). |
| A4 | NITPICK | l.1411 explains why no tail condition is needed with a floor: "this step uses only A, B and the floor". As a statement about noise assumptions, which is the subject of the paragraph, it is right. Read literally it omits V* ≤ V̄ and the evidence bound that turns lem:local(b) into a statement about the posterior; Astra's example shows a floor alone does not confine the posterior. It explains a proof mechanism and summarises no result. |

---

## 2. Fixes required (deduplicated)

Three fixes. Each changes one or two sentences or cells. None touches a proof, a displayed statement or a label of kind.

**Fix 1 (F1, Ne3). The second "In one sentence". Statement change.**
- l.824: replace the sentence "In one sentence: under a correctly specified likelihood a prior on λ adapts … is open." by the sentence of l.132, or by a pointer to it ("In one sentence: as at the end of 'Meng's story' in the Summary").

**Fix 2 (F2, Ne2). Q2, the two no-floor items. Statement change.**
- l.1469: "Truth rougher, random λ without a floor, for a prior with L1 and with L2 for the truth's row (the beta-prime prior, for instance; not the fixed Gamma prior). n^{−(2s−1)/(2s)}, the rate of Theorem 1 at the true order, under exact ALD with σ known or IG (Theorem V1, PROVED) or under A, B and (em) at a fixed σ₀ (Theorem V2p, COND)."
- l.1467, first form: "Without a floor, for a prior with L1 and with L2 on the Sobolev row: …".
- l.1467, polynomials: "Above a floor, polynomials get x_n/n for (log n)² ≤ x_n ≤ (2κ)^{−1/r}n^{1/(2r)}, with tail C/x_n, under the same conditions and factors."

**Fix 3 (Ne1). Two cells of the table "Floor versus no floor". Statement change.**
- l.1391, floor column: "σ fixed: A/B only for the rate of Theorem 1, with the floor-order window; for the faster rows, A/B with (L4b) (P2, P3) or with the prior tail (L4a) (P4). σ learned: A/B and (M) for the rate of Theorem 1; for the faster rows, A/B, (M) and (L4a′) (P4 only). The (L4b) route with σ learned is OPEN (O2(i))."
- l.1394, floor column: "P1: nothing faster at a fixed scale on the class of Theorem 1 (Prop. B). P2, P3 at a fixed σ under (L4b), and P4 (fixed σ via (L4a); σ learned under (M) via (L4a′)): the same exponent on the square-summable class, plus the rows for small V* and for polynomials, in their ranges; with no extra factor under a noise-dependent condition ((L4b), or the threshold of fixed-rate P4), or at a factor β_n with a prior free of noise constants (growing-rate P4; late onset)."

---

## 3. Sweep list for the sections the R5 sweep did not re-read (advisory; not rulings)

**What I read for this list.** Every sentence of: sec:changes, "Scope", "Meng's question" and "Changes relative to the theorem sheet" (813–841); sec:tradeoffs, all three subsections (1381–1432); sec:answers, all three subsections (1434–1529); and in sec:open the list "False" (2699–2714), Remark audit, the simulation proposal, "Where the drafts disagreed", the cross-audit and "Reading not completed" (2732–2776). Each against the displayed statement it cites.

**What I did not read for it.** The open items O1–O7 (2717–2731), which the R5 sweep covered and Fable re-checked; Appendices A to H, which record past passes.

**Group A. Sentences I would expect to rule substantiated if a reviewer raised them.**

| Line | Sentence | What is missing or overstated |
|---|---|---|
| 1403 | "The floor … is safe under A and B" | True at a fixed scale, with the floor-order window, on the class V* ≤ V̄. With σ learned a floor is not safe under A and B alone (prop:B1). |
| 1415 | "Proposition C is at fixed σ = 1 with noise that violates (L4b) …, so it contradicts neither Theorem A nor Theorem V2p" | The reason is wrong for thm:A: cor:A1 needs no (L4), and the law of prop:C(b) satisfies A and B. prop:C does not contradict thm:A because its priors have mass near constants, so L3 fails. For thm:V2p the reason is that (em) fails at σ₀ = 1 (prop:em(d)); a failure of (L4b) alone does not give that (Fable's note 2). |
| 1475 | "True, conditionally, at a fixed σ₀ under A, B and (em) (Theorem V2p)" | The prior: L1 and L2 on every row, as the item before it says for thm:V1. |
| 1413 | "(em) without a floor: adaptive bounds for every order s ≤ r" | The same: for a prior with L1 and L2 on every row. |
| 821 | "Version 1 adapts to unknown s ≤ r and radius" | The same. The R5 sweep made "L2 on every row" the wording wherever one fit is said to adapt; this sheet sentence was not reached. |
| 1417, last sentence | "Under exact ALD both treatments of σ are covered without a floor" | For priors with L1 and L2 for the truth's row. |
| 2707; 1466 | "'A deterministic λ benefits from a smoother truth.' FALSE at a fixed scale: Proposition B"; "at a fixed scale nothing is gained" | prop:B bounds the posterior spread, on the class of Theorem 1; it does not bound the error of an estimator (its own label, and my R2 ruling on tab:pairing). Write "its posterior does not contract faster at any truth of the class". |
| 2714 | "it needs a floor, or a noise condition, and with a learned scale a moment" | "Needs" asserts necessity. What is proved: failure without a floor for priors with mass near constants (props C, D); failure above every floor with σ learned and no moment condition (prop:B1). The minimal floor and the necessity of (M) law by law are OPEN. Every positive result also uses prior mass at a target. |

**Group B. Abbreviations or wording I judge acceptable; tighten in the same pass if cheap.**

| Line | Point |
|---|---|
| 818 | "Theorem AL and Corollaries A1L, A2L apply to every law satisfying A, B and (M)": also V* ≤ V̄ and the prior conditions of each result. |
| 824 | "with a growing rate β_n": the range β_n ≤ log n. |
| 1392 | No-floor cell "learned (under ALD) or fixed": fixed at σ_* under ALD, or at a σ₀ with (em). |
| 1393 | No-floor cell "adapts": under the noise assumption of the first row. |
| 1397 | "User constants: none" for B0 and B1, while the floor cell counts P4's shape. Say "none that a theorem constrains" (Fable's note 1). |
| 1469 | "No procedure can give the working-order rate there": uniformly over the class; the proposition is for N(0, 1) noise at the median. |
| 1476 | The heading "true as to the radius and to smoother subclasses" is conditional, as its body says. "The floor exponent and K(λ) encode k" leaves out P2's rate. |
| 1491 | "the exponent of Theorem 1 (Theorem V1, Corollary A1)": each under its hypotheses. |
| 1519 | "The cap is an asymptotic constraint": the bound holds at every n; its consequence for the growth exponent is asymptotic. |
| 521, 1417 | "With σ learned and a floor, contraction … holds under a uniformly integrable first moment": cor:A1L(c) also needs the floor-order window. The context supplies it in both places. This wording was mine (R1 Fix 4). |
| 2739 | The simulation proposal: "Expected if the conjecture holds: K(λ) of order n^{1/7} …" is a heuristic about the posterior of λ. No result of the note says where that posterior sits. Mark it as a heuristic. |
| 2749 | "A2's adaptive result is without a floor": for priors with L1 and L2 on every row. |
| 2756 | "fails for the ALD, Gaussian and uniform laws": Gaussian and uniform at the median. |

Everything else I read in those sections carries its hypotheses.

---

## 4. Verified, no action required (advisory)

One-clause edits for the four nitpicks, for the same pass.

1. **A1.** l.169: "at genuine faster targets its route under A/B is (L4b)". l.94: "cannot satisfy (L4a) at genuine faster targets".
2. **A2.** l.622: "Then for each row of Table rates on which L2 holds, and each truth of its class, …".
3. **A3.** l.277: "It is not necessary for the posterior rates in general: …".
4. **A4.** l.1411: "Among the noise assumptions this step uses only A and B. It also uses the floor, V* ≤ V̄ and, to pass from the bound on the unnormalised mass outside K_n to the posterior, the evidence bound at the target window."

No computation is requested.

---

## 5. Tally

| | Claims | IDs |
|---|---|---|
| **Substantiated** | **5** (3 fixes, all minor) | F1, F2, Ne1, Ne2, Ne3 |
| **Nitpick** | **4** | A1, A2, A3, A4 |
| **Already known** | **0** | — |

9 claims. None is fatal or major. No ruling touches a proof, a displayed statement or a label of kind. All three reviewers confirm that every line changed by the R5 sweep agrees with its displayed statement and that the R5 fixes resolve their points.

## 6. Status of this round

**R6 is not clean.** Five claims survive, in three places, so the cycle does not close on this text. All are in the sections that Appendix H says the R5 sweep did not re-read sentence by sentence. Section 3 lists what else I found there.
