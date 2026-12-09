# W21 / T1: what changes in the paper proof of Theorem 1

`paper_proof.tex` replaces lines 106 to 628 of `paper/sections/appendix_theory.tex` (subsections A.2 to A.11, from `pf:sec:outline` to the `\qed` of the proof of Theorem 1). Lines 630 to 642, a comment block about the proof of Theorem 2, stay as they are. Two small edits to the shared notation section go with it (N1 and N2 below; the exact text is in `tools/notation_edit.py`). `tools/build_paper.sh` builds a copy of the paper with all of this applied, outside `paper/`.

**The statement, the assumptions and the argument do not change** (BRIEF item 6). The theorem, Assumptions A and B, (Λ0), (Λ1), the support condition and σ₀ are not touched. The proof has the same steps in the same order: reduction to σ₀ = 1, coordinates, the mixture form, spline approximation, small ball and quadratic shift, smoothed truth and bias functional, evidence and denominator, localization, score events and shells, and the assembly. Every lemma keeps its label, and every lemma that the proof of Theorem 2 cites keeps what that proof uses (COORDINATION.md, C3). What goes is text that repeats the notation section, three items that nothing uses, and a few remarks.

Line numbers are those of `appendix_theory.tex` at commit `6150d8ce`.

## Lemma map

| Old | New | Change |
|---|---|---|
| A.2 Outline (`pf:sec:outline`) | the same | shorter; see D1, R2-1 |
| A.3 Reduction (`pf:sec:reduction`) | the same | tightened phrasing; see R2-2 |
| Lemma `pf:lem:coord` (Coordinates) | the same | (b) loses unused `pf:eq:ratio`; inline norm chain; see D4, R2-3 |
| Lemma `pf:lem:check` (Check loss) | the same | none (one-line $t<0$ formula restored after audit) |
| A.5 Mixture (`pf:sec:mix`, `pf:eq:mix`) | the same | remarks removed, wording tightened; see D5, R2-4 |
| Lemma `pf:lem:F` (Spline approximation) | the same | opening sentence trimmed; see R2-5 |
| Lemma `pf:lem:sb` (Small ball) | the same | minor wording tightened; see R2-6 |
| Lemma `pf:lem:qshift` (Quadratic shift) | the same | restated display sentence removed; see R2-7 |
| Lemma `pf:lem:smooth` (Smoothed truth) | the same | `g_r` sentence joined; see R2-8 |
| Lemma `pf:lem:bias` (Bias functional) | the same | displays merged, phrasing tightened; see R2-9 |
| Lemma `pf:lem:jc` (Evidence from prior mass) | the same | two displays inlined, wording tightened; see R2-10 |
| Lemma `pf:lem:den` (Denominator) | the same | stated with `W` only; displays merged/inlined; see D6, R2-11 |
| Lemmas `pf:lem:width`, `pf:lem:interp`, `pf:lem:conc` | the same | displays inlined, local shorthand $b$ in interp; see R2-12 to R2-14 |
| Lemma `pf:lem:local` (Uniform localization) | the same | remarks removed, displays merged/inlined; see D5, R2-15 |
| Lemma `pf:lem:score` (Score events) | the same | variance formula inlined; see R2-16 |
| Lemma `pf:lem:shell` (Balls and shells), parts (a) and (b) | Lemma `pf:lem:shell` (Shells), one statement | part (a) folded in, displays merged; see D2, R2-17 |
| A.11 Proof of Theorem 1 (`pf:sec:main`) | the same | `A_0`, `λ_0` removed; `pf:eq:Omegao` carries `C_o`; explicit $C_\ast$, merged displays; see D3, D7, R2-18 |

All 15 lemmas remain. Labels removed: `pf:eq:ratio` only. Every other label of lines 106 to 628 is kept (35 `\label`s).

## Changes, with how the new text matches the old step

