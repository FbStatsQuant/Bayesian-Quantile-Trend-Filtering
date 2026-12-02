# T-11 round R2 · Reviewer 1 (Fable)

Reviewed: `rounds/R2/base/WRITEUP_671e0c6.tex` (frozen copy; identical to `WRITEUP.tex` at commit 671e0c6). Line numbers refer to that file.
Read first: `R2_TASK.md`, `REVIEWER_BRIEF.md`, `rounds/R1/rulings.md`, my own R1 review. Under `rounds/` I opened nothing else.
No R or Python was run. All numbers are hand arithmetic.
No proof in scope uses a lemma of Madrid Padilla and Chatterjee (2022). Their Lemmas 19 and 24 are named only as lemmas that fail (lines 83, 1396).

**Result in one paragraph.** I found no mathematical error in any PROVED, CONDITIONAL or FALSE item in scope. The five new statements (`prop:L2nn`, `prop:P12`, `cor:A1`(b), `cor:A2P4`, `lem:grow`) and the restated `cor:A2` hold as displayed. `thm:AL` and `cor:A2L` still hold as displayed. All seven R1 fixes are in the text and resolve the points they answer. I file 3 claims: 0 fatal, 1 major, 2 minor. All three are about framing or labels. The major one: with the thresholds written in the proofs, the headline theorem and its learned-scale bridge start far above every sample size of the plan at the plan's κ = 10⁻⁴. The document says this about P4 and not about the headline.

**How I found the changed text.** By the document's own change marks, and by a list of the line numbers that differ between commits 82b7bb0 (the revision I reviewed in R1) and 671e0c6 in the proofs section (line numbers only, from `git diff -U0`; I did not open the R1 base). Every changed line inside a core proof was re-read: 1553, 1583, 1603, 1639, 1666–1692, 1698–1704, 1776–1780, 1970, 2038, 2046–2080, 2296, 2366, 2377, 2381, 2396–2398, 2408, 2420, 2430–2434, 2581–2587.

---

## Part 1. New or changed since R1 (scope item 1)

"OK" means I re-derived the displayed statement with the displayed constants.

