# W16 review (Fable): `THEOREM1_PROOF.tex`, Theorem 1 with full proof

Reviewed: `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` (1449 lines, working copy on `main` at `fef2e23`, untracked) and its PDF.
Sources read: `paper/sections/appendix_theory.tex` (l.1-354), `theory/T11_Random_Lambda/WRITEUP.tex` (l.205-365, 1406-1408, 1532-1808), `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` (l.108-235, 520-530), `writing/W15_Theorem1_Statement/THEOREM1_STATEMENT.tex` (all).
Method: every statement and every proof step read against its source and re-derived by hand. No R or Python. The PDF was not recompiled; `pdftotext` was used once, to confirm F1.

## Verdict

The mathematics is correct. Part III is a correct chain from Part II to Theorem 1, and Theorem 1 matches PHASE_A_FINAL Theorem I. I found no wrong inequality, constant or quantifier in Parts II to IV.

| Class | Count | Points |
|---|---|---|
| error (must fix) | 1 | F1 |
| gap (visible GAP box, goes to TD) | 0 | none |
| imprecise (binding fix) | 6 | F2 to F7 |
| clarity (advisory to Neon) | 6 | F8 to F13 |

- **Count:** 16 lemmas is correct. `lem:lr`, `lem:under` and `lem:lc` are not needed (table below).
- **Neon's changes:** all are class (a), correct and harmless. None is (b) or (c). No GAP box is required.
- **For TD:** no GAP. Four small errata in the sources are listed at the end; none affects a result.

## Item 2: the count

| Lemma (T-11) | Needed at the rate-level target? | Evidence (T-11 `WRITEUP.tex` lines) |
|---|---|---|
| `lem:lr` (l.1653) | **No** | It assumes `\fl>\tau(1-\tau)`, which is (L4b) (l.1654). Theorem 1 does not assume it. In the proof of `thm:A` it is cited only in Case 1 (l.1736 and l.1738); l.1740 ends that case. Case 2 (l.1742-1769) never cites it. The proof of `cor:A1` (l.1773) says "(L4) is vacuous. Theorem `thm:A` (Case 2) gives the claim", and the statement (l.335) says "L4 is unnecessary". |
| `lem:under` (l.1691) | **No** | l.1748: "`\Omega_u` omitted when `K(\elln)\le Ax`". l.1767: "Third term. It is absent when `K(\elln)\le Ax`". l.1773 gives `K(\elln)\le q^{1/r}\cdot 4ne_o^2\le Ax` with `A\ge q`. W16 l.595-599 proves `\lambda_A<\elln` correctly. |
| `lem:lc` (l.1580) | **No** | Cited only at l.1835 and l.2034, both outside the proofs of `thm:A`, `cor:A1` and `prop:P12`. |

Two notes on this verdict.

1. **The ledger does not contradict it.** PHASE_A_FINAL l.145 lists `lem:lr`(c) because the ledger covers the whole proof of `thm:A`, both cases. Its "Penalties covered" column describes the range of the bound, not its use at this target. Reading item 3 (l.153) settles it: at `\lambda^*=\kappa'n^{r-1/2}`, "the under-smoothing step is empty and neither (L4a) nor (L4b) is used (`cor:A1`)".
2. **One argument is borrowed from the proof of `lem:under`.** T-11 l.1748 bounds `\|(I-P_{J_o})S\us\|_2` "as in the proof of Lemma `lem:under`(i)" (l.1706-1710). W16 Step 6 (l.627-634) writes that argument out in full, correctly, so the lemma itself need not be stated. The provenance comment at l.624 should name l.1706-1710 (see F5).

## Item 3: rulings on Neon's changes

(a) = correct and harmless: keep, with a one-line `% Added in W16:` comment.

| # | Change | W16 lines | Source lines | Ruling | Comment present? |
|---|---|---|---|---|---|
| 1a | "Tonelli" to "Fubini" on signed `\Lh`, Lemma 13 | 1264-1267 | T-11 l.1562 | **(a)** | yes (l.1264) |
| 1b | Fubini justification, Lemma 7 | 970 | paper l.202 (names no theorem) | **(a)** | no: add |
| 2 | `K_n^c` to `A_n^c`, `A_n=\ts+K_n` | 614-620, 639, 666 | T-11 l.1697, 1730-1732 | **(a)** | yes (l.615) |
| 3 | `\lambda`-uniform properness bound in Lemma 1(b) | 284-287, 699-709 | paper l.87; T-11 l.232 | **(a)** | no: add |
| 4 | Lagrange-weight product bound, Lemma 3 | 783 | paper l.128 (asserted) | **(a)** | no: add |
| 5 | Padding `\mu_q=0`, Lemma 4 | 804, 820 | paper l.146-149 | **(a)** | no: add |
| 6 | `\Ql(B_\varrho)>0` and the case `a=0`, Lemma 5 | 857, 885 | paper l.162-164 | **(a)** | no: add |
| 7 | Measurability of `G_K`; pointwise summation before Efron-Stein, Lemma 10 | 1029, 1050-1053 | paper l.239 | **(a)** | no: add |
| 8 | Case `\|(I-P_J)s_j\|_2=0`, Lemma 11 | 1150 | paper l.293 | **(a)** | no: add |
| 9 | `n_D\ge r+2`, Lemma 14 | 1305 | T-11 l.1603; paper l.155 | **(a)** | no: add |

