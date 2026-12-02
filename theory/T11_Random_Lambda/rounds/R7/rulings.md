# T-11 · Round R7 · Judge's rulings (Fable, standing judge)

**R7 is CLEAN: 0 substantiated, 6 nitpicks, 0 already known. No fix is required.**

- **Text ruled on:** the frozen copy `rounds/R7/base/WRITEUP_cf5d81e.tex`. All line numbers refer to it.
- **Reviews:** `review_fable.md` (no claims), `review_neon.md` (no claims), `review_astra.md` (A1–A6). 6 claims.
- **Known lists:** R0 F1–F18; my R1–R6 rulings; HQ N1–N9 and S1–S5; the parked R3 A2–A4.
- **How I checked:** each claim against the base text and the displayed statements it concerns, by hand. I also read the three R6 fixes in the frozen text (l.826; l.1468 and l.1470; l.1393 and l.1396) and five of the Group A sweep sentences (l.823, 1404, 1412, 1414, 1416): all are in and agree with their statements. No interpreter was run. Nothing was committed or pushed.

**The line I applied, the same as in R1 to R6.**
- Substantiated: a sentence that says what is proved, for which priors and under which conditions, or what a prior is, and that is false as written in its own setting, so that a reader relying on it would hold a false belief. Also a label or claim-table entry that drops a hypothesis of its displayed statement.
- Nitpick: a sentence that is true as written but weaker than what is proved (R1 F5); a sentence that is true under a reading the surrounding text fixes (R4 A1, R6 A3); an attribution or an interpretation that is defensible; an inexact clause in an aside that no statement, label or conclusion uses (R3 F3, R3 A7, R4 F1).

---

## 1. Rulings

| ID | Ruling | One-line reason |
|---|---|---|
| A1 | NITPICK | l.117 lists the sufficient conditions for the faster bounds as the three headline conditions "in addition" to L2 at the target and (L4). That set is sufficient, so the sentence is true as written. Astra is right that thm:A and thm:AL use the window at the target only, and that the growing-rate P4 has no floor-order window with a fixed B₁. So the sentence is weaker than the theorems, as in R1 F5; it claims nothing unproved. |
| A2 | NITPICK | l.744: "The constants M and C depend on V̄, κ and the margins; the prior does not." Read to the letter, the ellipsis takes κ with it, and the prior does depend on its floor constant. The same bullet begins "They need only … any κ", the first bullet says the user supplies κ, and l.742 says what is removed from the prior: V*, the margins and the noise scale. No reader can take from the sentence that a floored prior is free of its floor. A slip of wording. This is the closest of the six calls. |
| A3 | NITPICK | l.1470 glosses n^{−(2s−1)/(2s)} as "the rate of Theorem 1 at the true order". At s = 1 that order is k = 0, where the paper's Theorem 1 is not stated. The rate itself is correct at every 1 ≤ s < r and is attributed to thm:V1 and thm:V2p in the same sentence. The gloss names the form of the exponent; it is an attribution, and it is exact for s ≥ 2. |
| A4 | NITPICK | l.1477: under (L4) "the trend contracts at the rate of a comparison penalty suited to the truth; … a prior concentrated at the floor order … provably does not (Proposition B)". As the denial of that adaptive property it is true: at truths whose suited rate is of smaller order than n^{−1+1/(2r)}, prop:B excludes it. Astra reads it as "at no admissible target", and at a target next to the floor the two rates coincide. The sentence does not say that. |
| A5 | NITPICK | "Spread λ^{−1/r}" at l.1488, 1265 and 1510. For the prior it is the radius at which the small-ball cost is of order K(λ), which (F4) and lem:contrast give at every λ; Astra's own computation agrees with that (the mass of such a ball is e^{−cK(λ)}). l.1265 and l.1510 cite the two propositions that prove a posterior spread, and l.1265 states their scope. An interpretation, defensible as written. The omitted factor (log n)^{−1/(r(2r+1))} at l.1488 does not change "wider than his rate". |
| A6 | NITPICK | Holds: at l.2740 the clause "which would be unproved even if the conjecture O1 held" is right for the two orders below the threshold and not for the branch β > 6, which is O1's own conjecture (l.2720: "the posterior of λ stays at the floor"). The clause sits in a simulation proposal marked "not a request; nothing was run", it errs on the cautious side, and it describes nothing proved. An aside of the kind of R3 F3 and R4 F1. |

Fable and Neon filed no claims. Both checked every line changed since R6 against its displayed statement in both directions and confirm that the three R6 fixes, the sweep list and the four one-clause notes are carried out.

---

## 2. Fixes required

None.

---

## 3. Optional one-clause edits (advisory; not required)

Whether to apply any of these after the closing round, and what that means for owner rule R5, is for the Theory head and HQ.

1. **A1, l.117.** "For the faster bounds, at admissible targets, L1 and L3 stay, the window moves to the comparison target (L2 at that target), and, when triggered, …".
2. **A2, l.744.** "The constants M and C depend on V̄, κ and the margins; the prior uses κ and none of V̄ and the margins."
3. **A3, l.1470.** "the rate of the truth's row (for s ≥ 2, the rate of Theorem 1 at the true order)".
4. **A4, l.1477.** "provably does not at targets whose comparison radius is of smaller order than n^{−1+1/(2r)}".
5. **A5, l.1488 and l.1510.** "the variance term λ^{−1/r} = K(λ)/n of the oracle radius"; at l.1510 "the posterior spread at the floor order and at the working-order knot".
6. **A6, l.2740.** "the two orders below the threshold would be unproved even if O1 held; the branch β > 6 is O1's own conjecture".
7. Fable's note (l.125, l.1477) and Neon's note on the Appendix I entry for l.1412 are sound and optional.

No computation is requested.

---

## 4. Tally

| | Claims | IDs |
|---|---|---|
| **Substantiated** | **0** | — |
| **Nitpick** | **6** | A1, A2, A3, A4, A5, A6 |
| **Already known** | **0** | — |

## 5. Status of this round

**R7 is clean.** No claim survives on the text `cf5d81e`. Two of the three reviewers filed no claims, and the third describes its six as interpretation and attribution, which is how I rule them. Whether the cycle closes on this is the Theory head's and HQ's decision under owner rules R2 and R5.

What this verdict does and does not cover. Over R1 to R7 I ruled on every claim filed and checked each against the text. I did not re-derive every proof from scratch; the reviewers did that across the rounds, and Fable's reviews list which proofs were checked line by line. Never re-derived by anyone in this cycle: the constants of (F3), (F4) and (F6) quoted from the paper's appendix, the Lean files, and the mixed-normal and Beta columns of Table l4b.