| Item (lines) | What I checked | Result |
|---|---|---|
| `prop:L2nn` (559–575; proof 2046–2080) | (a) Every row has h ≥ √n, so the window misses the atom for large n; its mass is a_n·G⁰(window) ≤ e^{−n²} < e^{−Bn/h} once n > B. (b) Mixture form of the posterior and w₁ ≤ D_atom/(a_n·D_{G⁰}). Atom evidence: ν_λ has density ≤ J_n(λ/2)^m, ∫∏p_{θ_i,σ}(y_i)dθ = 1, Hadamard gives det(DDᵀ) ≤ C(2r,r)^m ≤ 4^{rm}, so D_atom ≤ (2^{r−1}a_n)^m for either treatment of σ. G⁰ evidence: `lem:evid`(a)/(b) is a bound on the ratio to p_*(y), so D_{G⁰} ≥ p_*(y)e^{−C_E d} (checked against 1840–1853). ρ_τ(Z_i)/σ_* is standard exponential under exact ALD ((1−τ)e^{−t} + τe^{−t}), so Q_*/σ_* ~ Gamma(n,1) and P(Q_* > 2nσ_*) ≤ (2/e)^n. Exponent −(m−1)n² + (r−1)m·log 2 + C₁n + C_E d ≤ −n. | OK |
| `prop:P12` (344–363; proof 1672–1690) | Tail bound (gammatail) by the substitution t = (y/x)s. P1 upper tail. P2 window mass: the constant c₁ recomputed, equal to the displayed one. (c) The induced unit-scale prior is P1/P2 with (b₀/σ₀, σ₀κ), and `cor:A1`(a) applies with B₁ = 1. (d) Density bound and c_G; P1 meets the upper-tail hypothesis of `prop:B`. (e) {K > K(ℓ_n)/2} = {λ < 2^rℓ_n}; mass ≥ ½ (P1) and ≥ c_G·n^{−a₀/2}·r·log 2 (P2), against C_G·exp{−bκ^{−1/r}n^{1/(2r)}/2}. | OK |
| `cor:A1`(b) (340; proof 1666–1670) | At Dθ* = 0: e_o² = ℓ_n^{−1/r}, x = 4K(ℓ_n), ℓ_n = (2/ε)^{2r}. (F4) at λ = ℓ_n gives C_sb(1 + x/4) (exponent identity checked). Q_λ(B_ϱ) = P(‖AU‖ ≤ λϱ) is nondecreasing in λ, so the bound holds on [ℓ_n, ∞). ‖δ‖² ≤ x/2 on 𝒢. `lem:jc` with W′ = [ℓ_n, ∞), C₂ = ½. No quadratic shift is used, so (F5) is not needed. Case 2 of `thm:A` with B = 0, q = 1: Ω_o is trivial (u° = 0), every supported λ has K(λ) ≤ x/4 ≤ Ax, the size condition holds with Υ = κ^{−1/r}. Constants depend on (k, L, f̲, f̄, κ) only. | OK |
| `cor:A2` (367–384; proof 1692–1698) | Row (a): e_o² between B_S^{2/(2r+1)}n^{−2r/(2r+1)} and twice that; onset identity 2r²/(2r+1) − (r − ½) = 1/(2(2r+1)); λ* ≤ n^r iff n ≥ B_S^{−2}. Row (b): `lem:bias`(b) applies; e_o² ≤ (1 + C_bv)V*^{1/r}n^{−1+1/(2r)}. Row (c). Window mass from the density. Under (L4b), Case 1 of `thm:A` (numerator by `lem:lr`(c) at every λ; M = 8(C_D + B + 1)/Δ_f). Where K(ℓ_n) ≤ Ax, Case 2 with no (L4). The reason (L4a) is empty for a density prior (mass ≥ c_G·n^{−γ}·log 2 on [ℓ_n, 2ℓ_n)) is correct. | OK. The split label is honest. |
| `cor:A2P4` (700–704; proof 1700–1704) | Window mass ≥ c_s(b_K K*)^{s_K}e^{−2b_K K*}, so B = 3b_K; tail 2^{s_K+1}e^{−(b_K/2)t}; A ≥ 12 + 4(C_D + 1)/b_K; with a growing rate, `thm:A` in row (a) and `rem:relaxed` on the rest of rows (b), (c), with A ≥ 3 + 4(D₀ + 2). | OK. See claim 3 for one label. |
| `lem:grow` (959–977) | (a) Chebyshev. (b) Both Chernoff bounds. (c) Sobolev row: x_n = (c₋/c)n^{1/(2(2r+1))}, ψ(x) ≥ x/2 for x ≥ 6. BV rows s < r: ψ(x) ≥ ½log(1/x) for x ≤ e^{−2}. Mass of (0, c′] ≤ exp{−(a_n/4)log n}. (d) Both cases κ < c and κ ≥ c; the bracket (κ′−κ)/c − log(κ′/κ) is positive. | OK |
| `par:hq3` (386–391) and Summary (96) | Mean check loss of N(0, s²) at the median is s/√(2π); s̄ = ⅓ gives 0.133; range 0.10 to 0.20. f̲ is at most the smallest density at the quantile, so τ(1−τ)/f̲ ≥ ¼√(2π)·s_max = 0.313. This lower bound on the threshold does not depend on the grid estimates. κV* is invariant under the fixed-scale reduction. 0.73 (VS) and 0.016 (S) at κ = 10⁻⁴. The three thresholds ¼, ½, 1 for row (b). | OK. The caveat is stated and is honest. The conclusion ("not statements about the algorithm as run") follows already from the fact that the algorithm samples σ and no learned-scale version of `cor:A2` is proved; the numbers only illustrate it. |