Reasons, where the ruling is not obvious.

- **1a, 1b.** The exchange of `\E` and `\int d\bar\nu` is valid because `|\Lh(\delta)|\le\sum_i|\delta_i|\le\sqrt n\|\delta\|_2` is bounded on `\mathcal G` and `\bar\nu` is a probability measure. The bounds `\sqrt{C_2nx}` (l.1265) and `\sqrt{5/4}\,n\en` (l.970) are right. T-11's conclusion is correct as written; only the name of the theorem is loose. That is an erratum, not a gap.
- **3.** The statement of the paper's lemma is strengthened, but the paper's own proof gives it ("a bound that does not depend on `u`", and visibly not on `\lambda`), and T-11 l.232 states it: "finite uniformly in `(u,\lambda)`". Step 2 needs it for properness of the mixture. The comment should cite both lines.
- **4.** I checked the new argument: at least `p+1` nodes lie within distance `p` of `x`, so the sorted distances satisfy `d_{p+1}\le p`, and the product of any `r-1` of them is at most `(r-1)!`. Correct. The index names must change (F3).
- **9.** The paper's quadratic-shift lemma assumes `m\ge2`. T-11 quotes it at l.253 without that hypothesis and does not check it at l.1603. Since `n_D` is an unspecified threshold, the condition is absorbed. Erratum, not a gap.

Other additions I found that are not on Neon's list. All are correct, all are (a), and each needs the same one-line comment:

| W16 lines | Addition |
|---|---|
| 474, 1248 | Lemma 12(b): the range `n\ge2r+2`, `r^r\le c_0n^{r-1/2}\le(n/2)^r` added to the "in particular" clause (T-11 l.1540 leaves it implicit) |
| 480 | Lemma 13 statement: "standing model of independent observations" and `\Lambda0` made explicit |
| 1254-1257 | Lemma 13: `Z_0\le V_r(C_2x)^{r/2}<\infty`, so `\bar\nu` is well defined |
| 405 | Lemma 10 statement: "Under Assumptions A and B" and "nonempty" added (not needed, harmless) |
| 578 | Step 2: properness and Borel measurability of the mixture posterior (paper l.333 covers fixed `\lambda` only) |
| 627-634 | Step 6: the argument of T-11 l.1706-1710 written out |
| 751-753 | Lemma 2(d): `F_{Z_i}(s-)=F_{Z_i}(s)` for almost every `s` |
| 790-792 | Lemma 3, Cases 2 and 3: support containment and entry bounds |
| 1018 | Lemma 9: `\sqrt r\le\sqrt{C_0}\le C_{\rm int}` in the case `nx^*<r` |
| 1115-1122 | Proposition 2: the Gamma moment-generating-function computation |
| 1139-1141 | Lemma 11: the variance formula for the quadratic form |

## Points

### F1. Stray notation bullets inside the proof of Lemma 9. **error**
- **Location:** Part IV, proof of Lemma 9 (Interpolation), l.1019-1021.
- **Issue:** the last three items of the notation list (l.249-251) are pasted into the case list of the proof, after the third case. They render in the PDF: a reader sees "`c_0>0` denotes the fixed-penalty multiplier...", "`\Omega_{E,\lambda}` denotes..." and "`G_n` always denotes..." as cases of the choice of `w`.
- **Source:** paper l.226 has three cases only.
- **Binding fix:** delete l.1019-1021. The `itemize` must close after the item at l.1018.

