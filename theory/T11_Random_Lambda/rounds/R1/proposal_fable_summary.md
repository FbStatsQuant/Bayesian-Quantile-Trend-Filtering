# R1 proposal, Adviser 1 (Fable): change summary

**PRE-REVIEW.** Base: `WRITEUP.tex` at e60a47d. Proposal: `rounds/R1/proposal_fable.tex` (116 pp, compiles clean). Written blind: I did not open any `proposal_astra*` file. No R or Python was run. The full record is Appendix B of the proposal.

## Fixes 1–7 (rulings.md)

| Fix | Where | How |
|---|---|---|
| 1 | `cor:A2`; new `cor:A2P4` | `cor:A2` is restated for priors with a density above the floor (P2, P3), label CONDITIONAL on (L4b), with the reason and the targets where (L4) is not triggered. P4 becomes `cor:A2P4`, PROVED via (L4a), with its own proof heading. Carried to the Summary, claim table, check table 2, §§6–9. |
| 2 | new `prop:L2nn`, §3.5; proof in §10.3 | "L2 is not necessary", PROVED, full proof (mixture posterior; atom evidence ≤ (2^{r−1}e^{−n²})^m by Hadamard; G⁰ evidence ≥ e^{−Cn}). O6 relabelled; what stays open is stated. |
| 3 | `prop:tlg`(c); check table 1 row 2F; O2(i) | (L4a) fails at targets with Ax < K(ℓ_n)/2; it can hold within a constant factor of the floor. |
| 4 | `cor:A1L`; Summary; "The contrast"; §4.3; §8.2 | `cor:A1L` now states three regimes. The judge's sentence is in all four places. `prop:sharp`'s title names the tail. |
| 5 | `cor:A2`, `cor:A2L` row (a); "What the prior needs"; proof | The onset n ≥ (2κ)^{2(2r+1)}B_S^{4r} is in the rows and listed as oracle-type. |
| 6 | Summary; "Step by step" (§9.2) | Prop. 3, (37), (40), Lemma 24 and, through its proof, Lemma 19, cited from arXiv 2007.07472v8, which I checked. The table describes the published proof and does not vouch for it. |
| 7 | label of `prop:C` | The Theorem 1 sentence is restricted to r ≥ 2. |

Advisories adopted: A2a (`cor:A1`(b), with proof), A3 and F1 (wording), Ne3, Ne4. Not adopted: A2b, F5 (they need a new lemma for the unimplemented P4).

## Restructure (Large Prior template)

- **Headline, §3.2:** `thm:A`, `cor:A1`, new `prop:P12`, `cor:A2`: σ fixed, A/B alone, no moment condition; P1 and P2 proved to meet L1, L3 and the floor-order window.
- **Algorithm, §3.3 (new):** the Gibbs blocks and seven stated deviations (σ sampled; κ chosen; MCMC and frozen δ; cap fix and floored-move tests; summaries; one level; the paper's present runs).
- **Supporting, §3.4:** (M), `cor:A1L`, and the price of learning the scale.
- **Not implemented, §3.8:** (L4a′), `thm:AL`, `rem:relaxed`, `cor:A2P4`, `cor:A2L`, the onset arithmetic. Nothing is deleted.
- Summary, claim table, owner paragraph and Meng paragraph follow this order. "Partly true" is kept.

## G1/G2 section (§5, new)

- Nine candidates (G, Gn, P1, P2, Gg, Ggf, B0, P3, P4): conditions met and what is proved; the sampler each implies; the gaps to the theorem; VS/S against every hypothesis; every claim paired with its check. **Every status is pending.** prop:B's contrast is proof only.
- Head's table: rows 1, 4, 6, 7, 8, 9 confirmed. Row 2: tail constant corrected; "no adaptation" holds at a fixed scale only. Row 3: (L4a′) qualified. Row 5: "no adaptation" is not proved, and "L2 at the Theorem 1 row only" needs a_n ≥ c·n.
- On VS and S the headline's hypotheses hold. (L4b) holds only at a fixed σ₀ of about 0.3–0.5, above the scale a sampled σ settles at, so P2's faster rows are not statements about the algorithm as run.

## Labels changed

- `cor:A2`: "PROVED under (L4a), CONDITIONAL under (L4b)" → **CONDITIONAL on (L4b)**.
- O6: OPEN → **settled in general (the necessity claim is FALSE); OPEN in restricted forms**.

## Statements changed, with the reason

- `cor:A1`: part (b) added (advisory A2a, asked for by brief §13).
- `cor:A2`: density priors only, (L4b) in the hypotheses, row (a) onset (Fixes 1, 5).
- `cor:A1L`: parts (a)–(c) (Fix 4, Ne4). `cor:A2L`: row (a) onset (Fix 5).
- `prop:tlg`(c): qualified (Fix 3). `prop:sharp`, `thm:AL`: title only.
- `thm:A`, `thm:V1`, `thm:V2p`: unchanged.

## Statements added

`prop:L2nn` (Fix 2, head's ruling); `prop:P12` (the brief asks for a specific prior proved to meet the conditions); `cor:A2P4` (part of the base's cor:A2); `lem:grow` (to confirm or correct head's rows 5–6).

## Not done

No Engineering result later than the plan's 12-03 entries was seen. The paper's margins and V* were not recomputed. B_S for VS was not computed.
