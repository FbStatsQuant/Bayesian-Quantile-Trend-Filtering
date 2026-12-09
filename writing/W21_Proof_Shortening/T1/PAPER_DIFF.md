# W21 / T1: what changes in the paper proof of Theorem 1

`paper_proof.tex` replaces lines 106 to 628 of `paper/sections/appendix_theory.tex` (subsections A.2 to A.11, from `pf:sec:outline` to the `\qed` of the proof of Theorem 1). Lines 630 to 642, a comment block about the proof of Theorem 2, stay as they are. Two small edits to the shared notation section go with it (N1 and N2 below; the exact text is in `tools/notation_edit.py`). `tools/build_paper.sh` builds a copy of the paper with all of this applied, outside `paper/`.

**The statement, the assumptions and the argument do not change** (BRIEF item 6). The theorem, Assumptions A and B, (Λ0), (Λ1), the support condition and σ₀ are not touched. The proof has the same steps in the same order: reduction to σ₀ = 1, coordinates, the mixture form, spline approximation, small ball and quadratic shift, smoothed truth and bias functional, evidence and denominator, localization, score events and shells, and the assembly. Every lemma keeps its label, and every lemma that the proof of Theorem 2 cites keeps what that proof uses (COORDINATION.md, C3). What goes is text that repeats the notation section, three items that nothing uses, and a few remarks.

Line numbers are those of `appendix_theory.tex` at commit `6150d8ce`.

## Lemma map

| Old | New | Change |
|---|---|---|
| A.2 Outline (`pf:sec:outline`) | the same | shorter; see D1 |
| A.3 Reduction (`pf:sec:reduction`) | the same | none |
| Lemma `pf:lem:coord` (Coordinates) | the same | (b) loses the unused formula `pf:eq:ratio`; see D4 |
| Lemma `pf:lem:check` (Check loss) | the same | none |
| A.5 Mixture (`pf:sec:mix`, `pf:eq:mix`) | the same | two remarks removed; see D5 |
| Lemma `pf:lem:F` (Spline approximation) | the same | none |
| Lemma `pf:lem:sb` (Small ball) | the same | none |
| Lemma `pf:lem:qshift` (Quadratic shift) | the same | none |
| Lemma `pf:lem:smooth` (Smoothed truth) | the same | none |
| Lemma `pf:lem:bias` (Bias functional) | the same | none |
| Lemma `pf:lem:jc` (Evidence from prior mass) | the same | none |
| Lemma `pf:lem:den` (Denominator) | the same | stated with `W` only; see D6 |
| Lemmas `pf:lem:width`, `pf:lem:interp`, `pf:lem:conc` | the same | none |
| Lemma `pf:lem:local` (Uniform localization) | the same | one remark removed; see D5 |
| Lemma `pf:lem:score` (Score events) | the same | none |
| Lemma `pf:lem:shell` (Balls and shells), parts (a) and (b) | Lemma `pf:lem:shell` (Shells), one statement | part (a) folded into the proof; see D2 |
| A.11 Proof of Theorem 1 (`pf:sec:main`) | the same | `A_0`, `λ_0` removed; `pf:eq:Omegao` carries `C_o`; see D3, D7 |

All 15 lemmas remain. Labels removed: `pf:eq:ratio` only. Every other label of lines 106 to 628 is kept.

## Changes, with how the new text matches the old step

**D1. "Recall that …" paragraphs (old lines 108–116, 136, 154–156, 176, 202, 216, 238, 275–279, 289–293, 337–341, 385, 423–427, 484–487).** Twelve places repeat definitions of the notation section (lines 27 to 104) word for word. Each is replaced by a pointer of a few words ("as in Appendix A.1"), inside the lemma that uses the symbols. *Match:* every definition is still stated once, in the notation section, exactly as before; no step uses anything new. Four sentences in those paragraphs are not repetition and are kept: `h ≤ 2n/J` and `dim V_J ≤ J + r`; the proof that `g_r` lies in `(0, 1]`; `K(ρ, T)` is compact, convex and symmetric; `K_n` does not depend on `λ`. In the outline, the two displays that repeated `L̂`, `ε_n` and the mixture formula are replaced by a reference to `pf:eq:mix`, the steps "integration over the penalty" and "assembly" become one item, and a few words are trimmed. The outline has no proof step. In `pf:sec:mix` (old line 202) the sentence that introduces `j_n` is reworded without "recall"; it says the same.

