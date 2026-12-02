# Fidelity audit of the proposed §3.5

Reviewed PAPER_STATEMENT.tex at 629b568 against WRITEUP.tex at 2cdb8f3 under reviewer-brief item 7. Locations below are source lines at those revisions. The displayed posterior, D1–D6, the default, the oracle inequality and the five displayed rate rows agree with their sources. In particular D5 is imposed on the dilated law at the correct endpoint, its trigger is unchanged, and the theorem uses the same H as Assumption C when absorbing the exceptional probability.

**A-PS1 — major. Full-class conclusion, line 129 (WRITEUP prop:E4, 407–412; O3).** The sentence calling the faster exponent open for this default contradicts E4. At the stated bounded-variation knot, the expected posterior mass in *every* fixed-multiplier ball of squared radius order n^(-(2r−1)/(2r)) tends to zero. The row-(1) exponent exceeds that exponent by 1/[2r(2r+1)]. Thus even a fixed power of log n multiplying the faster radius gives an eventually smaller ball, whose expected mass also tends to zero. O3's general question about other priors or estimators cannot be specialized to an open question about this posterior on the full class containing that knot. **Fix:** replace the last sentence of line 129 with the E4 exclusion for this default on a class containing its knot.

**A-PS2 — major. Verification scope, proposition heading and line 98 (WRITEUP prop:E1(c),(d),(f), cor:E3 proof).** The prose gives n_* as an onset for satisfying every prior condition. It is an onset for the margin inequality in D5. D2 also depends on the target. For example p = ℓₙ/2 has zero mass on [p/2,p] for *every* n. D6 includes a lower and an upper size bound on x that the prior cannot verify. E3 checks admissibility row by row for sufficiently large n. **Fix:** identify n_* as the margin threshold only and explicitly retain the window and size checks at the chosen target in the summary of the verification.

**A-PS3 — major. Sobolev inclusion, line 129 (WRITEUP prop:E5(a), 438–440; lem:mass).** The block gives just an integral of the squared derivative. E5(a) assumes membership in W^{r,2}[0,1]. Reading the derivative as an ordinary almost-everywhere derivative would admit the E4 knot itself: its rth derivative vanishes away from the knot, while its distributional rth derivative has a point mass. The grid-difference bound invoked here requires the Sobolev assumption. **Fix:** restore “f ∈ W^{r,2}[0,1] with ‖f^(r)‖₂ ≤ B_S.”

**A-PS4 — minor. Prior dependence, line 125 (WRITEUP def:effP4; cor:E3).** The phrase “the prior does not” includes κ and k among the quantities on which it disclaims dependence. Both appear in the truncation of the exponential prior through κ^(−1/r)n^(1/(2r)), r = k+1. This repeats the source's A-FI4 wording. **Fix:** say that the prior uses the working order and shipped constants and requires no class or noise parameters.

**A-PS5 — minor. Noise counterexample, line 64 (WRITEUP prop:E5neg(i), 458–461).** The paper fixes τ in §3.1. The cited example is proved at τ = 1/2, whereas “for some noise law ... and some truth” leaves the already-fixed τ in force. The median example suffices to explain why a theorem covering all fitted levels needs an additional assumption. **Fix:** introduce it explicitly as an example at the median.

**A-PS6 — minor. General-prior scope, Remark 4, line 132 (WRITEUP thm:E2, cor:E3 last part, sec:effective).** The final scope sentence assigns “the results” to the specific prior (2), although both the displayed theorem and the immediately preceding general floor-window assertion quantify over other data-free laws. The implementation boundary applies to these laws too. **Fix:** describe the scope as a single fitted level with a data-free prior, with (2) as the verified default.

**A-PS7 — minor. E1 crosswalk, line 144 (WRITEUP prop:E1(a)–(f)).** The mapping by sentence number is shifted by the introductory “Let G ...” sentence. More substantively, “sentence 5 is E1(e)” suggests that the IG assertion verifies positivity and inverse moments, which the same crosswalk correctly lists as omitted. The main block identifies the distribution only. **Fix:** use clause names instead of ordinals and map the IG identification to def:effP4, recording E1(e)'s positivity and moment conclusions as omitted.

**Compactness.** In the pinned PDF the rate table ends on page 2. Its qualifications and Remark 4 occupy part of page 3 before the appendix display and reviewer crosswalk. The remaining prose is tied to theorem interpretation or scope. The already planned relocation of numerical detail is outside this findings count.

**Overall verdict**

Theorem 3's displayed inequality, its constants and the five rate rows match E2 and E3.  
The full-class statement, verification onset and Sobolev inclusion require correction before insertion.  
**0 fatal, 3 major, 4 minor.**
