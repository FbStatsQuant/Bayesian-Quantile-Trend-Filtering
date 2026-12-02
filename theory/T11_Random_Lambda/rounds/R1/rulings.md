# T-11 · Round R1 · Judge's rulings (Fable, standing judge)

**PRE-REVIEW. R1 is a pre-fix round.**

- **Text ruled on:** the frozen copy `rounds/R1/base/WRITEUP_82b7bb0.tex`. All line numbers refer to it. The live `WRITEUP.tex` was not used.
- **Reviews:** `review_fable.md` (F1–F5), `review_neon.md` (Ne1–Ne4), `review_astra.md` (A1–A6). 15 claims.
- **Known lists:** R0 F1–F18 (`rounds/R0/audit_astra.md`, `head_rulings.md`); HQ N1–N9 and S1–S5 (`hq/audit_2026-12-02/fable.md` §2, §4).
- **How I checked:** each claim against the base text and the proofs it touches, by hand. No R or Python was run.
- **Splits:** F3 and A2 each contain two separate points with different rulings. They are split into a/b, so the table has 17 parts.

**What I could not check.**
- The Padilla PDF is not in `literature/` on this machine. A5 was checked against the project's own record, `theory/T07_Bayes_Thm3/PADILLA_THM3_BREAKDOWN.md` §3 (Step 1) and §8, not against the PDF.
- The paper's appendix constants (c_F, C_sb, c_op) are taken as quoted in the base text.
- I ruled on the claims. I did not re-derive every in-scope proof from scratch. The three reviewers agree that no displayed inequality of the core items fails, and none of their claims says otherwise.

---

## 1. Rulings