### F2. The support condition is credited to the denominator step. **imprecise**
- **Location:** Part III, Step 4, l.609; Part II, "Used for" of Lemma 15, l.511.
- **Issue:** l.609 says "the support condition `G_n((0,\elln))=0` (so `W'=W`)". At this target `\lambda^*/q=\elln`, so `W=[\elln,\kappa'n^{r-1/2}]\subset[\elln,\infty)` and `W'=W` as sets. The support condition is not used. l.511 says the support condition is used "alongside the denominator and shell integrations"; the denominator part is wrong, and it contradicts the correct "Used for" of Lemma 14 (l.496: "using only `\Lambda0` and the window mass `\Lambda1`").
- **Source:** T-11 l.1590-1594; PHASE_A_FINAL l.141 ("L3 serves only to write `G_n(W')=G_n(W)`") and Reading 2, l.152 ("A floor is needed for the numerator only").
- **Binding fix:** in Step 4 write "since `\lambda^*/q=\elln`, `W'=W`" and drop the support condition from that sentence. In l.511 delete "the denominator and". The support condition enters in Step 5 (to integrate Lemma 15(b)) and in Step 6 (so that `G_n`-almost every `\lambda` is at least `\elln>\lambda_A`); say so once.

### F3. Index names reused in the Lagrange bound. **imprecise**
- **Location:** Part IV, proof of Lemma 3, Case 1, l.783.
- **Issue:** inside Case 1, `j` is the fixed column index and `x=j/h-a`. The new argument then writes "for every integer `1\le j\le r-1`, the intersection `[x-j,x+j]\cap[0,r-1]`...", with `j` a different variable, and uses `u` for a node although `u` is `D\theta` everywhere else. As written, `[x-j,x+j]` is ambiguous.
- **Source:** paper l.128.
- **Binding fix:** rename the local index (for example `p`) and the node index (for example `v`): "`d_{p+1}\le p` for `1\le p\le r-1`", "`\prod_{v\ne l}|x-v|\le\prod_{p=1}^{r-1}d_{p+1}\le(r-1)!`". The argument itself is correct.

### F4. Normalising factor in the mixture representation. **imprecise**
- **Location:** Part III, Step 2, l.573.
- **Issue:** "Dividing numerator and denominator of the joint posterior by `j^{-1}\exp\{-\sum_i\rho_\tau(Z_i)\}`". The factor `j^{-1}` is part of the Lebesgue density of `\nul`, which the same sentence has just stated; it is not divided out. The factor that produces `\Nl` is `\exp\{-\sum_i\rho_\tau(Z_i)\}` alone.
- **Source:** T-11 l.228-232; paper l.87.
- **Binding fix:** "Multiplying numerator and denominator by `\exp\{\sum_i\rho_\tau(Z_i)\}`, which does not depend on `(\theta,\lambda)`, yields...". Keep the remark that `j` does not depend on `\lambda`; that is the point that matters.

### F5. W16 additions lack the provenance comment. **imprecise**
- **Location:** the lines marked "no: add" in the Item 3 table, and every line of the second table there.
- **Issue:** WD's rule is that a source step is not changed silently. Only two additions carry a comment (l.615 and l.1264).
- **Binding fix:** add one LaTeX comment per addition, of the form `% Added in W16 (not in the source): <what>; <source line it extends>`. Two comments must name a second source:
  - Lemma 1(b), l.284 and l.699: cite T-11 l.232 for the uniformity in `\lambda`.
  - Step 6, l.624: add "and T-11 l.1706-1710 (argument of `lem:under`(i), cited at l.1748)".

### F6. Author-year citations with no reference list. **imprecise**
- **Location:** Part IV, l.745, 753, 804, 864, 874, 960, 1029, 1034, 1054.
- **Issue:** the proofs rest on cited results (van der Vaart and Wellner, Lemma 2.3.6; Ledoux and Talagrand, Theorem 4.12; Boucheron, Lugosi and Massart, Theorem 3.1; Prékopa; Borell; Andrews and Mallows; Knight; Belloni and Chernozhukov; Ghosal, Ghosh and van der Vaart, Lemma 8.1), but the document has no bibliography. A "self-contained" proof must let the reader find them.
- **Source:** paper l.106-239 (the `\citep` keys).
- **Binding fix:** add a References section with these entries, taken from the paper's bibliography. I checked the cited theorem numbers against the paper's proofs only, not against the books themselves.