**D2. Lemma `pf:lem:shell` (old lines 501–540).** The old lemma had two parts. Part (a) bounded `N_λ` on a ball, and `∫ e^{s⟨t,u⟩} dν_λ` on a ball for `s ∈ {1, 2}`. Part (b), the bound on a shell, is the only part that the proof of the theorem uses, and its proof used (a) only with `s = 2` and radius `2ay₀`. The new lemma is the old part (b), with the same hypotheses and the same bound. *Match:* its proof is the old proof of (b) with the old proof of (a), at `s = 2` and `2ay₀`, written in place: Knight's identity and Cauchy–Schwarz in `L²(ν_λ)`; the split of the score by `P_J`; the Laplace moment generating function with `4t_j²/λ² ≤ 1/2`; `−log(1 − z) ≤ 2z`; then Lemma `pf:lem:check`(d), (e), Tonelli and Jensen. The constants are unchanged: the score part gives `exp{2√(2(J+r)ay₀) + 2ξ + 8β_J}` and the square root of the product is the stated bound. The sentence after the lemma on monotonicity in `λ` goes with part (a), since the proof of the theorem bounds `β_{J_o}` for every `λ ≥ ℓ_n` directly. The two citations "Lemma shell(b)" become "Lemma shell". Agreed with T2 (C3).

**D3. `A_0` and `λ_0` (old lines 555–559, 561, 563, 596–598).** Old: `A_0 = max{r, 2, c_op^{1/r}, q}` and `λ_0 = {n/(A_0 x)}^r`, used only to say that every `λ ≥ ℓ_n` has `λ^{−2} ≤ (A_0 x/n)^{2r}`. The entries `r`, `2` and `c_op^{1/r}` are used nowhere; only `q ≤ A_0` is. New: `n ℓ_n^{−1/r} < qx`, so `λ^{−2} ≤ ℓ_n^{−2} ≤ (qx/n)^{2r}`, and the third entry of `M_1` in `pf:eq:M1` is `(C_f q^{2r})^{1/(2r−1)}`. *Match:* the same comparison of `ℓ_n` with `x`, without the intermediate penalty `λ_0`; the chain for `4β_{J_o}` is the old one with `q` for `A_0`. `M_1` can only get smaller, and it still depends only on `(k, L, f̲, f̄, κ, κ', B_1)`. Needs N1. Agreed with T2 (C3).

**D4. Formula `pf:eq:ratio` (old lines 146–149 and one sentence of line 168).** Lemma `pf:lem:coord`(b) stated `Π_λ(B ∣ y) = N_λ(B)/N_λ(ℝⁿ)` for the posterior at a given penalty. This is left over from the fixed-penalty theorem: neither proof uses `Π_λ`. The new (b) keeps the bijection, the constant Jacobian and the bound `pf:eq:uniform-proper`. *Match:* the proof of `pf:eq:uniform-proper` is the old one; it now starts from the definition of `ν_λ` (the image of `Leb_r ⊗ Q_λ`), which is where the old proof also started after its change of variables. The change of variables that the proofs use is the one in `pf:sec:mix`, unchanged. Needs N2. Agreed with T2 (C4, item 1).

**D5. Remarks that no step uses.** In `pf:sec:mix` (old line 206): the sentence about a bound that drops the penalty, and (old line 210) "The support condition is not needed for this", which the sentence before it already implies ("every probability distribution `G_n`"). In the proof of Lemma `pf:lem:local` (old line 442): the opening sentence on where the penalty enters. In `pf:sec:main` (old line 545): "The proof has four parts: …". *Match:* no step changes; the statements already say what these sentences said.