**D1. "Recall that …" paragraphs (old lines 108–116, 136, 154–156, 176, 202, 216, 238, 275–279, 289–293, 337–341, 385, 423–427, 484–487).** Twelve places repeat definitions of the notation section (lines 27 to 104) word for word. Each is replaced by a pointer of a few words ("as in Appendix A.1"), inside the lemma that uses the symbols. *Match:* every definition is still stated once, in the notation section, exactly as before; no step uses anything new. Four sentences in those paragraphs are not repetition and are kept: `h ≤ 2n/J` and `dim V_J ≤ J + r`; the proof that `g_r` lies in `(0, 1]`; `K(ρ, T)` is compact, convex and symmetric; `K_n` does not depend on `λ`. In the outline, the two displays that repeated `L̂`, `ε_n` and the mixture formula are replaced by a reference to `pf:eq:mix`, the steps "integration over the penalty" and "assembly" become one item, and a few words are trimmed. The outline has no proof step. In `pf:sec:mix` (old line 202) the sentence that introduces `j_n` is reworded without "recall"; it says the same.

**D2. Lemma `pf:lem:shell` (old lines 501–540).** The old lemma had two parts. Part (a) bounded `N_λ` on a ball, and `∫ e^{s⟨t,u⟩} dν_λ` on a ball for `s ∈ {1, 2}`. Part (b), the bound on a shell, is the only part that the proof of the theorem uses, and its proof used (a) only with `s = 2` and squared radius `2ay₀`. The new lemma is the old part (b), with the same hypotheses and the same bound. *Match:* its proof is the old proof of (b) with the old proof of (a), at `s = 2` and squared radius `2ay₀`, written in place: Knight's identity and Cauchy–Schwarz in `L²(ν_λ)`; the split of the score by `P_J`; the Laplace moment generating function with `4t_j²/λ² ≤ 1/2`; `−log(1 − z) ≤ 2z`; then Lemma `pf:lem:check`(d), (e), Tonelli and Jensen. The constants are unchanged: the score part gives `exp{2√(2(J+r)ay₀) + 2ξ + 8β_J}` and the square root of the product is the stated bound. The sentence after the lemma on monotonicity in `λ` goes with part (a), since the proof of the theorem bounds `β_{J_o}` for every `λ ≥ ℓ_n` directly. The two citations "Lemma shell(b)" become "Lemma shell". Agreed with T2 (C3).

**D3. `A_0` and `λ_0` (old lines 555–559, 561, 563, 596–598).** Old: `A_0 = max{r, 2, c_op^{1/r}, q}` and `λ_0 = {n/(A_0 x)}^r`, used only to say that every `λ ≥ ℓ_n` has `λ^{−2} ≤ (A_0 x/n)^{2r}`. The entries `r`, `2` and `c_op^{1/r}` are used nowhere; only `q ≤ A_0` is. New: `n ℓ_n^{−1/r} < qx`, so `λ^{−2} ≤ ℓ_n^{−2} ≤ (qx/n)^{2r}`, and the third entry of `M_1` in `pf:eq:M1` is `(C_f q^{2r})^{1/(2r−1)}`. *Match:* the same comparison of `ℓ_n` with `x`, without the intermediate penalty `λ_0`; the chain for `4β_{J_o}` is the old one with `q` for `A_0`. `M_1` can only get smaller, and it still depends only on `(k, L, f̲, f̄, κ, κ', B_1)`. Needs N1. Agreed with T2 (C3).

**D4. Formula `pf:eq:ratio` (old lines 146–149 and one sentence of line 168).** Lemma `pf:lem:coord`(b) stated `Π_λ(B ∣ y) = N_λ(B)/N_λ(ℝⁿ)` for the posterior at a given penalty. This is left over from the fixed-penalty theorem: neither proof uses `Π_λ`. The new (b) keeps the bijection, the constant Jacobian and the bound `pf:eq:uniform-proper`. *Match:* the proof of `pf:eq:uniform-proper` is the old one; it now starts from the definition of `ν_λ` (the image of `Leb_r ⊗ Q_λ`), which is where the old proof also started after its change of variables. The change of variables that the proofs use is the one in `pf:sec:mix`, unchanged. Needs N2. Agreed with T2 (C4, item 1).

**D5. Remarks that no step uses.** In `pf:sec:mix` (old line 206): the sentence about a bound that drops the penalty, and (old line 210) "The support condition is not needed for this", which the sentence before it already implies ("every probability distribution `G_n`"). In the proof of Lemma `pf:lem:local` (old line 442): the opening sentence on where the penalty enters. In `pf:sec:main` (old line 545): "The proof has four parts: …". *Match:* no step changes; the statements already say what these sentences said.

