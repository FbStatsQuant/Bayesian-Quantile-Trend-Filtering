# T-11 v1 errata, candidate v1.1 (not applied)

**Base:** T-11 v1 is `WRITEUP.tex` at **cf5d81e**, frozen after the clean round R7 (2026-12-02; OWNER_RULES T22). v1 is unchanged.

**What this file is.** It lists the one-clause edits the standing judge offered for the six R7 nitpicks (`rounds/R7/rulings.md` §3), plus the reviewers' optional notes.
- None is required: R7 ruled all of them nitpicks.
- If they are applied, the text becomes v1.1, and v1.1 gets a short confirmation round, **only when HQ says so** (T22).
- Line numbers refer to `rounds/R7/base/WRITEUP_cf5d81e.tex`.

| # | Line | Current reading (summary) | Proposed edit (judge's wording) | Why |
|---|---|---|---|---|
| 1 (A1) | 117 | The faster-bound conditions list one condition more than the theorems use. | "For the faster bounds, at admissible targets, L1 and L3 stay, the window moves to the comparison target (L2 at that target), and, when triggered, …" | The current text is true but weaker than proved. |
| 2 (A2) | 744 | "The constants M and C depend on V̄, κ and the margins; the prior does not." | "The constants M and C depend on V̄, κ and the margins; the prior uses κ and none of V̄ and the margins." | **The judge's closest call.** The current sentence is literally false for κ, because the prior's floor uses κ. The same list says the user supplies κ. |
| 3 (A3) | 1470 | "the rate of Theorem 1 at the true order" | "the rate of the truth's row (for s ≥ 2, the rate of Theorem 1 at the true order)" | At s = 1 the paper's Theorem 1 is not stated. |
| 4 (A4) | 1477 | The deterministic λ "provably does not" contract at the truth-suited rate. | "provably does not at targets whose comparison radius is of smaller order than n^{−1+1/(2r)}" | It makes the scope of the denial explicit. |
| 5 (A5) | 1488, 1510 | "spread λ^{−1/r}" | 1488: "the variance term λ^{−1/r} = K(λ)/n of the oracle radius". 1510: "the posterior spread at the floor order and at the working-order knot". | Terminology: the current term reads as a posterior spread. |
| 6 (A6) | 2740 | Both simulation predictions would be unproved even if O1 held. | "the two orders below the threshold would be unproved even if O1 held; the branch β > 6 is O1's own conjecture" | Wrong for the branch β > 6. It is cautious, and sits in a proposal. |
| 7 | 125, 1477 | "gains nothing" / "gets nothing faster" (Fable R7 note) | "its posterior contracts no faster at any truth of the class of Theorem 1", as elsewhere | Consistency with the sweep wording; each is true as it stands. |
| 8 | App. I, entry for l.1412 | (Neon R7 note) | As in Neon's R7 review | Record wording. |
| 9 | 226 | "The floor is ℓ_n = κn^{(2k+1)/2} = κn^{r−1/2} for a user constant κ > 0." | "… for a fixed constant κ > 0. In the product κ is a fixed default (κ = 10⁻⁴ on raw λ) that the user never sets." | Wording item, from the HQ ruling of Thu 2026-12-03. The T21 R1 judge noted it (rulings §6), and PLAN_FINAL D4 says the user never sets κ. The v1 text calls κ "a user constant". Item 2's "the user supplies κ" should be read the same way if v1.1 is applied. |

**Process if applied:**
1. One adviser applies items 1–8 verbatim and records them in an App. J.
2. Round R8 confirms them, with the three standing reviewers and the judge, scoped to these lines.
3. v1 stays frozen unless HQ promotes v1.1.
