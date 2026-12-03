# T21 Round 1 — judge rulings

**Judge:** independent (OWNER_RULES T23). I wrote none of the documents or reviews below.
**Ruled on:** `rounds/R1/merged.tex` at commit 7ea4150, with `unification.md`, against the three council files (`council_fable.md` F1–F9, `council_astra.md` A1–A18, `council_neon.md` N1–N6).
**Checked against:** the frozen T-11 text (`git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`, cited as W:line), `hq/T21_menu/PLAN_FINAL.md` (D1–D8, D4 as revised 12-03), `H2_QUESTIONS.md`, `sweep.md`, `divergence_sol.md`.
**Method.** Every claim was re-derived by hand from the cited lines. No interpreter was run. Nothing was committed. Line numbers "l.N" are lines of `merged.tex`.

**Result in one paragraph.** Theorem II stands. All seven proof steps (C1–C7) check, including the trace of the floor through the frozen `lem:den` and `lem:jc`, which I repeated myself (W:1550–1565, W:1589–1610). No claim is fatal and none touches a displayed inequality of Theorem I, Theorem II, or a menu mass. Two of Astra's seven "major" claims change a label or a stated coverage (A1, A2). The other five hold but are wording on true statements; I rule them SUBSTANTIATED at minor severity. Round 2 has 18 fixes, all local.

F9 is a batch of four separate points, so it is split into F9a–F9d. That gives 36 rulings on 33 claim IDs.

---

## 1. Rulings

Overlapping claims are ruled once, with all IDs listed. "→ Xn" names the fix in Section 2.