**D6. Lemma `pf:lem:den` (old lines 344–348, 361, 376, 379, 565).** Old: `W' = W ∩ [ℓ_n, ∞)`, a bound with `G_n(W')`, and "under the support condition, `G_n(W') = G_n(W)`". The lemma is applied once, with `λ*/q = ℓ_n`, where `W' = W`. New: the hypothesis `λ*/q ≥ ℓ_n` and the bound with `G_n(W)`. *Match:* the proof is the old one with `W` for `W'`; it used `λ ≥ ℓ_n` for `λ` in the window, which the hypothesis now gives. `Ω_E`, `5/(4x)`, `n_D`, `C_D` and `pf:eq:den` are unchanged, and the lemma still does not use the support condition. Agreed with T2 (C4, item 2).

**D7. `pf:eq:Omegao` (old lines 587–590 and 620–624).** The bound on `P(Ω_o^c)` was stated with `1/J_o` and then, in the assembly, weakened to `C_o/x` "for all sufficiently large `n`, with a constant `C_o`". New: the display carries both bounds and the constant, `C_o = (4/9 + 8r/3)·256/(f̲² M_1) + 3/4`, valid when `x ≤ n`. *Match:* the same two steps (`J_o ≥ (f̲²/256) M_1 x`, and `1/(2n) ≤ 1/(2x)`), in one place; `x ≤ n` was already among the thresholds of the last paragraph.

## Round-two tightening (line-by-line compression, audited by `solPcheck`)

Round two tightened proofs and merged multi-line displays without altering any statement, assumption, constant, label, or mathematical step (audited line by line in `workers/paper_check_solP2.md`).