Arithmetic of Section `sec:vss` that I re-did and found correct: B_S = (2π)³/√2 ≈ 175 for S; (2κ)^{14}B_S^{12} ≈ 1.3·10^{−25} at κ = 10⁻⁴ and ≈ 1.4·10³ at κ = 10⁻²; the factor σ₀² in the original units; 1/(4V*) = 3.4·10⁻⁵ (VS) and 1.6·10⁻³ (S); the density bounds 1/(0.25√(2π)), 1/√π, 11. I did not check the mixed-normal and Beta columns of Table `tab:l4b` against the paper.

## Part 2. The R1 fixes

| Fix | In the text | Resolved? |
|---|---|---|
| 1 (`cor:A2` split) | `cor:A2` for density priors, COND on (L4b), PROVED where the trigger is vacuous; `cor:A2P4` separate; claim table rows (150, 175); Summary (94); Table `tab:check2` row 6 (906) | Yes |
| 2 (L2 not necessary) | `prop:L2nn` with a full proof; O6 relabelled (200, 2622); lines 105, 277, 314, 916, 931. No "always needed" or "necessity is open in general" remains | Yes |
| 3 (`prop:tlg`(c)) | Qualified at 645; Table `tab:check1` row 2F (878); O2(i) (2614) | Yes |
| 4 (sharp for what) | 100, 521, 590, 915, 1317: sharp "for that tail", uniformly integrable first moment for contraction | Yes |
| 5 (row (a) onset) | In the rows of `cor:A2` and `cor:A2L`; listed as oracle-type (94, 384, 727, 739) | Yes |
| 6 (Padilla's gap) | 83 and 1396 | Yes |
| 7 (`prop:C`, r ≥ 2) | Last sentence of the label (546) | Yes |

## Part 3. The core subset

`thm:A`, `cor:A1`(a), `cor:A1L`, `thm:AL`, `cor:A2L`, `thm:V1`, `prop:B`, `prop:B1`, `prop:C`, `prop:D`, `prop:fg`, `prop:tlg`: statements re-read in full; proofs re-read wherever a line changed (list above), and the learned-scale chain (`lem:num`, `lem:stencil`, `lem:scaleloc`, `lem:cden`, Steps 1–5, the two corollary proofs) re-read in full.

- **`thm:AL`.** The restored thresholds (J_o ≤ m; the factor 4 in Step 3 and Step 5; C′_x = 4M_s·max(1, s^{−2})·C_x) are correct. M and C are free of B and b. The event inclusion E/s ⊂ {Δ_n²(δ′) > m₀x_s/n} and the shell sum are as in R1. Holds as displayed.
- **`cor:A2L`.** Tail, window (B = C_{v,r}β_n) and the choice A = C_{v,r} + 4(D₀ + 2) are correct; row (a) now carries its onset. Holds as displayed.
- **`cor:A1L`.** The three regimes follow from `thm:AL` at A = q^{1/r}/4 (not triggered) and `prop:moment`(c).
- **`lem:trans`** (R0 F10 fix, 1776–1780): the identity Σ_l (−1)^l C(r,l)·s_{j+l} = e_{j+r} and the case j > m − r are correct as written.
- **`lem:lr`** (R0 F9 fix, 1553): correct without the no-atom assumption.

Uniformity: every numerator bound is for a fixed λ with constants free of λ and is integrated against the data-free G_n by Tonelli. The scale is handled by convexity in 1/σ at two fixed endpoints. I found no exchange of sup and expectation that is not justified.

Not re-derived: the constants of (F3), (F4), (F6); the Lean files; the proofs outside the core list that changed (the two counterexamples after `prop:em`, `prop:station`, `prop:gibbs`).

---

## Part 4. Claims

### Claim 1. The headline and its bridge start, as proved, far above every sample size of the plan at the plan's κ; the text says this for P4 only

- **Location.** Section `sec:vss`, "Summary for the headline" (1092) and Table `tab:vss`; Table `tab:pairing`, rows 1 to 3 (1111–1113) and the "Sequencing" paragraph (1126); deviation (D2) (431); Summary, "What the user supplies" (89) and "Empirical checks" (136); the onset bullet of "What the prior needs" (742). The thresholds are in `lem:den` (1494), `lem:local`(a) (1509) and Step 4 of the proof of `thm:AL` (2375).
- **Claim.** `thm:A`, `cor:A1`, `prop:P12`(c) and `cor:A1L` hold "for n ≥ n₀", and n₀ depends on κ (line 325 says so in general terms). With the thresholds that the proofs write down, at the plan's primary κ = 10⁻⁴ this n₀ is orders of magnitude above the plan's sample sizes (250 to 4000). So on the plan's grid the headline, as proved, asserts nothing. This is the same situation that the document states for the growing-rate P4 ("as proved, the growing-rate statement has no content at any practical sample size", line 742; HQ N3 to N5). For the headline it is not stated. Instead: (D2) says "The theorem holds for every fixed κ > 0, so nothing is relaxed"; Section `sec:vss` says the hypotheses "hold" with "any κ > 0"; line 742 limits its sentence to "no *faster-rate* result"; and Table `tab:pairing` attaches the prediction "slope ≈ −5/6" to κ = 10⁻⁴ and n ≤ 4000. No proof step fails. The constants are sufficient, not necessary.
- **Evidence** (k = 2, r = 3; unit-scale floor constant σ₀κ).
  1. *`lem:den`, line 1494.* The hypothesis of the quadratic shift (F5) is secured "for n ≥ 4/κ". For V-a′ (σ₀ = 0.15, κ = 10⁻⁴): n ≥ 4/(1.5·10⁻⁵) ≈ 2.7·10⁵. The second condition there, K ≤ 1, reads n ≥ 8^{7/4}·C_sb^{5/4}·κ^{−7/4}, about 10¹⁰·C_sb^{5/4} at σ₀κ = 1.5·10⁻⁵.
  2. *`lem:local`(a), line 1509.* The proof needs C_I{ρ_n + (ρ_n^{2r−2}T_n)^{1/(2r−1)}} ≤ s₀ with T_n = (4/κ)√n. At r = 3, ρ_n⁴T_n = (4/κ)·n^{−13/14}(log n)². Since s₀ ≤ ¾ (because f̲ ≤ f̄) and C_I ≥ 1 (take δ constant), a necessary condition is n^{13/14}/(log n)² ≥ 16.9/κ. This gives:

     | Arm | σ₀κ | n_L at least |
     |---|---|---|
     | V-a′: P2, κ = 10⁻⁴, σ₀ = 0.15 | 1.5·10⁻⁵ | ≈ 2.5·10⁹ |
     | same κ at σ₀ = 1 | 10⁻⁴ | ≈ 2.5·10⁸ |
     | sensitivity κ = 10⁻², σ₀ = 0.15 | 1.5·10⁻³ | ≈ 9·10⁶ |
     | V-b: DET c = 1, σ₀ = 0.15 | 0.15 | ≈ 2.4·10⁴ |
     | V-b: DET c = 10⁻², σ₀ = 0.15 | 1.5·10⁻³ | ≈ 9·10⁶ |

     These are lower bounds on n_L: the true C_I is larger and the true s₀ smaller. This step is the localization itself, not a loose constant: a small κ makes the variation radius T_n of the set K_n large.
  3. *`cor:A1L`, the statement that "describes the algorithm as run".* In Step 4 of `thm:AL` the rescaled problem has floor constant s₋κ. With the document's own illustration s₋ ≈ 3.7·10⁻⁷ (line 742), s₋κ ≈ 3.7·10⁻¹¹ and item 2 gives n₀ of order 10¹⁶. With the Gaussian design's constants (L = 0.1, f̄ ≈ 1.6, H = 0.2) I get s₋ ≈ 1.6·10⁻⁷ and the same order.
  4. *The radius.* In Case 2 of `thm:A`, M ≥ 256(r+1)/f̲² in unit coordinates, and e_o² ≥ (λ*)^{−1/r}. For V-a′ on the Gaussian design, σ₀f̲ ≈ 0.12, so M ≥ 7·10⁴. With the floor-order window taken with κ′ of the order of κ, the proved squared radius 4M·e_o²·max(σ₀, σ₀²) is then at least about 2·10⁶·n^{−5/6} in the original units, which falls below 1 only for n ≳ 3·10⁷. (A larger κ′ lowers the term κ′^{−1/r} and raises the bias term C_bv·V̄²·κ′^{2−1/r}; I did not optimise over κ′, because C_bv is not evaluated in the text.)
- **Severity.** Major, as a matter of honest framing of the headline and of Section `sec:pairing` (scope item 3: no finite-n prediction from an asymptotic bound). Not a defect of any proof or label.
- **Suggested fix.**
  1. Add to "What the prior needs" (next to the P4 onset bullet), to (D2) and to "Summary for the headline" one statement parallel to N3 to N5: n₀ of `cor:A1` and `cor:A1L` grows as κ decreases (through n_D ≥ 4/(σ₀κ) and through n_L, which at k = 2 needs (4/(σ₀κ))·n^{−13/14}(log n)² ≤ (s₀/C_I)⁵); at the plan's κ, with the constants of the proof, it is far above the plan's n; the constants are artefacts of the proof.
  2. Reword line 742 so that it does not suggest that the floor-order results are informative at practical n.
  3. In Table `tab:pairing`, rows 1 to 3, say that the entry is the asymptotic slope of an upper bound and that the theorem's onset at this κ is beyond the grid (see claim 2 for the column heading).
  4. State the trade-off: a larger κ lowers n₀ and raises κV* (row (b) fails on VS; the factor κ′^{2−1/r}V̄² in the radius).
- **Request for computation** (not run): n_D, n_L and M₀ for the cells of the plan, with the paper's values of C_I, C_sb, c_F, c_op and the margin constants of its Appendix B. It would refine the orders of magnitude above; it is not needed to substantiate the claim.

### Claim 2. Table `tab:pairing`: several "Prediction" entries say more than the cited results give

- **Location.** Table `tab:pairing` (1100–1124), column "Prediction"; "Sequencing" (1126); Summary, "Empirical checks" (136). This section is new after R1.
- **Claim.** The paragraph above the table says correctly that "a posterior upper bound gives a benchmark slope". Four entries go beyond that.
  1. *Rows 1 and 2, "slope ≈ −5/6" for P2 (V-a′) and for P1, P2, P3 with σ sampled (V-a).* For these only an upper bound is proved. A matching lower bound exists at a fixed scale for priors concentrated at the floor order only (`prop:B`: DET and P1). For P2 at a fixed scale none is proved, and with σ learned none is proved for any prior (Table `tab:g1`, row P1: "'Nothing faster' is not proved here"). So the supported entry is "no flatter than −5/6, asymptotically".
  2. *Row 3, "and no steeper" (V-b).* It rests on `prop:B`, whose label (534) says: "It bounds the posterior spread, not the error of an estimator built from the posterior." "Slope" is defined as the slope of the squared error (1098), and deviation (D6) says that the simulations report errors of posterior summaries. The same applies to row 4 and to line 136 ("the two predicted slopes are −0.833 and −0.857").
  3. *Row 6, "VS ≈ −5/6; S ≈ −6/7" under exact ALD (F.3).* VS is infinitely differentiable, so it lies in W^{3,2} and the Sobolev row of `thm:V1` gives n^{−6/7} for VS as well, with a larger constant (Table `tab:vss` says "VS is smooth, with much larger constants"). The different entry for VS is a judgement about constants at finite n. The theorem does not give it.
  4. *Row 7, "slope flattens toward −1/4" (F.3, prior G), and line 1126, "they can separate −5/6 from a flattening toward −1/4".* `prop:fg` is asymptotic at fixed b₀. Its label (1199, HQ N9) calls any conclusion about which rate binds at the paper's sample sizes PROVISIONAL, because it compares rates without constants. The entry is such a conclusion. Its tail bound is C/d with d = b₀^{1/4}n^{3/4} ≈ 32 at b₀ = 10⁻³, n = 1000, with C not computed.
- **Evidence.** The cited labels and lines. All statuses in the table are correctly "pending", "gated", "proof only" or "no check planned"; this claim is about the "Prediction" column only.
- **Severity.** Minor.
- **Suggested fix.** Rename the column "Benchmark slope of the bound (asymptotic)". Rows 1, 2: "≤ −5/6 (upper bound; no lower bound proved)". Row 3: "−5/6; `prop:B` bounds the posterior spread, not the error of a summary". Row 6: "≤ −6/7 for both asymptotically; VS has the larger constant". Row 7: "asymptotically −1/4; whether it binds on the grid is PROVISIONAL (label of `prop:fg`)". Line 136: "the two benchmark slopes". Line 1126: drop "a flattening toward −1/4" or mark it PROVISIONAL.

### Claim 3. `cor:A2P4`, label: the fixed-rate threshold "in the original coordinates" omits the factor σ₀^{−1/r}

- **Location.** Label of `cor:A2P4` (704): "Case (i) needs the threshold 2b_*(k, f̲), in the original coordinates 2b_*(k, σ₀f̲)". Also line 742 ("a growing rate needs b_n ≳ 180/(σ₀f̲)"). Line 1307 ("b_* in (L4a) is b_*(k, σ₀f̲)") is correct for the induced law of σ₀λ, but it does not give the conversion of the rate.
- **Claim.** K(σ₀λ) = σ₀^{−1/r}K(λ). If P4 is specified on the raw λ, as the sampler tables do (Tables `tab:sampler`, `tab:g2`), the induced unit-scale law of K is Gamma(s_K, σ₀^{1/r}b_K), and (L4a) there needs b_K ≥ 2σ₀^{−1/r}b_*(k, σ₀f̲). The proof has this factor for the growing rate (1704: "b_n ≥ max{1, 2σ₀^{−1/r}b_*(k, σ₀f̲)}, in the original coordinates"), and so does `rem:relaxed` (696). The label for the fixed rate does not. The corollary itself, stated in unit-scale coordinates, is correct.
- **Evidence.** Lines 704 against 1704 and 2398.
- **Severity.** Minor (a label; P4 is not implemented).
- **Suggested fix.** Write "in the original coordinates, for a prior placed on K of the raw λ, b_K ≥ 2σ₀^{−1/r}b_*(k, σ₀f̲)" in the label, and "b_n ≳ 180·σ₀^{−1/r}/(σ₀f̲)" in line 742.

---

## Part 5. The questions of the task

- **Labels.** The split label of `cor:A2` and the fixed-scale caveat of `par:hq3` are honest. `prop:L2nn` is correctly labelled PROVED with its scope (exact ALD; a prior that changes with n). I found no heuristic labelled PROVED.
- **"Oracle-free".** The phrase is no longer used as a description of a result (735). What the prior uses and what the guarantee assumes are separated, and the two oracle-type conditions on κ (row (a) onset, κV* ≤ ¼) are listed. The remaining gap is claim 1: the dependence of the headline's onset on κ.
- **Meng's questions.** "Partly true" is correctly argued for Q1 to Q3, and the split by setting (123–132, 1338–1381) matches the results.

## Verdict

1. No mathematical error found in scope: the five new statements, the restated `cor:A2`, `thm:AL` and `cor:A2L` hold as displayed, and all seven R1 fixes resolve their points.
2. The framing needs one substantive addition: with the proof's thresholds the headline and `cor:A1L` start far above the plan's sample sizes at κ = 10⁻⁴ (claim 1), and the "Prediction" column should be a benchmark column (claim 2).
3. Recommendation: accept the mathematics; revise Sections `sec:vss` and `sec:pairing`, (D2), line 742 and the label of `cor:A2P4` before release.

**Claims filed: 3 — fatal 0, major 1, minor 2.**