| ID | Ruling | One-line reason |
|---|---|---|
| F5 · A4 · N1 | **SUBSTANTIATED** | Def. 3 (l.190) requires t_n in [0,1] at every n > r, but Lemma 4(a),(b) (l.200, l.202), its label (l.215) and Prop. 11(b) (l.411) give C_H/d_n, 2J/d_n, 4H̄²/(ε²n), which exceed 1 at small n (2·4^{−1/6} ≈ 1.59 at r = 3, n = 4). This is the stated form of (T) and of (M) ⇒ (T). No proof changes. A4's extra point on part (d) is not an error (the lemma is about one sequence) and needs no fix. → X1 |
| F9c · A12 · N2 | **SUBSTANTIATED** | Prop. `prop:v4` (l.484) defines the log-uniform law only for n > κ², while Λ0 and Λ3H (l.156, l.162; frozen L1, W:268) ask for a law at every n > r. At r = 2, κ = 3, n = 4 the interval is reversed (ℓ_n = 24 > n^r = 16). The claim "Λ0 and Λ3H hold" is false for κ² ≥ r + 1. The default κ = 10⁻⁴ is unaffected. → X2 |
| F9d · A18 · N6 | **SUBSTANTIATED** | Theorem II (l.276) says n_0 "depends on the prior through (n_1, n_S)". Step 6 (l.331) has n_0 = max{n_I, n_1, n_D(κ,r), n_S, κ′², 2r+2, n_b}, so (κ, κ′, B_1) also enter. The sentence sits inside the theorem statement. → X3 |
| A10 · N5 | **SUBSTANTIATED** (minor; "major" not upheld) | The label of `prop:v6` (l.522) calls the conditional a mixture of Gamma(m+a_n, U) and Gamma(m−α, U). The upper kernel is λ^{m−α−1}e^{−Uλ} on [ϱ_n, ∞): a Gamma law only for m > α, and proper only for U > 0. The mixture weights are not given. The proposition allows any fixed α and states no default, so D4 test (iv) is not verified for row 6. The masses and Theorem II are untouched. → X4 |
| F4 · A7 | **SUBSTANTIATED** (minor; "major" not upheld) | l.374 infers "n_S(H) grows at least like exp(H/0.193)" from the Chernoff upper bound p_n ≤ exp{−ψ(½)a_n} alone. That direction needs a lower bound on p_n, which is not in the document. The same gap is in "b < ∞ for a Gamma with shape c_a n" (l.353) and in "item 5 would not meet" the G-L expectation (l.601). The conclusions are true: I checked P(Y ≤ a/2) ≥ c·a^{−1/2}e^{−aψ(½)} by Stirling. → X5 |
| N3 · A17 (row 9) | **SUBSTANTIATED** | `tab:verif` row 9 (l.559) says "FALSE under A/B" with no τ = ½. `prop:C`(a),(b) are at the median only (W:537, W:546), and D3 requires the τ scope on every necessity item. Row 10 and the sheet row carry it. The endpoint point (l.564, "2c ≤ ℓ_n" should be "<") holds and is fixed in the same edit. → X6 |
| F7 · A17 (`prop:B`) | **SUBSTANTIATED** | The sheet (l.73) puts `prop:B` under "Necessity (median only)". It holds at every τ and is a spread lower bound, as the body says (l.442; W:527–534). l.668 ("τ ≠ ½ on the necessity side: nothing is proved") contradicts N4 for the same reason. A17's third point (Remark 8 and item 5(e) are out of round) is already marked in the text and needs no fix. → X7 |
| N4 | **SUBSTANTIATED** | The last sentence of Cor. 10 (l.397) claims necessity over "A/B ∩ (T)(H,0)" without the margins (1, ¼, ¼). The laws P_n have density ¼ on [−1,1], so a class with lower margin above ¼ does not contain them and the conclusion is not proved there. D3 asks for the class. → X8 |
| F1 | **SUBSTANTIATED** | D4 has two definitions, tuning-free and natural (PLAN_FINAL D4). The sheet (l.91) and `tab:verif` give rows 5–7 one "yes". The body supports only tuning-free: item 5 is natural "only in a weak sense" (l.508), item 6 is "less standard" (l.522), item 7 is not assessed on tests (v)–(vi) (l.534). Naturality is the object of the track. → X9 |
| F2 | **SUBSTANTIATED** | Λ3S(H) (l.163–171) contains D_0 = B_1 + 4C_DC_1′, which depends on the margins and on V̄, so the fixed-level condition cannot be checked from the prior alone. I verified that the class-free form (−log p_n − Hn)/d_n → ∞ implies Lemma 2(b) for every D_0 and is implied by (c). The plan asks for stated properties of the prior (PLAN §0, item 1). The theorem is correct as written. → X10 |
| A3 | **SUBSTANTIATED** (minor; "major" not upheld) | l.187 says both proofs "need" the residual to be O(1/d_n) and that (2) "names exactly that". Step 5 (l.320) keeps the factor (2/√x)^r ≤ κ′^{1/2}d_n^{−r/2} and then drops it, so O(d_n^{r/2−1}) would do; p_n = e^{−Hn−D_0d_n} passes the argument and fails Def. 1. PLAN §2 item 2 asks for the exact required rate, so the wording matters. Λ3S(H) is sufficient; the theorem does not change. → X10 |
| F3 | **SUBSTANTIATED** (provenance only) | l.481 says "T-11 has no displayed statement for P4 at the floor order". Remark `rem:kappaV` (W:393–400; proof W:2688–2696) is a displayed floor-order statement that names P4, at target 4ℓ_n with window [2ℓ_n, 4ℓ_n], under κV* > ¼ and the hypotheses of `cor:A2L`. The label "conclusion EXISTING, window NEW" stays right for [ℓ_n, κ′n^{r−1/2}]. D8 requires statements about cf5d81e to be exact. → X15 |
| F6 | **SUBSTANTIATED** | Q3 (l.593) says that before the threshold ℓ_n ≥ β the mass is "still far above e^{−B_1d_n} for large n". I recomputed at k = 2, κ = 10⁻⁴, q = 4, β = 1000, B_1 = 1: mass 0.029 against 0.116 at n = 100, 0.075 against 0.100 at n = 150, 0.138 against 0.089 at n = 200. The sentence is false in part of the range it describes, and it is the evidence for the Q3 default. The conclusion (only n_1 moves) is right. → X16 |
| A14 | **NITPICK** | "About 3ℓ_n/β" needs 4ℓ_n ≪ β, and the tail is comparable to a Pareto, not exactly one, for λ ≥ β. Both hold. Neither changes a label, the default or the conclusion. X16 rewrites the first sentence anyway. |
| F8 · A15 | **SUBSTANTIATED** (process) | `tab:sp` (l.636–657) claims to list every NEW claim without two blind derivations and omits five. One of them, the exact P2 default mass 1 − exp(−3κn^{−1/2}) (l.455), is also tagged EXISTING against the document's own convention (l.450): T-11 `prop:P12`(b) displays only the bound (W:352). All five are correct; see Section 3. → X17 |
| A1 | **SUBSTANTIATED** (label change; "major" upheld) | The document labels a matching necessary exponent for the total mass p_n below ℓ_n OPEN (l.73, l.437, l.610, l.667). It is FALSE at a prescribed floor. Take G_n = (δ_{ℓ_n/2} + δ_{ℓ_n})/2: p_n = ½ for every n, yet Theorem I at floor constant κ/2 with κ′ = κ and window mass one gives the headline rate uniformly over A/B. I checked both hypotheses. What remains OPEN is mass at orders above log n and o(n^{r−1/2}). `cor:N` and `prop:N` survive. → X11 |
| A2 | **SUBSTANTIATED** ("major" upheld) | "Covered only for H < b" (l.91, l.609) and "COND on H < c_aψ(½)" (l.558) treat b as a property of the prior. It is a property of the prior and the analysis floor. For the Gamma with shape c_a n, the floor at x times the mean gives exponent c_aψ(x) → ∞ as x ↓ 0, with window mass → 1, so Theorem II(i) covers every finite H with constants that depend on H. The document uses this for item 5 (l.510) and not here. The boundary H = b is also undecided: e^{−bn−√n} passes at H = b and e^{−bn} fails. → X12 |
| A11 | **NITPICK** | True that a noise-free exponent does not by itself make a prior noise-free. Every D4 verdict that matters is given per specification (rows 1–8, tests (i)–(iv)) and none changes. X12 rewrites the sentence in question; scope it there if convenient. |
| A5 | **SUBSTANTIATED** (minor; "major" not upheld) | l.91, l.194, l.351, l.374 and l.666 gloss H as a bound on "the average check loss". (T) bounds an exceedance probability of the realised average. I checked Astra's array: (T)(1, n^{−2}) holds with margins (1, ¼, ¼) while the mean check loss is at least n²/2. With bounded errors equality is allowed, so "must exceed" is wrong too. l.666 is two-sided ("close to"), but only a small σ_0 raises H. The definition is exact; the glosses feed the choice of σ_0 for the fixed-σ prototypes. → X13 |
| A6 | **SUBSTANTIATED** (minor; "major" not upheld) | Remark 6 (l.255) cites `lem:under` for "the excess evidence just above the floor is at most e^{CK(λ)}". The lemma bounds E[1_{Ω_u}N_λ(K_n)] for λ ≥ ℓ_n with K(λ) > Ax (W:1691–1715): an expectation on an event, on a set that is empty at this document's target. It says nothing below the floor. The window lower bound comes from the denominator step of `eq:evcomp` (W:2223–2228), not from Prop. 11(a). No statement rests on the remark, but D8 requires an exact account of the frozen lemma. → X14 |
| A13 | **SUBSTANTIATED** | Q1 (l.579) says the convexity device of `thm:AL` "is lost" under ψ = σλ. With t = 1/σ the integrand is t^m(ψ/2)^m exp{−t(L̂ + ψ‖u‖_1)}; after t^m is moved into the scale weight it is convex in t. So that step survives. H2 Q1 asks what a ψ theorem would need, and this part of the answer is wrong. The OPEN label and the product answer stand: scale localization (W:2441 uses a deterministic raw floor) and a common denominator still need a new proof. → X18 |
| A8 | **NITPICK** | At the mean H′ = H/2 the tail P(Q_* > nH′) need not vanish, so "Theorem II asks for H′" should read H′ + δ. The first-order comparison (factor 2·4^{ℓ_c}) is unchanged as δ ↓ 0. The condition H − ε ≥ ½ holds wherever the comparison says anything (l.436). `cor:N` itself is correct. |
| A9 | **NITPICK** | "Over all H together, that is over A/B alone" (l.363) is loose: some A/B sequences lie in no (T) class. Both conclusions in the text are true, and Astra's one-line row extension closes the step. No statement or label changes. |
| A16 | **NITPICK** | Two ledger shorthands: "the mass of W′, which is Λ1" is exact only at the headline target (Reading 3 says so), and "mixture of the N_λ" omits the normalisation that eq. (1) gives. Nothing depends on either. |
| F9a | **NITPICK** | The template sentence (l.148) is an analogy copied from Astra's ledger (proposal_astra.tex l.33). No statement uses it. |
| F9b | **NITPICK** | The equivariance list (l.580) omits b_σ and b_K. I checked both conversions; `cor:A1L` holds for every fixed value, so the conclusion stands. |