- **R2-1 (`pf:sec:outline`).** Replaced "Both hold, up to constants, exactly at $\varepsilon_n^2 = n^{-(2r-1)/(2r)}$" by "The smallest order satisfying both requirements is $\varepsilon_n^2 = n^{-(2r-1)/(2r)}$" (audit finding 3). *Match:* more accurate statement of the same heuristic.
- **R2-2 (`pf:sec:reduction`).** Tightened phrasing for $G_n'$ and replaced the closing repetition of the rescaled constants by "From now on $\sigma_0 = 1$, and the prime is dropped (Appendix A.1)". *Match:* the notation paragraph "Posteriors" (kept by N2) already defines that convention; everything T2 cites (C3) is unchanged.
- **R2-3 (`pf:lem:coord`(b)).** Inlined $\|y-Nc-Su\|_1 \ge \|P(y-Nc-Su)\|_2 = \|c-N^\top(y-Su)\|_2$ (as $P = NN^\top$) and compressed the closing two sentences for `pf:eq:uniform-proper`. *Match:* same projection, translation invariance, uniformity in $(u,\lambda)$, and integration against $Q_\lambda$.
- **R2-4 (`pf:sec:mix`).** Cited Lemma `pf:lem:coord`(b) directly for the Lebesgue density of $\nu_\lambda$ with $j_n$ (defined in Appendix A.1), inlined $0 < \int G_n(d\lambda) N_\lambda(\mathbb R^n) < \infty$, and tightened the $\sigma_0$ and Borel measurability sentences. *Match:* preserves every claim cited by T2 (C3, C4).
- **R2-5 (`pf:lem:F` intro).** Trimmed the opening sentence to "the $h$ and $V_J$ of Appendix A.1 satisfy $h \le 2n/J$ and $\dim V_J \le J+r$". *Match:* same two inequalities.
- **R2-6 (`pf:lem:sb`).** Merged the zero-padding clause for $\mu_q$ and the $q > m$ sentence. *Match:* identical singular-value bound and constants ($\tilde b, b_{\rm ev}, K_\varrho, \vartheta_r, \beta_r, C_{\rm sb}$).
- **R2-7 (`pf:lem:qshift`).** Removed the sentence immediately restating the concavity display and cited the display directly at $a = |t|\delta_A \le \varrho/2$ (noting $a=0$ is trivial). *Match:* same inequality and constants ($K, c_K$).
- **R2-8 ($g_r$ paragraph).** Joined the opening two sentences on $g_r \in (0, 1]$. *Match:* identical proof.
- **R2-9 (`pf:lem:bias`).** Tightened (a) (strictly convex quadratic on $\mathbb R^m$ for $\lambda > 0$ attains its minimum) and merged the 3-line `align` in (b) into a 2-line `gather`. *Match:* same $w = \lceil \lambda^{1/r} \rceil$, same bounds, same $C_{\rm bv} = C_s^2(2^{2r-1}+1)$.
- **R2-10 (`pf:lem:jc`).** Inlined $0 < G_n(W')v_0 \le Z_0 \le V_r(C_2 x)^{r/2} < \infty$ and the Jensen display; wrote $\mathrm{Var}(\ell_i(z)) \le z^2$ directly from the interval length $|z|$. *Match:* identical GGV Lemma 8.1, Fubini, Cauchy–Schwarz, and Chebyshev steps and $C_2/x$ bound.
- **R2-11 (`pf:lem:den`).** Removed redundant notation list in statement (pure rewording), inlined $\|\delta\|_2^2 \le \frac54 x$ and $n\{2/(\lambda\varepsilon)\}^{2/(2r-1)} \le qx$, collapsed the 2-line `align` for $-\log Q_\lambda(u^\circ + B_{\varepsilon/2})$ into one display (noting $(n^{r-1/2})^{2/(2r-1)}=n$), and omitted restating $C_1 = \max\{\bar f/2, 1/L\}$ in *Evidence* (stated right above in Lemma `pf:lem:jc`). *Match:* same $\mathcal G, \delta_A, K, n_D, v_0, \Omega_E, 5/(4x), C_D$.
- **R2-12 (`pf:lem:width`).** Combined the split of $\langle\xi,\delta\rangle$ and both pointwise bounds into one chain and compressed the expectation sentence. *Match:* identical Rademacher/sub-Gaussian bound.
- **R2-13 (`pf:lem:interp`).** Introduced local shorthand $b = a^{(2r-2)/(2r-1)} T^{1/(2r-1)}$ and tightened the $w > r$, $w = r$ ("interpolating $\delta_W$ at $r$ points gives a polynomial $p$ of degree at most $r-1$ with $p|_W = \delta_W$", audit finding 2), and window-choice cases. *Match:* identical $C_0, C', C_I$.
- **R2-14 (`pf:lem:conc`).** Inlined the two unnumbered displays ($G_K$ definition in statement; $G_K - G_K^{(i)}$ bound in proof) and tightened prose while keeping all four citations. *Match:* identical symmetrization, contraction, and one-sided Efron–Stein argument.
- **R2-15 (`pf:lem:local`).** Tightened statement (keeping `→ 0` in (a) per C5 and all constants per C3), dropped the unreferenced editorial sentence on $r=1$ in (a) (keeping the exact $\rho_n^{2r-2}T_n$ display and $4r^2-8r+1 \ge 1$ per C3), folded Lemma `pf:lem:width` inline in *The event* (explicitly defining $G_{K_n} = \sup_{K_n}|\hat L - L|$, HQ check nit 2), inlined *Mass of $A_1$* using $\gamma = \alpha_n/(2\sqrt n\rho_n)$ (crediting $\int e^{-\gamma\|c\|_2}dc = r!V_r\gamma^{-r}$ separately from Tonelli, HQ check nit 3), and merged *Mass of $A_2$*'s Chernoff/Gamma-MGF calculation into one single-line display (keeping $\TV^{(r)}(\delta)\le\TV^{(r)}(\theta)+V^{*}=n^{r-1}\Gamma/\lambda+V^{*}$ and $V^{*}\le\bar V$, HQ check nit 1). *Match:* same $n_L, \Omega_G, 64/(\underline f^2 n \rho_n^2)$ and bound.
- **R2-16 (`pf:lem:score`).** Dropped the 1-line notation reminder for $t, \Omega_\zeta(J)$ and inlined the $\mathrm{Var}(\zeta^\top Q\zeta)$ formula. *Match:* identical Chebyshev and Hoeffding bounds.
- **R2-17 (`pf:lem:shell`).** Inlined $I_1, I_2$, the $\langle\zeta,\delta\rangle$ split, and $\bar I_1$; collapsed the \eqref{pf:eq:vol} + Laplace MGF + $-\log(1-z)\le 2z$ + $\|t\|_2^2$ chain into one single-line display; removed the two subheadings and the unreferenced post-proof remark on $\sigma_0$. *Match:* identical Knight + Cauchy–Schwarz + Laplace MGF + remainder + Tonelli + Jensen proof.
- **R2-18 (`pf:sec:main`).** Tightened prose; inlined $n\ell_n^{-1/r} < qx$, $\Omega_o$, and the shell cover; dropped the repeated $C_D$ formula (keeping the exact dependence sentence after \eqref{pf:eq:M1} per C5); wrote "prefactors are bounded by powers of $n$" (audit finding 4); collapsed the 2-line `align*` for $\|(I-P_{J_o})Su^*\|_2$ and the two $\mathcal E_a$ displays into single displays (naming $J=J_o, y_0=x, \xi=x$ and the event $\Omega$ for Lemma `pf:lem:shell`, HQ check nit 4); corrected "Dividing the same chain by $n$" to "multiplying by $\log(2n)/n$"; merged the final $C_\ast/(n e_o^2) \le C n^{-1/(2r)}$ display into the Assembly `align*` with explicit $C_\ast = (\frac{13}{4} + C_o + C_{\rm sh})/4$; condensed the threshold/uniformity paragraph while keeping all 10 conditions on $n_0$ and all parameter dependencies. *Match:* identical steps, constants, labels, and C3/C5 compatibility.

## Edits to the shared notation section that go with the draft

**N1 (line 100).** In the list of constants, "`B_2`, `A_0`, `λ_0`, `C_f`, and `M_1`" becomes "`B_2`, `C_f`, and `M_1`". Needed by D3. Agreed with T2 (C3).

**N2 (lines 51–60).** The paragraph "Posteriors" loses `Π_λ` and `pf:eq:post`. New text: "We write `Π(· ∣ y)` for the posterior (eq:post-random) of Theorem 1, in which the penalty is integrated over its prior `G_n`; Appendix A.3 reduces a general `σ₀` to `σ₀ = 1`. For `λ > 0` and Borel `B ⊂ ℝⁿ` let `N_λ(B) = ∫_B e^{−L̂(θ−θ*)} dν_λ(θ)`. At `σ₀ = 1`, `Π` is the mixture (pf:eq:mix)." The rest of the paragraph ("From the end of Appendix A.3 …") is unchanged. Needed by D4; it shortens the notation section by 5 lines. Agreed with T2 (C4, item 1).

Nothing else in lines 1 to 105 or 629 to 889 changes.

## What was not shortened, and why

- **Core proofs of Lemmas `pf:lem:F`, `pf:lem:check`, `pf:lem:smooth`, `pf:lem:sb`, `pf:lem:qshift`, and `pf:lem:score`, and all lemma statements apart from the three round-one simplifications D2, D4 and D6.** Round two compressed repeated wording and merged displays where safe, without altering any lemma statement from round one, and left every mathematical step and explicit constant intact; further cuts would have to drop a step or a constant.
- **Citing a published result instead of a proof.** No lemma matches a published statement exactly. The small-ball bound is uniform and non-asymptotic for a Laplace scale mixture; the shift inequality for products of Laplace measures is new; the spline and interpolation lemmas need their explicit supports and constants.
- **The list of thresholds and of what the constants depend on, at the end of `pf:sec:main`.** The theorem claims that `M`, `C` and `n_0` depend only on the listed quantities, and the proof of Theorem 2 uses the conditions on `n`.

## Options left to the owner (not in `paper_proof.tex`)

**O1. Cut the list of steps in the outline.** The main text already sketches the proof in the paragraph after Theorem 1 ("The proof, in Appendix A, writes the posterior as a ratio …"). The same kind of overview was cut from the proof of Theorem 2 in W18 for this reason. The subsection would keep its label and the paragraph "Where the rate comes from". This saves about half a page more. It is an editorial choice; the proof is not affected.

**O2. Drop the bias functional and `e_o` (out of scope under BRIEF item 6).** With `V* ≤ V̄` assumed, the smoothed truth of Lemma `pf:lem:smooth` could be used directly, with `x = 4C_1' n^{1/(2r)}`. Lemma `pf:lem:bias` and the definitions of `𝔟_n` and `e_o` would go, about half a page. Everything the proof of Theorem 2 cites would still hold. This changes the definition of `x` and removes the minimisation step, so it is a change of the argument and was not made.