| ID | Ruling | One-line reason |
|---|---|---|
| F1 | ALREADY KNOWN (HQ N4, with N3 and N5) | The onset of cor:A2L(ii) is the first n with β_n ≥ 2s_-^{-1/r}·b_*(k, s_-f̲) (line 1913). I re-did the arithmetic: at k = 2 the √(2U) term alone gives about 6×10^10 (f̲ = 1, H = 1) to 2×10^11 (f̲ = 0.3). HQ N4 records exactly this; nothing goes beyond it. |
| F2, Ne1 | **SUBSTANTIATED** | cor:A2 (342–358) assumes a density ≥ c_G·n^{-γ}/λ on [ℓ_n, n^r] and is labelled PROVED under (L4a). The density puts mass ≥ c_G·n^{-γ}·log 2 on {K > 2^{-1/r}K(ℓ_n)}; (L4a) caps that mass by C_G·exp{−b(2κ)^{-1/r}n^{1/(2r)}} whenever Ax ≤ 2^{-1/r}K(ℓ_n). So the PROVED branch is empty in row (a) and, in rows (b)–(c), outside a constant-factor sliver next to the floor. P4, the only prior that uses (L4a), violates the density hypothesis. Not in R0 or HQ. |
| F3a, Ne2 | ALREADY KNOWN (HQ N2) | The Summary (line 86) omits the side condition κV* ≤ 1/4 of row (b), and "κ may be chosen freely" is asymptotic only. This is HQ N2, word for word. |
| F3b | **SUBSTANTIATED** (minor) | Row (a) hides a condition of the same type in "for large n" (line 1237): λ* ≥ 2ℓ_n holds exactly when n ≥ (2κ)^{2(2r+1)}·B_S^{4r} (exponent identity checked: 2r²/(2r+1) − (r − ½) = 1/(2(2r+1))). It links κ to the unknown B_S. Line 405 calls the row (b) analogue "of oracle type"; the row (a) one is not listed. HQ N2 covers row (b) only. The remark on units is a nitpick. |
| F4 | **SUBSTANTIATED** (minor) | Lines 89, 472, 750 and 914 read as "learning σ needs a moment of order 1 + 1/(2r), and that is sharp". What is proved: prop:sharp(a) refutes only the tail C/n^{1/(2r)} (its own lower bound tends to zero), and prop:moment(c) with cor:A1L gives contraction at the same radius under a uniformly integrable first moment. Lines 459, 523 and 2100 say it correctly; the four lines above do not. Not R0 F2, which is about law-by-law necessity. |
| F5 | NITPICK | Holds: under P4 the proof (1907–1911) uses only β_n·u ≥ 1, x ≥ 4 and λ* ≤ (n/2)^r, so rows (b)–(c) hold from V* ≥ 2^r·n^{-1/2} and z_n ≥ 1. The displayed rows are correct, only weaker than proved. Optional. |
| Ne3 | NITPICK | Holds as a remark: line 1789 writes "when x ≤ C_x·n^{1/(2r)}·log n" where the hypothesis is on m₀x. The lemma and its use are unaffected: m₀ ≥ 256(r+1)/f̲² gives the bound on x with a constant that n_N is already allowed to depend on, and the closing sentence of the paragraph is true. A missing one-line justification. |
| Ne4 | NITPICK | cor:A1L's last sentence (368) names only M as depending on H. As written it is true: the only H-dependent part of C is the shell term, which is O_H(e^{-rx/2}) ≤ 1/x for n ≥ n₀(H), and "sufficiently large n" already allows n₀(H). Nothing downstream uses the dependence. A precision of wording. |
| A1 | **SUBSTANTIATED** | The counterexample is correct (checked in §2, Fix 2): G_n = e^{-n²}·G⁰ + (1 − e^{-n²})·δ_{exp(−n²)} fails L2 on every row and keeps every bound of thm:V1. So "is L2 necessary?" (O6, lines 157, 527, 751, 2106) is not OPEN for a general G_n: the answer is no. R0 F7 fixes "always needed" (line 98) but would leave the label OPEN, which is wrong. The excess over R0 F7 is what is ruled here. |
| A2a | ALREADY KNOWN (R0 F2) | The defect (cor:A1 is cited at lines 89, 444, 472 for "every prior above the floor" without its window hypothesis) is R0 F2. The excess is a stronger repair, and it is valid: at Dθ* = 0 the centred small-ball mass is nondecreasing in λ, so the fixed-scale floor-order bound holds for every floored prior. R0's fix as described is also correct, so the excess is optional (see §3, note 1). |
| A2b | NITPICK | Holds: on a polynomial truth, P4 gives the row (c) radius without the factor β_n, through a half-line variant of lem:cden (not through thm:AL as stated). The displayed row is a valid upper bound. Optional. |
| A3 | NITPICK | Holds: an admissible target can have ne_o² = 1, where the bound C/(ne_o²) says nothing (example checked). The displayed inequalities and the claim-table rows state the tail explicitly; only "the posterior contracts … for every comparison penalty" (line 86) is affected, and R0 F7 and HQ N7 already rewrite it. The excess is one clause of wording (see §3, note 4). |
| A4 | **SUBSTANTIATED** (minor) | prop:tlg(c) (578) says without condition that the floor variant "does not satisfy (L4a)". Its proof (1573) shows this only when Ax < K(ℓ_n)/2, and Astra's P3 example with Ax = (1 − e^{-2bK_f})·K_f satisfies (L4a) while triggered (checked). A PROVED item states more than its proof gives. Sheet v2 (line 255) already says "in general". |
| A5 | **SUBSTANTIATED** (minor) | The Summary (69–82) and §8 (973–985) present the localization step of Padilla's proof as established, with only "not checked line by line" as a caveat. The project's own record (T07 breakdown §3 Step 1, §8) says that step (Prop. 3, eq. (37)) uses Lemma 24, which fails as stated. Owner rules R8 and R11 apply. No T-11 proof depends on it. |
| A6 | **SUBSTANTIATED** (minor) | prop:C allows r ≥ 1, and the last sentence of its label (497) says the paper's Theorem 1 holds over all the laws used. Theorem 1 assumes k ≥ 1, so r ≥ 2 (line 164), and its localization uses r ≥ 2 (line 1080). The sentence is unsupported at r = 1. |

---

## 2. Fixes required (deduplicated)

Seven fixes. None changes an existing proof step of an in-scope PROVED or FALSE item. Fix 2 needs one new short proof.

**Fix 1 (F2, Ne1). Restate cor:A2 and its label. Statement and label change.**
- Split the corollary by prior:
  - (i) *Density priors* (density ≥ c_G·n^{-γ}/λ on [ℓ_n, n^r]; covers P2, P3). Label **CONDITIONAL on (L4b)**. PROVED without (L4) only where the trigger is vacuous, K(ℓ_n) ≤ Ax. That never happens in row (a) for large n, and in rows (b)–(c) only for targets within a constant factor of the floor, where the rate is the floor-order rate up to constants.
  - (ii) *Prior P4* (Gamma on K(λ), truncated at K(ℓ_n)), with rate b_K ≥ 2b_*(k, f̲), or a growing rate 1 ≤ b_n ≤ log n with the factor b_n and rem:relaxed. Label **PROVED via (L4a)**. Its window mass is the one computed at line 1245, not the density bound.
