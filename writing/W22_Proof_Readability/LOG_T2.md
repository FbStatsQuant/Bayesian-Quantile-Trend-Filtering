# W22 LOG — T2 writer (A.12 Proof of Theorem 2, A.13 Truncated Gamma prior)

Date: 2026-12-09. File edited: `writing/W22_Proof_Readability/parts/T2.tex` only (baseline lines 481–645 of `paper/sections/appendix_theory.tex` at `855ccecc`). Nothing in `paper/` was touched. No commit, no push, no R or Python.

Read before drafting: `BRIEF.md`, `WRITER_COMMON.md`, the proofs in the Padilla PDF (Appendices A–C), `STYLE_NOTES.md`, and every T1 result that A.12 cites.

## 1. Summary

- **Mathematics and proof strategy: unchanged.** Every statement (Lemmas `pf:lem:tp`, `pf:lem:gap`, `pf:lem:sup`, Proposition `pf:prop:exprior`) has the same hypotheses, conclusions, quantifiers, ranges of n and constants as the baseline. Every proof step of the baseline is still present.
- **The `n^p eta_n -> 0` clause is kept** in the statement of Lemma `pf:lem:sup` and in its proof, at full strength (for every p > 0).
- **Constants: none replaced.** The part contains no decimals. The explicit numbers 5/16 and 64 in `c_sup` and `c_(l)` are displayed in `theory.tex` after Theorem 2, so they stay.
- **Suspected baseline gaps: none.**
- **Build:** 0 errors, 0 undefined references or citations, 0 multiply defined labels, 0 overfull boxes in A.12–A.13.

## 2. Changes by unit

### A.12, opening (baseline: one paragraph, then the display `pf:eq:joint`)
- **Directive 1 (framing).** New paragraph "Outline of the proof": the main difference with Theorem 1 (the restriction to C couples the levels), and four numbered steps: conditioning, separation, supremum-norm concentration, transfer. Step 1 displays the key inequality Pi_C(theta_j in A | y) <= Pi_j(A | y) / Pi^⊗(C | y) and names the main task (a lower bound on Pi^⊗(C | y)). Step 3 says why Theorem 1 alone is not enough (the ordering is required at every index; Delta_n^2 is an average). This is not the sketch of Section 3.4: it is organized around the inequality and the lemmas. The run-in headings of the proof of the theorem point back to these steps ("step 3 of the outline"), the same wording that T1 uses in A.11.
- **Directive 3.** "By Tonelli's theorem" removed; the sentence now says "After a change in the order of integration". Kept in substance: the two integrals are the numerator and denominator of `eq:post-random`; `pf:eq:uniform-proper` holds for each y uniformly in lambda, so the argument of Appendix `pf:sec:mix` applies **at each fixed y** to every probability distribution G_n (the W21 check item "(at fixed y)" is kept).
- Display `pf:eq:joint` unchanged.
- Content and strategy unchanged.

### Lemma `pf:lem:tp` (Product conditioned on C)
- **Directive 2.** New lead-in paragraph: what the lemma shows, that (c) is the inequality used later and (d) is what allows expectations, and that the lemma needs only the independence of the penalties.
- **Statement.** Wording only: "(atoms allowed, no moment assumed)" → "it may have atoms, and no moment is assumed"; "Fix y in (a)–(c)" → "In (a)–(c), y is fixed"; "(as in (Λ0))" → "as (Λ0) requires". The closing remark of the baseline statement ("The independence of the penalties is used in the first equality of `pf:eq:tonelli`; neither (Λ1) nor the support condition is used") is a comment on the proof, not a hypothesis or a conclusion; it moved to the lead-in paragraph, with the same content. Parts (a)–(d) and the displays `pf:eq:tonelli`, `pf:eq:tp` are unchanged. **Part (d) is kept**, because it is part of the statement.
- **Directive 3.** Proof of (a): dropped "Tonelli's theorem makes \bar\Psi_j Borel in (0,∞]" and "C is closed, so the integrand is nonnegative and jointly Borel". Kept: \bar\Psi_j is positive and finite almost everywhere because 0 < Z_j < ∞, hence the densities. Proof of (d): from four lines of Tonelli/Borel prose to three sentences (continuity in (y, θ, λ); ratios of measurable functions with positive denominators).
- **Directive 6.** Proof of (a): the factorization over the product measure G_n^⊗ is now a displayed chain. Proof of (b): the box argument is spelled out (θ_ij < j+1 < θ_{i,j+1}); the three conclusions come in order (positivity, the identity for Z_C, then `pf:eq:tp` by cancelling the factor ∏ Z_j). Proof of (c): a displayed chain with one "where" sentence.
- Content and strategy unchanged.