Severity overall: nothing fatal. No fix changes a displayed inequality of Theorem I, Theorem II, Lemma 5, or a menu mass.

---

## 2. Fixes required in round 2 (deduplicated)

Round 2 may change only what is listed here. Five fixes add a short new line (X5, X10a, X11, X12, X18); the round-2 council checks those as "fix-introduced".

| # | From | Where | Fix |
|---|---|---|---|
| X1 | F5, A4, N1 | l.190, l.200, l.202, l.215, l.411; unification §3 | Either write t_n = min{1, ·} for C_H/d_n, 2J/d_n, 2H_0/d_n and 4H̄²/(ε²n), or let Def. 3 take t_n in [0, ∞). One of the two, applied everywhere. |
| X2 | N2, A12, F9c | l.484, and l.578 where it is used verbatim | Define G_n at every n > r: G_n = δ_{ℓ_n} for r < n ≤ κ², the formula for n > max(r, κ²). Or restrict to κ² < r + 1. |
| X3 | N6, A18, F9d | l.276 | "The onset n_0 depends on the prior only through (κ, κ′, B_1, n_1, n_S), and on H only through n_S." |
| X4 | A10, N5 | l.522; sheet row 6; `tab:verif` row 6 | State the two kernels with their prefactors: ϱ_n^{−a_n}λ^{m+a_n−1}e^{−Uλ} on (0, ϱ_n) and ϱ_n^{α}λ^{m−α−1}e^{−Uλ} on [ϱ_n, ∞), each weighted by its integral. Gamma draws for m > α and U > 0; a scalar draw otherwise; U > 0 almost surely. Replace "scale-invariant" by "log(λ/ϱ_n) is asymmetric Laplace with rates (a_n, α)". Give α a numerical default, or mark D4 (iv) "yes once α has a default". |
| X5 | F4, A7 | l.374, l.353, l.510, l.601; `prop:v5`(b) | Choose one. (a) Add the lower bound P(Y ≤ a/2) ≥ c·a^{−1/2}e^{−aψ(½)} for Y ~ Gamma(a, 1), so −log p_n = a_nψ(½) + O(log a_n); state the onset for the minimal n_S at a fixed C_R through Lemma 2(d), with ψ(½) and not 0.193. (b) Reword the three places as one-sided: "the bound proved here certifies only H < 0.193 log(en)", and drop "at least" and "would not meet". |
| X6 | N3, A17 | l.559, l.564 | Row 9: "FALSE under A/B at τ = ½". Note below the table: "2c < ℓ_n". |
| X7 | F7, A17 | l.73, l.668 | Sheet: "Upper tail (every τ; a lower bound on the posterior spread, not a necessity statement): EXISTING `prop:B`". l.668: "τ ≠ ½: nothing is proved for the sub-floor results N1–N3, Cor. 10 and Prop. 11; N4 holds at every τ". |
| X8 | N4 | l.397 | "…consistent uniformly over A/B ∩ (T)(H, 0) at τ = ½, σ_0 = 1, zero truth, with margin constants (1, ¼, ¼), then…" |
| X9 | F1 | l.91; `tab:verif` rows 1–7 | Split the D4 verdict. Tuning-free: yes for rows 1–7. Natural: yes for 1–4; row 5 weak on test (vi); row 6 a non-standard family with a one-dimensional draw; row 7 a witness, not assessed as natural. |
| X10 | F2, A3 | l.63, l.96, l.176–187, l.351, l.608; unification §1 row 1 | (a) Add to Lemma 2: "(−log p_n − Hn)/d_n → ∞ implies Λ3S(H) with C_R = 1/e, and is implied by (c)". Put it on the sheet as the fixed-level condition that can be checked from the prior. (b) Replace "need" and "names exactly that" by: the proofs use the residual after bounding (2/√x)^r by 1; keeping it leaves slack of order d_n^{−r/2}; Λ3S(H) is sufficient and is not claimed minimal. (c) Say that the margins and radius in D_0 are the unit-scale ones, so D_0 also depends on σ_0. |
| X11 | A1 | l.73, l.255, l.437, l.610, l.667; unification §1 row 3 | Relabel. "A decay rate of the total mass p_n below a prescribed floor κn^{r−1/2} is necessary": FALSE, with the two-point example (and its floor-free variant with weight e^{−n²} on a fixed exponential law). OPEN is kept only for mass at orders above log n and o(n^{r−1/2}), or for a converse quantified over the analysis floor. |
| X12 | A2 (A11 optional) | l.91, l.353–357, l.558, l.609; unification §1 row 2 | Write b = b(κ) for the exponent at analysis floor κ. Give the three cases at a named floor: H < b sufficient, H > b the residual test fails, H = b either. Replace "covered only for H < b" and "there is no universal H" by statements about that floor. Row 8: at the floor half the mean, Λ3S(H) for H < c_aψ(½); at the floor x times the mean, for H < c_aψ(x). If the every-H coverage is claimed, give the one-line proof and label it NEW, PROVED pre-review, with constants depending on H (not form (ii)). |
| X13 | A5 | l.91, l.194, l.351, l.374, l.666 | Define H by the exceedance probability of the realised average n^{−1}Σρ_τ(y_i − θ*_i)/σ_0. State that (T) does not bound the mean. Compare with a mean only for laws with concentration. l.666: a σ_0 that is too small raises H; a larger σ_0 lowers it. |
| X14 | A6 | l.255 | Quote `lem:under`(ii) as it is: a bound on E[1_{Ω_u}N_λ(K_n)] for λ ≥ ℓ_n with K(λ) > Ax, a set that is empty at the headline target. Present sharpness just below the floor as an open question. Cite the denominator step of `eq:evcomp` for the constant-window lower bound. |
| X15 | F3 | l.481, l.578 | "T-11 displays no mass bound for P4 on [ℓ_n, κ′n^{r−1/2}]. `cor:A2P4` treats the faster rows. `rem:kappaV` treats P4 at the target 4ℓ_n, only for κV* > ¼ and under the hypotheses of `cor:A2L`." |
| X16 | F6 (A14) | l.593; unification §2 Q3 | Replace "still far above e^{−B_1d_n} for large n" by the exact mass (q−1)ℓ_n/(β + qℓ_n) and the onsets at B_1 = 1, k = 2, κ = 10⁻⁴, q = 4: n_1 below 40 for β = 1, between 150 and 200 for β = 1000. |
| X17 | F8, A15 | l.455–457, l.636–657; unification §4 | Add five rows to `tab:sp`, each with its proposer: exact P2 default mass (NEW, Astra; tag it NEW in the label of `prop:v1` too); "the analysis level is free"; `tab:verif` row 8 and the row-9 note; the argument that the `prop:C`(c) laws leave every (T)(H, t) under Λ3S^∞; the draws stated for items 4 and 6. |
| X18 | A13 | l.574, l.579; unification §2 Q1 | Replace "that device is lost" by: convexity in 1/σ survives once t^m is absorbed into the scale weight; scale localization and the common denominator need a new proof. Keep OPEN and mark the sentence as an unchecked sketch. List the full hypotheses of `cor:A1L` (A/B, V* ≤ V̄, fixed positive IG parameters). |