- Then the row table, common to both.
- Carry the split to: the label at 358; the claim-table row (118); the Summary base-case bullet (87); Table check2 row 6 (741), which cites "Cor. A2" for P4; the sentence "The targets are those of Corollary A2" (391) can stay.
- The proof text (1237–1245) already treats the two cases separately; give the P4 paragraph its own heading. No mathematical change.
- THEOREM_SHEET_v2 line 95 has the same conflict and needs the same split.

**Fix 2 (A1). L2 is not necessary in general: change the label of O6 and add the counterexample. Label change, plus one new short proof.**
- Lines 157, 527, 751, 2106 (O6) and line 98 must stop saying that the necessity of L2 for a general G_n is OPEN or that L2 is "always needed". R0 F7's "sufficient; general necessity OPEN" is not enough.
- State: under exact ALD, L2 is sufficient and not necessary. Keep prop:fg (for the fixed Gamma the rate is set by where L2 last holds).
- The counterexample, as I verified it:
  - G⁰ a fixed beta-prime law of prop:tlg; a_n = e^{-n²}; G_n = a_n·G⁰ + (1 − a_n)·δ_{a_n}. L1 holds.
  - L2 fails on every row: for large n the window [c_-h^r, c_+h^r] misses the atom, so its mass is ≤ e^{-n²}, below e^{-Bn/h} for every fixed B because n/h ≤ √n.
  - Atom evidence (normalised ALD likelihood): the density of ν_λ is ≤ J_n(λ/2)^m, and ∫∏_i p_{θ_i,σ}(y_i)dθ = 1 for every σ. Hadamard gives J_n ≤ 2^{rm} (the diagonal of DDᵀ is C(2r, r) ≤ 4^r). So the evidence at λ = a_n is ≤ (2^{r-1}a_n)^m, also after integrating σ.
  - G⁰ evidence: ≥ p_*(y)·e^{-C_E d} on the event of lem:evid(b). Under exact ALD, Q_*/σ_* ~ Gamma(n, 1), so p_*(y) ≥ e^{-Cn} off an event of probability e^{-cn}.
  - Posterior odds of the atom against G⁰: ≤ exp{−(m − 1)n² + O(n)}. Given the G⁰ component the posterior is the thm:V1 posterior. Hence the tail C/d of thm:V1 holds on every row, for known or IG scale.
- State what stays open: necessity of a *relative* evidence condition, or of L2 inside a restricted family of hyperpriors. The construction uses exact ALD and does not touch prop:C(c).
- The Theory head froze the claim scope for round 1 (ruling on R0 F18). Whether this enters as a new numbered item or as a remark is the head's call. The label change is required either way.

**Fix 3 (A4). Qualify prop:tlg(c). Statement change.**
- Replace "The floor variant does not satisfy (L4a)" (578) by the statement its proof gives: (L4a) fails at every target with Ax < K(ℓ_n)/2, that is at all genuine higher-order targets; within a constant factor of the floor it can hold.
- Same qualifier in Table check1 row 2F, L4 cell (715), and in O2(i) "so (L4a′) fails" (523, 2098). Sheet v2 line 255 is already correct.
- Apply together with Fix 1: it is the same sliver.

**Fix 4 (F4). Say what the order 1 + 1/(2r) is sharp for. Statement change.**
- At lines 89, 472, 750 (heading and text) and 914 write, in substance: "With σ learned and a floor, contraction at the same radius holds under a uniformly integrable first moment, with a tail that tends to zero without a rate (prop:moment(c)); a bounded mean without uniform integrability is not enough (prop:sharp(b)); with no moment condition it can fail (prop:B1). The tail C/(ne_o²) needs (M), and among uniform power moments the order 1 + 1/(2r) is sharp for that tail."
- For adaptive targets keep R0 F4's qualifier: thm:AL's hypotheses, including (L4a′), at the one cutoff used.

**Fix 5 (F3b). Make the row (a) onset explicit and list it as oracle-type. Statement and scope change.**
- In row (a) of cor:A2 and cor:A2L replace "for large n" by the condition it stands for: λ* ≥ 2ℓ_n, that is n ≥ (2κ)^{2(2r+1)}·B_S^{4r} (at k = 2: (2κ)^{14}·B_S^{12}). Equivalently κ ≤ ½·n^{1/(2(2r+1))}·B_S^{-2r/(2r+1)}.
- Add it to "What is oracle-free, and what is not" (399–407) next to the row (b) item, and carry it into the Summary sentence that HQ N2 already rewrites (line 86).
- Optional: one sentence that κ has units of 1/y, so "any κ > 0" is a choice of scale.