### Lemma `pf:lem:gap` (Separation of the true curves)
- **Directive 2.** New lead-in: no separation is assumed; the distribution function rises by at least τ_{j+1} − τ_j between the two quantiles and with slope at most \bar f near the τ_j-quantile; g_0 is the only place where the spacing of the levels enters.
- **Statement.** Verbatim.
- **Directive 6.** Proof unpacked into named moves: F(θ*_ij) = τ_j; d > 0; the case d ≤ L with a displayed inequality; the case d > L.
- Content and strategy unchanged.

### Lemma `pf:lem:sup` (Supremum-norm concentration)
- **Directive 2.** New lead-in: this is the key step; it reuses the set A_n and the events Ω_E, Ω_G of A.11 for a different purpose; by Lemma `pf:lem:local`(a) the bound `pf:eq:out` also bounds the mass of {‖θ − θ*‖_∞ > s_n}; no new estimate is needed.
- **Statement.** Same definitions of s_n, η_n, c_sup, n_sup; same two conclusions for n ≥ n_sup; same "Moreover" clause (s_n → 0 and **n^p η_n → 0 for every p > 0**) and the same dependence claims, now in three short sentences instead of one long one.
- **Directive 6.** Proof in three run-in parts.
  - *The posterior bound*: one aligned chain, Π(A_n^c | y) = ratio ≤ d_n^{-1}∫… ≤ right side of `pf:eq:out` ≤ η_n, followed by one "where" sentence (`pf:eq:mix`, `pf:eq:den`, `pf:eq:out`, the upper bound of `pf:eq:eo`).
  - *The probability of the event*: the two bounds 5/(4x) ≤ (5/16)κ'^{1/r} n^{-1/(2r)} and 64/(f² nρ_n²) ≤ (64/f²) n^{-1/(2r)} in one display.
  - *The limits and the constants*: the local symbol c_η = 4(C_D + B_2)C_1' is introduced; all the facts of the baseline are kept (exponent is o(α_n) and o(n); α_n/log n → ∞; **α_n = o(n)**, the W21 check item; √n ρ_n/α_n = 4/(f √n ρ_n) → 0; √n ρ_n ≤ n), and the proof now says how they combine: the two prefactors are at most 1 and (2n)^r, and both terms still vanish after multiplication by n^p.
- **Directive 3.** Nothing to drop here.
- Content and strategy unchanged.

### Proof of Theorem `thm:joint`
- **Directive 1/2.** A two-sentence transition before the proof; run-in headings that name each step and point to the outline. Same order of steps as the baseline: rescaling; supremum norm at each level; Theorem 1 at each level; constants and threshold; the constraint; transfer; expectation; conclusion.
- **Directive 6.**
  - *Rescaling*: the two inclusions are displayed, and each is tied to the condition it gives (support condition; (Λ1) on the larger window). The rescaled problem of level l is described in three plain sentences (prior, data, target).
  - *Supremum norm*: says why one sequence s_n serves all levels (the lower constant is \underline κ at every level), and that c_(l) is c_sup with (σ_0l κ', σ_0l f) in place of (κ', f).
  - *Theorem 1 at each level*: its conclusion at level l is now displayed (new label `pf:eq:thm1-l`), so the expectation step can cite it.
  - *Constants*: one sentence says what each of the three requirements of `pf:eq:n0` is for.
  - *The constraint*: the "where" sentence names the triangle inequality, Lemma `pf:lem:gap` and the second requirement of `pf:eq:n0`.
  - *Transfer*: the "where" sentence names the union bound, Lemma `pf:lem:tp`(c) and `pf:eq:Cc`.
- **Directive 3.** The measurability sentence of the expectation step ("Since A_j and U are Borel, … are Borel measurable by Lemma (d), so their expectations exist") is now one clause ("By Lemma `pf:lem:tp`(d), … are measurable functions of y, so we can take expectations").
- Displays `pf:eq:sup-l`, `pf:eq:MC`, `pf:eq:n0`, `pf:eq:Cc` and the constants M, C, c_(l), n_0 are unchanged.
- Content and strategy unchanged.