---

## 3. Independent-check status (D7)

"Checked" means: re-derived as correct by at least one council reviewer from a model family that did not author the item. All three reviewers filed a verdict on every one of C1–C7 and S1–S14. I repeated each derivation myself; where a fix applies it is named.

| Item | Author | Checked by | Status |
|---|---|---|---|
| C1–C3 | both proposers | Fable, Astra, Neon | **checked** |
| C4 | merger's trace (Fable) | Fable, Astra, Neon | **checked.** `lem:den` assumes L1 only; the small-ball step fixes λ in W′; `lem:jc` drops everything outside W′ × 𝒢 by nonnegativity. Sub-floor mass enters neither. |
| C5 | merger (Fable) | Fable, Astra, Neon | **checked** |
| C6 | both proposers | Fable, Astra, Neon | **checked** (constants free of p_n: `thm:A` W:325, proof of `cor:A1` W:1773) |
| C7 | both; Fable calibration | Fable, Astra, Neon | **checked**; wording on minimality: X10 |
| S1 | Fable | Fable, Astra, Neon | **checked**; closing sentence: X8 |
| S2 | Fable | Fable, Astra, Neon | **checked** |
| S3 | Fable | Fable, Astra, Neon | **checked**; t_n: X1 |
| S4 | Fable | Fable, Astra, Neon | **checked** (masses); draw and default α: X4 |
| S5 | Fable; Astra (default) | Fable, Astra, Neon | **checked**; provenance sentence: X15 |
| S6 | Astra | Fable, Astra, Neon | **checked** |
| S7 | both | Fable, Astra, Neon | **checked** (mass); early indices: X2 |
| S8 | Fable | Fable, Astra, Neon | **checked** (not a round-1 claim) |
| S9 | Fable | Fable, Astra, Neon | **checked** |
| S10 | merge (Fable) | Fable, Astra, Neon | **checked**; new part to add: X10 |
| S11 | Astra (constants) | Fable, Astra, Neon | **checked**; t_n: X1 |
| S12 | merge; Astra at β = 1 | Fable, Astra, Neon | **checked** |
| S13 | merge (Fable) | Fable, Astra, Neon | **checked** for the labels, the quotation of `cor:A1L`, the conversions and the split "items 1–2 EXISTING; items 3–4 conclusion EXISTING, window NEW". Three sentences do not stand: X15, X16, X18. |
| S14 | Fable; merge (row 3) | Fable, Astra, Neon | **checked** (arithmetic); the inference drawn from it does not stand: X5 |