**D6. Lemma `pf:lem:den` (old lines 344–348, 361, 376, 379, 565).** Old: `W' = W ∩ [ℓ_n, ∞)`, a bound with `G_n(W')`, and "under the support condition, `G_n(W') = G_n(W)`". The lemma is applied once, with `λ*/q = ℓ_n`, where `W' = W`. New: the hypothesis `λ*/q ≥ ℓ_n` and the bound with `G_n(W)`. *Match:* the proof is the old one with `W` for `W'`; it used `λ ≥ ℓ_n` for `λ` in the window, which the hypothesis now gives. `Ω_E`, `5/(4x)`, `n_D`, `C_D` and `pf:eq:den` are unchanged, and the lemma still does not use the support condition. Agreed with T2 (C4, item 2).

**D7. `pf:eq:Omegao` (old lines 587–590 and 620–624).** The bound on `P(Ω_o^c)` was stated with `1/J_o` and then, in the assembly, weakened to `C_o/x` "for all sufficiently large `n`, with a constant `C_o`". New: the display carries both bounds and the constant, `C_o = (4/9 + 8r/3)·256/(f̲² M_1) + 3/4`, valid when `x ≤ n`. *Match:* the same two steps (`J_o ≥ (f̲²/256) M_1 x`, and `1/(2n) ≤ 1/(2x)`), in one place; `x ≤ n` was already among the thresholds of the last paragraph.

## Edits to the shared notation section that go with the draft

**N1 (line 100).** In the list of constants, "`B_2`, `A_0`, `λ_0`, `C_f`, and `M_1`" becomes "`B_2`, `C_f`, and `M_1`". Needed by D3. Agreed with T2 (C3).

**N2 (lines 51–60).** The paragraph "Posteriors" loses `Π_λ` and `pf:eq:post`. New text: "We write `Π(· ∣ y)` for the posterior (eq:post-random) of Theorem 1, in which the penalty is integrated over its prior `G_n`; Appendix A.3 reduces a general `σ₀` to `σ₀ = 1`. For `λ > 0` and Borel `B ⊂ ℝⁿ` let `N_λ(B) = ∫_B e^{−L̂(θ−θ*)} dν_λ(θ)`. At `σ₀ = 1`, `Π` is the mixture (pf:eq:mix)." The rest of the paragraph ("From the end of Appendix A.3 …") is unchanged. Needed by D4; it shortens the notation section by 5 lines. Agreed with T2 (C4, item 1).

Nothing else in lines 1 to 105 or 629 to 889 changes.

## What was not shortened, and why

- **Lemmas `pf:lem:F`, `pf:lem:sb`, `pf:lem:qshift`, `pf:lem:smooth`, `pf:lem:bias`, `pf:lem:jc`, `pf:lem:width`, `pf:lem:interp`, `pf:lem:conc`, `pf:lem:score`, `pf:lem:check`, and the reduction.** Their proofs are already written step by step with no repetition; a shorter text would have to drop a step or a constant.
- **Citing a published result instead of a proof.** No lemma matches a published statement exactly. The small-ball bound is uniform and non-asymptotic for a Laplace scale mixture; the shift inequality for products of Laplace measures is new; the spline and interpolation lemmas need their explicit supports and constants.
- **The list of thresholds and of what the constants depend on, at the end of `pf:sec:main`.** The theorem claims that `M`, `C` and `n_0` depend only on the listed quantities, and the proof of Theorem 2 uses the conditions on `n`.

## Options left to the owner (not in `paper_proof.tex`)

**O1. Cut the list of steps in the outline.** The main text already sketches the proof in the paragraph after Theorem 1 ("The proof, in Appendix A, writes the posterior as a ratio …"). The same kind of overview was cut from the proof of Theorem 2 in W18 for this reason. The subsection would keep its label and the paragraph "Where the rate comes from". This saves about half a page more. It is an editorial choice; the proof is not affected.

**O2. Drop the bias functional and `e_o` (out of scope under BRIEF item 6).** With `V* ≤ V̄` assumed, the smoothed truth of Lemma `pf:lem:smooth` could be used directly, with `x = 4C_1' n^{1/(2r)}`. Lemma `pf:lem:bias` and the definitions of `𝔟_n` and `e_o` would go, about half a page. Everything the proof of Theorem 2 cites would still hold. This changes the definition of `x` and removes the minimisation step, so it is a change of the argument and was not made.