### A.13 and Proposition `pf:prop:exprior` (Truncated Gamma prior)
- **Directive 2.** New lead-in: (Λ0) and the support condition hold by construction; the substance is the mass of the window; (Λ1) only needs exp{−B_1 n^{1/(2r)}}, and the prior has the polynomial order n^{−a_0/2}, because after multiplication by the rate the window has endpoints of order n^{−1/2}, where the Gamma(a_0, 1) density is of order t^{a_0−1}.
- **Statement.** Verbatim.
- **Directive 6.** Proof in three moves: (i) G_n is well defined, (Λ0), support condition; (ii) the window: conditioning divides by a probability at most 1, change of scale to Gamma(a_0, 1) with γ_n = b_0 κ n^{−1/2}, then one aligned chain with a "where" sentence (e^{−t} ≥ e^{−b_0 κ'} on the range; γ_n^{a_0} = (b_0 κ)^{a_0} n^{−a_0/2}; a_0 Γ(a_0) = Γ(a_0 + 1)); (iii) (Λ1) with B_1 = 1, and why n_1 depends only on (a_0, b_0, κ, κ', r).
- The closing remarks (exponential case; G_n is the prior before the reduction; the consequences for Theorems 1 and 2) are kept, split into two paragraphs.
- Content and strategy unchanged.

## 3. Directive 5 (notation)
No "∋"-style shorthand occurred in this part. Scrubbed: parenthetical telegraphic hypotheses in Lemma `pf:lem:tp`; "Θ-marginal" → "marginal in Θ".

## 4. Labels
- **Kept (all 14 of the baseline):** `pf:sec:joint`, `pf:sec:prior`, `pf:lem:tp`, `pf:lem:gap`, `pf:lem:sup`, `pf:prop:exprior`, `pf:eq:joint`, `pf:eq:tonelli`, `pf:eq:tp`, `pf:eq:sup`, `pf:eq:sup-l`, `pf:eq:MC`, `pf:eq:n0`, `pf:eq:Cc`.
- **Added (1):** `pf:eq:thm1-l` (the bound of Theorem 1 at level l).
- **Removed:** none.
- External labels in my part (`pf:sec:joint`, `pf:sec:prior`, `pf:prop:exprior`) are intact.

## 5. A.1 coordination (`parts/A1_REQUESTS.md`)
- I posted three requests (R1 standing measurability sentence and the pointer to Lemma `pf:lem:tp`(d); R2 the paragraph "Several quantile levels"; R3 the constants list) and two notes (N1 the T1 results and equations that T2 cites, including that 5/(4x) and 64/(f² nρ_n²) must keep their constants because c_(j) is displayed in `theory.tex`; N2 the wording in A.12 that describes A.11).
- No written T1 answer yet at the time of this log. I checked T1's text directly (at 849 lines; it has changed since, so the assembly build should confirm): A.1 has the standing sentence and still points to Lemma `pf:lem:tp`(d); the paragraph "Several quantile levels" and the constants list are as T2 needs; `pf:eq:uniform-proper`, `pf:eq:mix`, Appendix `pf:sec:reduction`, Lemma `pf:lem:den` (5/(4x)), Lemma `pf:lem:local` (a) and (b) (64/(f² nρ_n²)), `pf:eq:eo`, `pf:eq:den`, `pf:eq:out`, the set A_n and the dependence of C_1', B_2, C_D are all unchanged in content. No A.1 change is needed for T2.
- T2 adds no shared symbol. One symbol local to a proof: c_η (proof of Lemma `pf:lem:sup`).

## 6. Pages (scratch build)
- **Baseline** (both parts at `855ccecc`): 72 pages; A.12–A.13 run from p. 48 to p. 52, about 4.2 pages.
- **T2 rewritten, T1 at baseline:** 75 pages; A.12–A.13 run from p. 48 to p. 55, about 7.2 pages (**about +3.0 pages**).
- **T2 rewritten, T1 in progress:** T1 was still changing between my builds. With T1 at 849 lines: 84 pages, my part pp. 57–65. With T1 at 769 lines (my last build): 83 pages; A.12 starts on p. 56, A.13 on p. 63, Appendix B on p. 64, so my part is **pp. 56–64**, about 7.3 pages.
- My growth is at the top of the "+1 to +3 pages" guidance for T2. First draft was +3.7; I cut two displays, three paragraph headings and several recap sentences to get here. If the Writing head needs more room, the cheapest further cuts (about 0.4 page in all) are: the display in step 1 of the outline, the sentence on the three requirements of `pf:eq:n0`, and the transition before the proof of the theorem.

## 7. For the Writing head
- **Total page count.** The combined scratch build is 83 pages at my last build (84 one build earlier), above the 77–82 cap of BRIEF §3.6. T2 accounts for +3; the rest is T1's part at its current state.
- **Overfull boxes in the combined build are all in T1's lines** (at my last build, assembled lines 122–123, 303, 670–672, 679–681, 701, 716–718, 734–736; T1.tex had 769 lines, so T2 starts at line 770). None is in T2.
- **Rebuild at assembly.** T2 cites T1 by label only; references resolved against T1's text at my last build. T1 was still changing, so the page numbers above will move.
- **Not a gap, for the verifier's attention.** In the proof of Lemma `pf:lem:sup`, the limit n^p η_n → 0 needs c_η n^{1/(2r)} = o(α_n) and = o(n), α_n/log n → ∞ and the bounds on the prefactors. The fact α_n = o(n) (W21 check item 5) is kept and is used to pass from o(α_n) to o(n).