**The five extra statements of F8.** Only the council's Fable reviewer checked all five. Status by item:

| # | Statement | Author | Status |
|---|---|---|---|
| E1 | Exact P2 default mass 1 − exp(−3κn^{−1/2}) (l.455) | Astra | **checked** (Fable; Astra A15 re-derives it). Tag NEW: X17. |
| E2 | "The analysis level is free", exponent ψ(x) log(en), ψ(0.1) ≈ 1.40 (l.510) | Fable | **checked.** Fable explicitly; Astra derives the same exponent and window mass in A2; Neon confirms the number only. |
| E3 | `tab:verif` row 8, and the note on row 9 (l.558, l.564) | merge | **checked, and does not stand as written.** Row 8's COND label depends on the analysis floor (A2 → X12). The row-9 note stands with "<" (X6). |
| E4 | The `prop:C`(c) laws leave every (T)(H, t) under Λ3S^∞ (l.363) | both proposers | **checked** by the Fable reviewer only, which is the same family as one co-author. Astra read the passage (A9) and did not object to this step. I verified it: T_n → ∞ and Q_* ≥ (T_n/2)·Bin(n, ½). |
| E5 | Draws stated for items 4 and 6 (l.493, l.522) | Fable | Item 4: **checked** (Fable, Neon). Item 6: **checked and defective** (Astra, Neon) → X4. |