**Fix 6 (A5). State the known gap in the benchmark's proof. Statement change.**
- In the Summary (69–82) and in §8 "Step by step" (973–985): quote Theorem 3 as the published target. Say that its localization step (Prop. 3, eq. (37)) relies on Lemma 24, which the project's T07 check found does not hold as stated, so the table describes the published argument and does not vouch for it. Say that the Bayesian localization (lem:local) is independent and uses the paper's own interpolation and empirical-process bounds.
- The fixer should confirm the two equation numbers against the PDF; I could not (see the top of this file).

**Fix 7 (A6). Restrict one sentence of prop:C's label. Label change.**
- Line 497, last sentence: "For r ≥ 2 the paper's Theorem 1, with λ = cn^{r−1/2}, holds uniformly over all the laws used here." Keep prop:C itself at r ≥ 1.

---

## 3. Verified, no action required (advisory)

These hold but do not have to be fixed. Notes 1, 4 and 5 touch sentences that R0 fixes are rewriting now, so the fixer may want them.

1. **A2a, a stronger repair for R0 F2.** At B1's truth (θ* = 0) take λ* = ℓ_n, x = 4K(ℓ_n), u° = 0. Q_λ(B_ϱ) = P(‖AU‖ ≤ λϱ) for standard Laplace U, so it is nondecreasing in λ, and the bound of line 1069 at λ = ℓ_n, q = 1 holds for every λ ≥ ℓ_n. lem:jc with W′ = [ℓ_n, ∞) gives the denominator with B = 0; every supported penalty has K(λ) ≤ x/4, so no under-smoothing term. Result: at fixed σ₀ the floor-order bound holds for **every** prior on [ℓ_n, ∞), the same class as in prop:B1. With it, the original sentence "for every prior above the floor" is true for the two posteriors (not for the marginal MAP, where R0 F2 stands).
2. **A2b.** On polynomial truths P4 has mass ≥ ½ on [λ*, ∞), so the same centred bound gives row (c) at radius M·z_n/n with no factor β_n. It needs lem:cden on a half-line; thm:AL as stated does not give it.
3. **F5.** Rows (b)–(c) of cor:A2L hold from V* ≥ 2^r·n^{-1/2} and z_n ≥ 1. With note 2 and HQ N7 this would give a cleaner row (c).
4. **A3.** When R0 F7 rewrites line 86, write "bound" or add "when ne_o² → ∞". "Contracts for all admissible targets" would be wrong at bounded ne_o².
5. **Ne3.** When R0 F12 rewrites line 1789, add "(from m₀ ≥ 256(r+1)/f̲²)" after the bound on x.
6. **Ne4.** cor:A1L, last sentence: "M and n₀ depending on H" removes the ambiguity.
7. **F1.** Its suggested wording (onset written into cor:A2L(ii); line 403 without "and nothing else") is a sound way to apply HQ N4.

**Computation request (not needed for any ruling).** F1 asks for the threshold 2s_-^{-1/r}·b_*(k, s_-f̲), D₀ and M on the paper's three designs at k = 2. Two independent hand calculations (HQ N4, F1) and mine agree on the order 10^10–10^11, so this would only refine a known figure. It needs Felipe's OK through HQ.

---

## 4. Tally

| | Parts | IDs |
|---|---|---|
| **Substantiated** | **8** (7 distinct fixes) | F2, Ne1, F3b, F4, A1, A4, A5, A6 |
| **Nitpick** | **5** | F5, Ne3, Ne4, A2b, A3 |
| **Already known** | **4** | F1 (HQ N4), F3a and Ne2 (HQ N2), A2a (R0 F2) |

17 parts from 15 claims. No claim is fatal. No ruling overturns a displayed inequality of thm:AL, cor:A2L, thm:A, cor:A1, cor:A1L, thm:V1, prop:B, prop:B1, prop:C, prop:D, prop:fg or prop:tlg; the substantiated points are about statements, labels and scope.

## 5. Status of this round

R1 was run on the pre-fix text 82b7bb0, so it cannot close the cycle whatever its tally (owner rule R5); the stop rule applies only to a round on the finalised text.