### F7. "Proper for every `n\ge1`". **imprecise**
- **Location:** Part II, l.264; Part IV, l.690.
- **Issue:** in this document `n>r` is standing and `D\in\R^{m\times n}` with `m=n-r\ge1`. The paper covers `n\le r` with the sentence "If `n\le r`, then `\Dr` has no rows and the penalty vanishes", which W16 drops, so the claim for `n\le r` refers to an undefined `D`.
- **Source:** paper l.27.
- **Binding fix:** write "for every `n>r` and `\lambda\ge0`" in both places (or restore the paper's sentence).

### F8. Which results are on the logical path. **clarity**
- **Location:** Part I, l.210 and l.222; Part II "Used for" notes.
- **Issue:** "A full self-contained proof uses 16 lemmas and 4 propositions" is right as a count of what the document contains, by source. A reader will want to know what Theorem 1 actually depends on. From the cross-references:
  - Theorem 1 (Part III) uses Lemmas 1, 2, 3, 11, 12, 14, 15, 16.
  - Lemma 14 uses Lemmas 1, 4, 5, 12, 13 and one step of the proof of Proposition 1 (`\delta_A\le n^{r-2}`, l.1299).
  - Lemma 12 uses Lemmas 1 and 6. Lemma 13 uses Lemmas 1 and 2. Lemma 16 uses Lemmas 1, 2, 3.
  - Lemma 15 uses the *proof* of Proposition 2, hence Lemmas 1, 2, 8, 9, 10.
  - **Not on the path:** Proposition 1 (statement), Lemma 7, Proposition 2(b), Proposition 3. They are the fixed-penalty versions that Lemmas 14, 15(b) and 16 replace. Proposition 4 serves the example prior only.
- **Suggestion:** a short dependency paragraph or diagram at the start of Part III, saying this in words. It would do more for readability than any other single change.

### F9. Small wording slips in proofs. **clarity**
- l.820 (Lemma 4): "then `1\le J\le m` (since `\mu_q=0` for `q>m`)" reads as a non sequitur. Say: "for `q>m`, `\mu_q=0` and there is nothing to prove; for `2\le q\le m`, take `J=\lfloor q/2\rfloor`, so `1\le J\le m`".
- l.1018 (Lemma 9): the strict "`<\sqrt r\,a^{\dots}T^{\dots}`" fails when `a=0` (both sides are 0). Write `\le`.
- l.584 and l.621 (Part III): "since `r\ge2`" is not what makes `\kappa'n^{r-1/2}\le(n/2)^r` hold for large `n`, nor `1/(2r)<2/(2r+1)`; both hold for every `r\ge1`. Harmless, but it sends the reader looking for a use of `r\ge2` that is not there.
- l.616 (Step 5): "`(\sqrt x/2)^{-r}\le1\le2^r`" then a display that carries the factor `2^r`. Either use the bound 1 or say that `2^r` is kept to match the source.

### F10. Symbol overload. **clarity**
- `A_n` (new in Step 5) joins Assumption A, the matrix `A`, the threshold `A`, and the sets `A_1`, `A_2` of the localization proof. A calligraphic or different letter would help.
- In the proof of Lemma 4, `K` is an integer, `G` is a matrix and `b` a constant, next to `K(\lambda)`, `K_n`, `G_n`, `G_K`, `\mathbf G_w` and `\bb`. The notation list (l.240-252) covers part of this; local names such as `K_\varrho` would cover the rest.

### F11. Constants and thresholds of Part III. **clarity**
- Step 3 introduces `q`, `e_o`, `x`, `C_1'`, `B`, `\Upsilon`, `A`, `\lambda_A`, `C_D`, `C_f`, `M_1`, `M` in one page, and later steps say "for all large `n`" six times. A table (symbol, definition, depends on) and one sentence collecting the thresholds that make up `n_I` would let the reader check the dependence claim of the theorem at a glance. `\Upsilon` is defined (l.593) and never used again; drop it or say it is the size condition of the source.

### F12. Lemma 15 is proved by reference. **clarity**
- **Location:** l.1332-1350. This is faithful: T-11 l.1625 does the same.
- **Suggestion:** in the proof of Proposition 2, mark the two places where `\lambda` enters (the bound on `t(\delta)` at l.1105-1109, and part (b)). Then the proof of Lemma 15 can point to exactly those marks.

### F13. Part I against the rest of the document. **clarity**
- Part I, kept verbatim, says the proof is "in our companion notes" (l.77 footnote, l.183). In W16 the proof is in Parts II to IV. Part I must stay verbatim, so put the pointer in the Remarks paragraph (l.222), which is already rewritten.
- Part I states the example prior on the unit-scale `\lambda` (W15 v1.6). Proposition 4(c) (l.545) states it on the raw penalty, as T-11 `prop:P12`(c) does. Both are correct and consistent. One sentence after Proposition 4 would prevent confusion: parts (a) and (b) are the claim made in Part I; part (c) is its form in the original coordinates.

## Item 6: scope

| Check | Result |
|---|---|
| Fixed `\sigma_0` only; no learned scale, (M), `cor:A1L`, air model, untruncated Gamma | pass |
| "support condition", never "hard/soft floor" | pass (no occurrence of "floor" in rendered text) |
| No "P2", no repo paths, no internal labels in rendered text | pass (paths and labels appear only in LaTeX comments) |
| Part I verbatim from W15 v1.6 | pass, with one note |

Note on Part I. A `diff` of l.77-222 against W15 l.48-195 shows: two `\newpage` removed (layout only); one `\label` and two comments added (not rendered); the Remarks table updated (allowed); and, outside the table, the lead sentence of the Remarks section changed ("takes about 20 pages and uses 17 lemmas" to "uses 16 lemmas") and its closing sentence replaced. The last two are outside the letter of "apart from the table", but the old sentences would be false here ("The lemmas are not described here"). I accept them; HQ should know.

Theorem 1 (l.200-206) is identical to W15 v1.6 and matches PHASE_A_FINAL `thm:I` (l.228-234) in hypotheses, display, quantifiers and the dependence of `M`, `C_I`, `n_I`. The only wording differences are W15's: "the support condition" for the source's name of the condition, and "and onset `n_1`".

## Errata for TD (information only; no GAP box, no result affected)

1. T-11 l.1562: "By Tonelli" is applied to the signed `\Lh`. It should be Fubini, justified by `|\Lh(\delta)|\le\sqrt n\|\delta\|_2` on `\mathcal G`.
2. T-11 l.253 (F5) and l.1603: the paper's hypothesis `m\ge2` of the quadratic-shift lemma is not carried. Read `n_D\ge r+2`.
3. T-11 l.1540: the "in particular" clause of `lem:bias`(b) inherits `n\ge2r+2` and `r^r\le cn^{r-1/2}\le(n/2)^r` without saying so.
4. Paper l.128: `\prod_{k\ne l}|x-k|\le(r-1)!` is asserted without proof (elementary; W16 l.783 proves it).

## Entries checked and found correct

Statement and proof, against the source, with every inequality re-derived:

- **Part I:** verbatim check by `diff`; Theorem 1 against PHASE_A_FINAL `thm:I` and T-11 `cor:A1`(a).
- **Stage 1 (paper appendix):** Lemma 1 (coordinates), Lemma 2 (check loss), Lemma 3 (spline approximation, all three cases and the Schur bound), Lemma 4 (small ball, including the constants `b`, `\vartheta_r`, `\beta_r` and the 0.48 bound), Lemma 5 (quadratic shift), the verification of `g_r\in(0,1]`, Lemma 6 (smoothed truth), Proposition 1 (prior mass, constant `C_{\rm pr}`), Lemma 7 (fixed-penalty denominator), Lemma 8 (width), Lemma 9 (interpolation; apart from F1 and the `\le` of F9), Lemma 10 (concentration), Proposition 2 (localization, including the exponent `-(4r^2-8r+1)/(2(2r+1))` and the `e^{-n/4}` bound), Lemma 11 (score events), Proposition 3 (fixed-penalty shells, constant `C_{\rm fine}`).
- **Stage 2 (T-11):** Lemma 12 (bias functional, `C_{bv}`), Lemma 13 (Jensen and Chebyshev), Lemma 14 (denominator, `C_D`, the bound on `K`), Lemma 15 (uniform localization), Lemma 16 (balls and shells).
- **Stage 3 (T-11 `prop:P12`(a)-(c), rescaled Gamma only; PHASE_A_FINAL `prop:v1`):** Proposition 4, including `c_1`, the exact default mass `1-\exp(-3\kappa n^{-1/2})`, and the rescaling `(b_0,\kappa,\kappa')\mapsto(b_0/\sigma_0,\sigma_0\kappa,\sigma_0\kappa')`.
- **Part III:** Steps 1 to 7. In particular: `W=[\elln,\kappa'n^{r-1/2}]`; the bounds `(\kappa')^{-1/r}\dn\le ne_o^2\le C_1'\dn`; `B=B_1(\kappa')^{1/r}`; `\lambda_A<\elln`; the four terms of `M_1` and where each is used; `J_o\ge(\fl^2/256)M_1x`; `\|(I-P_{J_o})S\us\|_2\le\sqrt x`; `4\beta_{J_o}\le x`; the shell sum with ratio at most `1/2`; and the dependence of `M=4M_1C_1'` and `C_I=C_0(\kappa')^{1/r}` on `(k,L,\fl,\fu,\Vb,\kappa,\kappa',B_1)` only.
- **Provenance comments:** present for all 16 lemma statements, 4 proposition statements, Theorem 1 and all 21 proofs; the line ranges I spot-checked (all statements, all Stage 2 and Stage 3 proofs, Part III) are right.