With these the single-proposer tags can be retired after round 2: every C and S item now has a check from outside its author's family.

---

## 4. What is worth pursuing

### 4.1 Carry forward
- **Theorem I** with Λ0, Λ1, Λ3H. EXISTING, PROVED in T-11 v1; the restatement is faithful to `cor:A1`(a) (W:332–342) and the added constant list follows from `thm:A` and the proof of `cor:A1`.
- **Theorem II** with Lemma 5 (the evidence envelope), Λ3S(H), Λ3S^∞ and (T)(H, t). This is the round's new result. PROVED, and now checked by three reviewers and by me.
- **(M) ⇒ (T)** (Lemma 4(a)), and bounded errors with t_n = 0 (Lemma 4(c)).
- **Menu items 1–4** under Theorem I, **item 5** under Theorem II, **item 6** as optional.
- **Necessity:** N1–N4 as restated; Cor. 10 and Prop. 11 (mass at a constant window, median only).
- **The every-H coverage of an exponential-rate Gamma** (A2), as a side result with H-dependent constants. It is not needed for the menu.

### 4.2 Drop
- The label OPEN on "a matching necessary exponent for the total sub-floor mass at the prescribed floor". It is FALSE (X11).
- "Covered only for H < b" and "there is no universal H" as statements about a prior (X12).
- "The convexity device is lost" (X18).
- "Need", "exactly", and any reading of Λ3S(H) as the minimal condition (X10).
- The onset lower bound, unless the two-sided mass bound is added (X5).
- **The Laplace witness as a product candidate.** Keep it as a witness for the D4 flag only. It is the rule λ = 2ℓ_n with relative spread 1/(2ℓ_n).
- Remarks 8 and 9 and item 5(e) stay out of the round-1 claims, as marked.

### 4.3 Round 2 must fix
The 18 fixes of Section 2. None reopens a proof. The fix-introduced lines to check are X5(a), X10(a), X11, X12 and X18.

### 4.4 H2 rulings (these fix the product default, hand-off H3)

**Q1. Coordinates when σ is learned: raw λ, independent of σ.**
- It is the only option a theorem covers: `cor:A1L` (W:454–469), PROVED, EXISTING, at every τ, with M, C and n_0 depending on the H of (M).
- It covers the hard-floor items 1–4. Items 1–2 are named in T-11's label (W:469). For items 3–4 the conclusion is EXISTING and the window is NEW, now council-checked (S5, S7).
- It does not cover items 5–7. Soft-floor priors run at fixed σ only, as HQ ruled.
- ψ = σλ independent of σ stays **OPEN** and is not a reduction to `cor:A1L`. It is not a product option now. The obstacle is narrower than the document says (X18), which matters when learned-σ theory is taken up; it is out of scope for round 1 (D2).

