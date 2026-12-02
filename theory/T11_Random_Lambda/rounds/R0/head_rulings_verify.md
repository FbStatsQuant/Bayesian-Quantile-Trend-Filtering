# R0-verify: head rulings (2026-12-02)

Source: `rounds/R0/verify_astra.md` (Astra), checking Fable's finalise at 1bb3069.

Result: 12 CLOSED (F1–F5, F9–F12, F14, F15, F17), 3 PARTIAL (F6, F7, F16), 3 REGRESSION (F8, F13, F18). The head accepts all 6 remaining items.

| F | Type | Head check | Ruling |
|---|---|---|---|
| F6 | PARTIAL | The counterexample law, with secants between τ/(2w) and τ/w, meets A/B with sw < L. "Excludes other memberships" overclaims. | ACCEPT: lines ~518 and ~927 say "interval certified by the displayed margins". |
| F7 | PARTIAL | A point mass at n^{2r} satisfies the floor but has no floor-order window. | ACCEPT: the admissible-target wording of AL's note goes into both summaries. |
| F8 | REGRESSION | At U=0 the log λ conditional has right tail exp((m − s_K/r)η), so it is integrable iff s_K > rm. Fable's "iff" is wrong. | ACCEPT: replace with "U>0 ⇒ proper for every shape; at U=0 improper iff m ≥ s_K/r". |
| F13 | REGRESSION | Gamma(n, 0.01) gives G([50n,100n]) → 1/2 by the CLT, with the mean at an endpoint. | ACCEPT: interior containment is a sufficient example only. |
| F16 | PARTIAL | Thm A's sentence "add (M) for learned scale" omits L4a′; the P3-calibrated branch is OPEN with learned σ. | ACCEPT: line ~325 and its synopsis follow AL's hypotheses, including L4a′ when triggered. |
| F18 | REGRESSION | Errors all equal to 1/4 give Δ²=1/16 but mean |error| 1/4 > η+η². Fable's added step is wrong. | ACCEPT: bad event Δ² > η², so step (2) gives η+η². |

**Root cause (for the ledger).**
- PARTIALs: each fix was applied at one location, and the same claim restated elsewhere was missed.
- REGRESSIONs: they all come from new detail Fable added beyond the finding.

**Remedy.**
- Fable makes the 6 line-located fixes and greps for every restatement.
- Astra re-verifies only these 6.
- No other text is touched.