**Q5. κ = 10⁻⁴ applies to raw λ. One convention for the whole product.**
- In Theorems I and II, as in `thm:A` and `cor:A1` (W:293), κ multiplies n^{r−1/2} for σ_0λ; that is "Theorem 1's c". In `cor:A1L` κ is on raw λ. At a fixed σ_0 the two are the same prior with κ_u = σ_0κ, and each result holds for every fixed κ > 0. So the raw default is covered in both settings: κ_u ≈ 1.5 × 10⁻⁵ at σ_0 = 0.15.
- **Does a fixed number with units satisfy D4?** In part.
  - It meets every clause about constants: it is a fixed default, it does not depend on the noise law or on V*, the user does not set it, and n and k enter only through n^{r−1/2}.
  - At a fixed σ_0 it also meets the coordinate clause, through the exact map κ_u = σ_0κ.
  - With σ learned it cannot meet the coordinate clause as D4 is worded: there is no σ_0, and the only prior stated on a unit-scale penalty is the OPEN ψ option. In those units the floor is σκ, which follows the noise scale.
- **Ruling.** Accept κ = 10⁻⁴ on raw λ as the product default. With σ learned, record it as the type-1 gap HQ already accepted in §4b, not as "D4-compliant". Two conditions:
  1. The units of y are fixed by a stated convention that does not use the data. A data-based rescaling of y would make the prior data-dependent and break Λ0.
  2. The write-up says that the same default on data cy acts as floor constant cκ on y, and that κ changes M, C and the onset but not the validity of either theorem.
- **Flag to HQ on the wording of D4** (permitted by `H2_QUESTIONS.md`): its first sentence has no literal reading when σ is learned. HQ should add a learned-σ clause or record the gap in the tracker.

**Q3. P3's default is (a, α, β) = (1, 1, 1000) on raw λ.**
- `prop:tlg` covers every fixed β (W:637–638) and names (1, 1, 1000) as the proposed default. The label of item 2 does not change. β converts as β_u = σ_0β.
- No theoretical reason separates β = 1 from β = 1000. The window bound of `prop:tlg`(b) is free of β once ℓ_n ≥ β. Only the onset of Λ1 moves: at k = 2 and κ = 10⁻⁴, ℓ_n ≥ β from n ≈ 40 against n ≈ 631, and with the exact mass at B_1 = 1, n_1 is below 40 against between 150 and 200. Both are far below the onset n_I of Theorem I.
- The choice is continuity with the signed-off configuration. β = 1 remains the value used for the closed-form check only.
- β carries the same units as κ, so it has the same D4 status as in Q5. The ratio β/κ = 10⁷ is unit-free.
- For Engineering: at the pilot sizes ℓ_n < β, so the prior above the floor is not yet in its Pareto regime and the floor-order window holds little prior mass (about 3% at n = 100).

**G-L (learned σ with a soft floor): OPEN**, outside round 1. The comparison at l.601 is conditional on an unproved expectation and decides nothing; for item 5 it also needs X5.

---

## 5. Tracker rows (from these rulings only)

### Assumptions

| id | Statement as ruled | Encoded? | Sufficient? | Label |
|---|---|---|---|---|
| Λ0 | For every n > r, G_n is a probability law on (0, ∞) that does not depend on the data. | reviewed (T-11 L1) | yes | EXISTING |
| Λ1 | G_n([ℓ_n, κ′n^{r−1/2}]) ≥ exp(−B_1d_n) for fixed κ′ ≥ κ, B_1 ≥ 0, from n_1 on. | reviewed (hypothesis of `cor:A1`(a)) | yes; no necessity claimed | EXISTING |
| Λ3H | G_n((0, ℓ_n)) = 0 for every n > r. | reviewed (T-11 L3) | yes: Theorem I on A/B | EXISTING, PROVED |
| Λ3S | Λ3S(H): p_n·exp{Hn + D_0d_n} ≤ C_R/d_n from n_S on, D_0 = B_1 + 4C_DC_1′. Λ3S^∞: −log p_n/n → ∞. To add in R2: the class-free form (−log p_n − Hn)/d_n → ∞. | reviewed; wording fixes X10, X12 pending | **council-checked**: sufficient for Theorem II (C1–C7). Sufficient only, with polynomial slack. Not necessary: no decay of p_n at a prescribed floor is necessary (X11). | NEW, PROVED |
| (T) | (T)(H, t): P(Σρ_τ(y_i − θ*_i) > Hσ_0n) ≤ t_n, t_n → 0. A level for an exceedance probability, not a bound on the mean. | reviewed; X1 and X13 pending | council-checked (used only with Λ3S) | NEW |
| (M) ⇒ (T) | (M) with (H_M, C_H) gives (T) at every fixed σ_0 with H = H_M/σ_0, t_n = min{1, C_H/d_n}. Bounded non-ALD errors: t_n = 0. | reviewed | council-checked | PROVED |

### Theorems and necessity (for context; same rulings)

| Item | Status | Label |
|---|---|---|
| Theorem I | Faithful restatement of `cor:A1`(a). | EXISTING, PROVED |
| Theorem II | All seven steps checked by three reviewers and the judge. Fixed σ only. | NEW, PROVED, council-checked |
| Cor. 10, Prop. 11 (constant-window necessity, τ = ½) | Checked by three reviewers. X1 and X8 pending. | NEW, PROVED, council-checked |
| Necessary decay of total mass below a prescribed floor | Relabelled by A1. | **FALSE** |
| Mass at orders above log n and o(n^{r−1/2}) | Nothing proved (O5). | OPEN |

### Priors (headline rate, σ fixed)

| Prior | Floor | Status | Label |
|---|---|---|---|
| 1. P2, floored Gamma(a_0, b_0n^{−r}) | hard | Theorem I on A/B. Exact default mass checked. Tuning-free yes, natural yes. Provisional prototype 1 on raw λ stands. | PROVED, EXISTING (`prop:P12`) |
| 2. P3, floored two-level Gamma | hard | Theorem I on A/B. Cross-check done (S12). Default (1, 1, 1000) on raw λ (Q3). Tuning-free yes, natural yes. | PROVED, EXISTING (`prop:tlg`(b), `cor:A1`(a)) |
| 3. P4, Gamma on K, capped | hard | Theorem I on A/B, headline only. Window bound checked (S5). X15 pending. Tuning-free yes for any fixed b_K, natural yes (not conjugate). | PROVED; conclusion EXISTING, window NEW, council-checked |
| 4. Log-uniform on [ℓ_n, n^r] | hard | Theorem I on A/B. Mass checked (S7). X2 pending. Tuning-free yes, natural yes. | PROVED; conclusion EXISTING, window NEW, council-checked |
| 5. Gamma, shape n log(en), mean 2ℓ_n | soft, Λ3S^∞ | Theorem II(ii) on A/B ∩ (T)(H, t) for each H, onset n_0(H). Tuning-free yes; natural weak. Not uniform over A/B at τ = ½. X5 pending. | PROVED, NEW, council-checked |
| 6. Ramp-Pareto, knee 2ℓ_n (optional) | soft, Λ3S^∞ | Theorem II(ii). Masses checked (S4). Draw statement and default α pending (X4). Tuning-free yes once α has a default; natural: non-standard family. | PROVED, NEW, council-checked |
| Laplace at 2ℓ_n, spread 1 | soft, Λ3S^∞ | Theorem II(ii). Masses checked (S6). Witness for the D4 flag only; not a menu item, not a prototype candidate. | PROVED, NEW, council-checked |
| Negative control (a): no floor, G_n([c, 2c]) ≥ e^{−o(n)} (fixed or rescaled Gamma, beta-prime, half-Cauchy) | none | "The headline rate holds under A/B", at τ = ½. Polynomial-scale half-Cauchy mass line checked (S9). X6 pending. | **FALSE**, EXISTING (`prop:C`(a),(b)) |
| Negative control (b): G_n((0, a_r log n]) > 0 infinitely often (items 5–7 included) | any | "Consistent uniformly over A/B", at τ = ½, margins (1, ¼, ¼). | **FALSE**, EXISTING (`prop:C`(c)) |

---

## 6. Not ruled (outside scope)

- T-11 calls κ "a user constant" (W:226), while D4 says the user never sets it. No ruling.

---

## 7. Tally

| | Count | IDs |
|---|---|---|
| **SUBSTANTIATED** | 29 | F1, F2, F3, F4, F5, F6, F7, F8, F9c, F9d; A1, A2, A3, A4, A5, A6, A7, A10, A12, A13, A15, A17, A18; N1, N2, N3, N4, N5, N6 |
| **NITPICK** | 7 | F9a, F9b; A8, A9, A11, A14, A16 |
| **OUT OF SCOPE** | 0 | not applicable in round 1 |

36 rulings on 33 claim IDs (F9 split in four). 18 deduplicated fixes. Of Astra's seven "major" ratings, two are upheld as material (A1, A2) and five are substantiated at minor severity (A3, A5, A6, A7, A10).
