# W21 / T1 paper scout: cuts in the proof of Theorem 1 (`appendix_theory.tex` l.106–642)

Read-only report. Line numbers are those of `paper/sections/appendix_theory.tex` at HEAD 6150d8ce.
Every "used by" claim below comes from `grep -n` over the whole file and `grep -rn` over `paper/sections/*.tex`
(no label of l.106–642 is cited outside `appendix_theory.tex`, except `pf:sec:mix` and `pf:sec:prior`/`pf:prop:exprior`,
which `theory.tex` l.28 and l.66 cite).
Checked against BRIEF item 6 (same assumptions, same argument) and COORDINATION C3 (what T2 needs).
"Source lines" means physical lines of the `.tex` file. Many of the lines are long paragraphs, so the saving on the PDF page is larger than the line count suggests.

---

## Part A: in scope (same argument, every step kept)

### A1. Lemma `pf:lem:shell`: part (a) is not used; merge it into the proof of (b). Also delete the remark at l.540.
- **Lines:** 501–540.
- **Evidence.** `pf:lem:shell` is cited at l.104 (notation, the meaning of Ω), l.596 ("Lemma shell(b)") and l.600 (twice: "the hypothesis of Lemma shell", "Lemma shell(b) therefore gives"). Nothing outside the lemma uses the first inequality of (a) (the bound on N_λ(𝓑)) or the case s = 1. The proof of (b) uses only the second inequality of (a), with s = 2 and 2ay₀ in place of ay₀ (l.533). The remark at l.540 (monotonicity in λ; "the score is never averaged") is used nowhere: the main proof bounds β for every λ ≥ ℓ_n directly (l.596–598).
- **Replacement** (whole of l.501–540; l.537 is kept word for word):
```latex
\begin{lemma}[Shells]\label{pf:lem:shell}
Let Assumptions~\ref{ass:A} and~\ref{ass:B} hold. Let $\lambda>0$, $1\le J\le m$, $y_0>0$, $a>0$, $\xi\ge0$, and let $\Omega\subset\Omega_\zeta(J)\cap\{|\langle t,u^{*}\rangle|\le\xi\}$ be an event. Put $\beta_J=c_F^2mh^{2r-1}/\lambda^2$ and assume $4c_F^2h^{2r-1}\log(2n)\le\lambda^2/2$. Then, for $\mathcal E=\{\theta:\|\delta\|_\infty\le s_0,\ ay_0<\|\delta\|_2^2\le2ay_0\}$,
\[
\E\bigl[\Nl(\mathcal E)\ind_\Omega\bigr]\le V_r(2ay_0)^{r/2}\exp\Bigl\{-\frac{\fl}4ay_0+\sqrt{2(J+r)ay_0}+\xi+4\beta_J\Bigr\}.
\]
\end{lemma}

\begin{proof}
By Lemma~\ref{pf:lem:check}(c), $-\Lh(\delta)=\langle\zeta,\delta\rangle-\Rh(\delta)$ with $\Rh(\delta)=\sum_iR_i(\delta_i)\ge0$, so Cauchy--Schwarz in $L^2(\nul)$ gives $\Nl(\mathcal E)\le I_1^{1/2}I_2^{1/2}$ with
\[
I_1=\int_{\mathcal E}e^{2\langle\zeta,\delta\rangle}\,d\nul,\qquad I_2=\int_{\mathcal E}e^{-2\Rh(\delta)}\,d\nul .
\]
Since $(I-P_J)N=0$ (Lemma~\ref{pf:lem:F}),
\[
\langle\zeta,\delta\rangle=\langle P_J\zeta,\delta\rangle+\langle(I-P_J)\zeta,S(u-u^{*})\rangle=\langle P_J\zeta,\delta\rangle+\langle t,u\rangle-\langle t,u^{*}\rangle .
\]
On $\Omega$, Cauchy--Schwarz gives $|\langle P_J\zeta,\delta\rangle|\le\sqrt{J+r}\,\|\delta\|_2$, and $|\langle t,u^{*}\rangle|\le\xi$. By \eqref{pf:eq:pyth}, $\mathcal E\subset\{\|\delta\|_2^2\le2ay_0\}\subset\{\|c-\bar c(u)\|_2\le\sqrt{2ay_0}\}$, so \eqref{pf:eq:vol} and the moment generating function $\int e^{vw}(\lambda/2)e^{-\lambda|w|}dw=(1-v^2/\lambda^2)^{-1}$, $|v|<\lambda$, give on $\Omega$
\[
I_1\le e^{2\sqrt{2(J+r)ay_0}+2\xi}\,V_r(2ay_0)^{r/2}\prod_{j=1}^m\Bigl(1-\frac{4t_j^2}{\lambda^2}\Bigr)^{-1},
\]
because $4t_j^2/\lambda^2\le4\|t\|_\infty^2/\lambda^2\le4c_F^2h^{2r-1}\log(2n)/\lambda^2\le\frac12$ on $\Omega_\zeta(J)$, by hypothesis. With $-\log(1-z)\le2z$ on $[0,\frac12]$ and $\|t\|_2^2\le c_F^2mh^{2r-1}$ on $\Omega_\zeta(J)$, the product is at most $e^{8\|t\|_2^2/\lambda^2}\le e^{8\beta_J}$. Hence, on $\Omega$, $I_1\le\bar I_1:=V_r(2ay_0)^{r/2}\exp\{2\sqrt{2(J+r)ay_0}+2\xi+8\beta_J\}$, a deterministic bound.
On $\mathcal E$, $\|\delta\|_\infty\le s_0\le\min\{L,3\fl/(4\fu)\}$, so Lemma~\ref{pf:lem:check}(d), (e) and independence give $\E e^{-2\Rh(\delta)}\le e^{-\Lm(\delta)}\le e^{-(\fl/2)\|\delta\|_2^2}\le e^{-(\fl/2)ay_0}$; by Tonelli and Lemma~\ref{pf:lem:coord}(c), $\E I_2\le V_r(2ay_0)^{r/2}e^{-(\fl/2)ay_0}$. By Jensen, $\E[\Nl(\mathcal E)\ind_\Omega]\le\bar I_1^{1/2}(\E I_2)^{1/2}$, which is the claim.
\end{proof}
```
- **How it matches the old step.** This is old (b) word for word, with old (a) at s = 2 and radius 2ay₀ written in place. The steps are the same: Knight + Cauchy–Schwarz split, score decomposition, Laplace mgf, −log(1−z) ≤ 2z, Tonelli/Jensen.
- **Constants checked.** The score part gives e^{2√(J+r)·√(2ay₀)+2ξ} = e^{2√(2(J+r)ay₀)+2ξ}. The mgf product at s = 2 is ≤ e^{2·4·‖t‖²/λ²} ≤ e^{8β_J}. The square root of Ī₁·E I₂ is V_r(2ay₀)^{r/2}exp{√(2(J+r)ay₀)+ξ+4β_J−(f̲/4)ay₀}. This is the old bound unchanged.
- **Saves:** about 12 source lines (40 → 28).
- **Consequences.** l.596 and l.600: "Lemma~\ref{pf:lem:shell}(b)" becomes "Lemma~\ref{pf:lem:shell}" (3 places). l.104 (shared) is still correct as it stands. T2 does not cite this lemma. The T1 lead already proposed this in C3, item 2.
- **Risk:** none.

### A2. `A_0` and `λ_0` in `pf:sec:main`: three of the four entries are dead, and λ₀ is only a relay.
- **Lines:** 555–559, 561 (third entry of `pf:eq:M1`), 563, 596–598; notation l.100 (shared).
- **Evidence.** `A_0` appears only at l.100, 555, 557, 559, 561, 563, 596 and 598. The only properties used are q ≤ A₀ (l.557) and the power A₀^{2r} (l.598). Nothing uses the entries r, 2 and c_op^{1/r}. `λ_0` appears only at l.100, 555, 557 and 559, and its one job is to give λ^{-2} ≤ (A₀x/n)^{2r}.
- **Replacement for l.555–559:**
```latex
Since $q\ge1$,
\[
n\ell_n^{-1/r}=\kappa^{-1/r}n\en^2=q^{1/r}\kappa'^{-1/r}n\en^2\le q\,ne_o^2<qx,
\]
so every $\lambda\ge\ell_n$ satisfies $\lambda^{-2}\le\ell_n^{-2}<(qx/n)^{2r}$. With $C_D=\tfrac54C_1+\tfrac32+C_{\rm sb}(1+q)$ the constant of Lemma~\ref{pf:lem:den} and $C_f=4c_F^2(512/\fl^2)^{2r-1}$, let
```
  In `pf:eq:M1`, the third entry becomes `\bigl(C_fq^{2r}\bigr)^{1/(2r-1)}`. At l.563, "$A_0$ only on $(k,\kappa,\kappa')$" becomes "$q$ only on $(\kappa,\kappa')$". At l.596–598, "$\lambda^{-2}\le(A_0x/n)^{2r}$" becomes "$\lambda^{-2}\le(qx/n)^{2r}$", and "$C_fA_0^{2r}M_1^{-(2r-1)}x$" becomes "$C_fq^{2r}M_1^{-(2r-1)}x$".
- **Check.** ℓ_n^{-1/r} < qx/n, raised to the power 2r, gives ℓ_n^{-2} < (qx/n)^{2r}. The chain at l.598 is then 4c_F² n (512n/(f̲²M₁x))^{2r−1}(qx/n)^{2r} = C_f q^{2r} M₁^{−(2r−1)} x ≤ x, by the new third entry. The old M₁ also still works, since q ≤ A₀.
- **How it matches.** It is the same comparison of ℓ_n with x, with the intermediate penalty λ₀ removed.
- **Saves:** about 2 source lines (the definitions of A₀ and λ₀ and the sentence "so λ₀ < ℓ_n").
- **Consequences.** Notation l.100 (shared): remove "`A_0`, `\lambda_0`,". This is already proposed in C3, item 1. T2 needs nothing from these.
- **Risk:** none. M₁ can only get smaller, so M = 4M₁C₁′ can too. The theorem only asserts that M exists.

### A3. "Recall that …" paragraphs that copy the notation section word for word.
I checked each one against l.27–104: the definitions are identical.

| Lines | Delete | Keep |
|---|---|---|
| 108–116 | the "Recall that δ…" sentence, the display of L̂, L, ε_n², "(nε_n²)^{2r}=n" (used nowhere), and the display of Π and N_λ (it is the same as notation l.56–58 and `pf:eq:mix`) | one line: "At $\sigma_0=1$ the posterior is the ratio \eqref{pf:eq:mix} of two integrals over the penalty, with $\nul$ the prior of $\theta$ given $\lambda$. Six steps:" |
| 136 | "Recall from Appendix~… the functions … $V_r$." | "Pascal's rule gives" |
| 154 | "Recall that $u^{*}=D\thetas$ and $c^{*}=N^\top(\thetas-Su^{*})$." (notation l.48) | the rest of (c) |
| 176 | the whole line (same as notation l.45, including C₁) | — |
| 216 | "Recall that, for an integer … projector onto $V_J$." (notation l.63) | "For $1\le J\le m$, $h\le2n/J$ and $\dim V_J\le J+r$." (not in the notation section) |
| 238 | the whole line (notation l.67) | — |
| 275–278 | the display of **G**_w, **b** and g_r, and "and $C_s=1+r/g_r$" (notation l.68–71) | l.279, starting "The constant $g_r$ of Appendix~\ref{pf:sec:notation} depends only on $r$ and lies in $(0,1]$. …" (this is a proof, so it stays) |
| 289–293 | the whole paragraph (notation l.72–75; "It is used at the comparison penalty" is a remark) | — |
| 337–341 | the whole paragraph (notation l.76–79 and l.67) | — |
| 385 | "Recall that … $K(\rho,T)=\{…\}$;" | "For $\rho,T>0$ the set $K(\rho,T)$ is compact, convex and symmetric." (Lemma `pf:lem:conc` needs this when it is applied at l.454) |
| 423–427 | the display and $s_0$ (notation l.82–86) | "The set $K_n$ does not depend on $\lambda$." |
| 484–487 | the whole paragraph (notation l.63–66, identical) | — |

- **How it matches.** Each definition is still stated once, in the notation section, which every lemma already depends on. No step changes.
- **Saves:** about 32 source lines, roughly ⅔ of a page.
- **Consequences:** none for T2. C3 does not list any of these lines.
- **Risk:** none. One readability cost: a reader of Lemma `pf:lem:den` now looks up e_o and x in the notation section. Its statement could say "with $e_o$ and $x$ as in Appendix~\ref{pf:sec:notation}" (a few words, no extra line).

### A4. Lemma `pf:lem:coord`(b): formula `pf:eq:ratio` for Π_λ is not used. The change of variables is done twice.
- **Lines:** 146–149, and the sentence at l.168 that derives `pf:eq:ratio`; notation l.50–56 and l.60 (shared).
- **Evidence.** `pf:eq:ratio` is cited only in its own proof (l.168). Π_λ appears only at l.53, 56, 60 and 148; the proofs of Theorems 1 and 2 never use the posterior at a fixed λ. This formula is left over from the earlier fixed-penalty theorem. `pf:sec:mix` (l.202–204) does the substitution again for the random-λ posterior. That second derivation is the one the proof uses, and T2 needs it (`pf:eq:mix`). `pf:eq:uniform-proper` must stay (T2, l.664), and it does not depend on Π_λ: its proof (l.168–172) bounds N_λ(ℝⁿ) straight from the definition of ν_λ.
- **Replacement for (b)** (l.146–153):
```latex
\item $(c,u)\mapsto Nc+Su$ is a linear bijection $\R^r\times\R^m\to\R^n$, with $u=D\theta$ and a constant Jacobian that does not depend on $\lambda$, and, uniformly in $\lambda>0$,
\begin{equation}\label{pf:eq:uniform-proper}
0<\Nl(\R^n)\le\exp\Bigl\{\sum_{i=1}^n\rho_\tau(Z_i)\Bigr\}\int_{\R^r}e^{-\min\{\tau,1-\tau\}\|c\|_2}\,dc<\infty .
\end{equation}
```
  In the proof (l.168), delete "and $e^{-\lambda\|u\|_1}du=(2/\lambda)^md\Ql(u)$. Substitute in \eqref{pf:eq:post}, cancel the Jacobian and $(2/\lambda)^m$, and divide both integrals by $\exp\{-\sum_i\rho_\tau(Z_i)\}$; this gives \eqref{pf:eq:ratio}". Then write "For \eqref{pf:eq:uniform-proper}: by the definition of $\nul$, $\Nl(\R^n)=\exp\{\sum_i\rho_\tau(Z_i)\}\int\!\int\exp\{-\sum_i\rho_\tau(y_i-(Nc+Su)_i)\}\,dc\,d\Ql(u)$; $\rho_\tau(x)\ge a|x|$ …" (the rest is unchanged).
- **How it matches.** The properness bound is proved by the same argument. Only the unused fixed-λ identity goes. The change of variables is now done once, in `pf:sec:mix`.
- **Saves:** about 4 source lines in T1's range. A further 6 to 7 lines go if the shared notation drops `pf:eq:post` and Π_λ (l.50–56, and the clause "so that $\Pi_\lambda(B\mid y)=\Nl(B)/\Nl(\R^n)$ (Lemma~\ref{pf:lem:coord}(b)) and" in l.60).
- **Consequences.** If the notation keeps Π_λ, then l.60's citation "(Lemma coord(b))" points at a removed formula, so l.60 must change in any case. That is a shared line and needs a C-entry with T2. T2 does not use Π_λ or `pf:eq:post` (checked by grep).
- **Risk:** low. Watch out for this: l.60 also carries the binding sentence "From the end of Appendix reduction … σ₀ = 1 …". Keep that sentence.

### A5. Remarks that the proof does not use.
| Lines | Text | Why it can go |
|---|---|---|
| 206 | "The factor $(\lambda/2)^m$ … uniform in $\lambda$. A bound that drops the penalty, such as … unbounded in $\lambda$." (2 sentences) | It explains why; outline step 1 and notation l.48 already say it. No step depends on it. |
| 210 | "The support condition is not needed for this." | The sentence before it already says "every probability distribution G_n". |
| 293 | "It is used at the comparison penalty $\lambda^*$." | It goes with A3 anyway. |
| 442 | "The penalty enters only through … data only." | This is orientation. The statement of (b) already says "for every λ ≥ ℓ_n", and l.463–476 show it. |
| 540 | the whole paragraph | see A1 |

- **Saves:** about 4 source lines (they are long, so about 8 PDF lines).
- **Consequences:** none. T2's C3 row on `pf:sec:mix` needs only properness for every G_n and measurability, and both stay.
- **Risk:** none. I would keep the sentence at l.448 ("This is the substantive use of $r\ge2$…"): it backs up the main-text claim (theory.tex: "This step is where $k\ge1$ is needed").

### A6. Merge display `pf:eq:Omegao` with its only use in the Assembly.
- **Lines:** 587–590 and 620–623.
- **Evidence.** `pf:eq:Omegao` is cited once (l.620), where it is weakened at once with J_o ≥ (f̲²/256)M₁x, which is already known at l.576.
- **Replacement.** At l.587, replace from "With Lemma~\ref{pf:lem:score}," to the end of the display by:
```latex
With Lemma~\ref{pf:lem:score} and $J_o\ge(\fl^2/256)M_1x$,
\begin{equation}\label{pf:eq:Omegao}
\pr(\Omega_o^c)\le\Bigl(\frac49+\frac{8r}3\Bigr)\frac{256}{\fl^2M_1x}+\frac1{2n}+\frac1{4x}\le\frac{C_o}x,\qquad C_o=\Bigl(\frac49+\frac{8r}3\Bigr)\frac{256}{\fl^2M_1}+\frac34,
\end{equation}
whenever $x\le n$.
```
  At l.620–624, replace "Third, by \eqref{pf:eq:Omegao} … with a constant $C_o$." by "Third, $\pr(\Omega_o^c)\le C_o/x$ by \eqref{pf:eq:Omegao}."
- **Check.** By Lemma `pf:lem:score`, P(Ω_ζ(J)^c) ≤ 4/(9(J+r)) + 1/(2n) + 8r/(3J) ≤ (4/9+8r/3)/J + 1/(2n). The Chebyshev term is 1/(4x). Then 1/J_o ≤ 256/(f̲²M₁x), and 1/(2n) ≤ 1/(2x) when x ≤ n. Together the last two give 1/(2x)+1/(4x) = (3/4)/x. The condition x ≤ n is already among the thresholds at l.628 ("in particular … x ≤ n beyond them"), so no new threshold is needed. C_o was implicit before; it is now explicit and depends only on (r, f̲, M₁).
- **How it matches.** The same bound, in one place.
- **Saves:** about 3 source lines.
- **Consequences:** none (C_o is listed at notation l.100, and the name stays).
- **Risk:** none.

### A7. Lemma `pf:lem:den`: the set W′ and the support-condition sentence are not used.
- **Lines:** 344 and 348 (statement), 379 (last sentence of the proof), 565 (first sentence); the W′ inside the proof (l.361, 376, 379).
- **Evidence.** The lemma is applied once (l.565), with λ*/q = ℓ_n, so W′ = W ∩ [ℓ_n,∞) = W, and l.565 has to say so. The clause "Under the support condition, G_n(W′) = G_n(W)" is never used. T2 needs Ω_E, d_n, 5/(4x), n_D and the label (C3), and does not need W′.
- **Replacement.** Statement: "… $q\ge1$ and $W=[\lambda^*/q,\lambda^*]$ with $\lambda^*/q\ge\ell_n$. There is $n_D$ … on which $\int G_n(d\lambda)\,\Nl(\R^n)\ge G_n(W)\,V_r(\sqrt x/2)^re^{-C_Dx}$, …" Delete l.348. In the proof, write W for W′ (l.361 "Fix $\lambda\in W$", l.376 "for every $\lambda\in W$", l.379 "these $W$, $\mathcal G$ and $v_0$"; Lemma `pf:lem:jc` keeps its general Borel set W′ and is applied with W′ = W). Delete the last sentence of l.379. At l.565, delete "Since $\lambda^{*}/q=\ell_n$, $W\cap[\ell_n,\infty)=W$." and write "By Lemma~\ref{pf:lem:den} with this $\lambda^{*}$ and $q$ (note $\lambda^*/q=\ell_n$)…".
- **How it matches.** The proof uses λ ≥ ℓ_n for λ in the window (l.361); the new hypothesis λ*/q ≥ ℓ_n gives this directly. The steps are the same.
- **Saves:** about 2 source lines.
- **Risk:** low. Lean may state `denominator_interface` with W′; that does not matter for the paper.

### A8. Optional (owner decision): the outline subsection `pf:sec:outline`.
- **Lines:** 106–127 (22 source lines, about ½ page).
- **Evidence.** It contains no proof step. The main text (theory.tex, the paragraph after Theorem 1 that begins "The proof, in Appendix~\ref{app:proofs}, writes the posterior as a ratio…") gives the same sketch. There is a precedent: W18 cut the four-step overview of Theorem 2 for exactly this reason (l.662 comment, "HQ ruling (Felipe)").
- **Option.** Delete l.108–125 and keep only "Where the rate comes from" (l.126), as one paragraph at the start of `pf:sec:main` or as the whole outline subsection. At the least, do the A3 cut of l.108–116.
- **Consequences.** The label `pf:sec:outline` is cited at l.25 and l.89, both shared. If the subsection goes, both need edits (a C-entry with T2). Keeping a one-paragraph subsection under the same label avoids that.
- **Risk:** needs care, but only as an editorial decision. The proof is untouched. Felipe or HQ should decide, because the outline was written for readers.

### A5′. Item 5 (cite instead of reprove): nothing usable in scope. See the rejected list (Lemmas `pf:lem:sb`, `pf:lem:qshift`, `pf:lem:F`, `pf:lem:interp`).

---

## Part B: out of scope under BRIEF item 6 (for the record)

**B1. Drop the bias functional and e_o.** Use Lemma `pf:lem:smooth` directly, with x := 4C₁′n^{1/(2r)}. I checked this: with w = ⌈λ*^{1/r}⌉, u° = u_w satisfies ‖P^⊥S(u*−u°)‖₂ ≤ √x/2, λ*‖u°‖₂ ≤ √x/2 and λ* ≥ (4n/x)^r, so l.352–379 and l.580 go through. The two bounds of `pf:eq:eo` still hold (the lower one because C₁′ ≥ κ′^{−1/r}), as do P(Ω_E^c) ≤ 5/(4x), c_sup, and the thresholds n ≥ κ′² and r^r ≤ κ′n^{r−1/2} ≤ (n/2)^r. It would save Lemma `pf:lem:bias`(a), the definitions of 𝔟_n and e_o in the notation section, and about 12–15 lines, and it would make x deterministic (so the "free of the truth" sentence at l.628 becomes trivial). It is out of scope because it changes the definition of x and removes the minimisation step.

---

## Rejected (examined, not proposed)

- **The four entries of `M_1` (pf:eq:M1).** All are used: the 1st for J_o ≥ 1 (l.576), the 2nd for ‖(I−P)Su*‖ ≤ √x (l.587), the 3rd for β (l.598), and the 4th for the exponent and for (f̲/16)M₁ ≥ r (l.604, l.608).
- **`B_2`, `C_1′`, `C_D`, `pf:eq:window`.** T2 cites B₂, C₁′ and C_D (l.765, 774). The label `pf:eq:window` is used once and could be inlined, but that saves under 1 line.
- **Deduplicating the u° facts at l.580 against `pf:eq:ucirc`.** u° is local to the proof of `pf:lem:den`. Exporting it would need a new hypothesis or label, and the chain at l.581–586 restates the facts anyway. The gain is under 1 line.
- **Lemma `pf:lem:bias`(b), "In particular … c₀" clause.** It is used (l.547). The general-λ form is the proof itself.
- **Compressing the list of thresholds at l.628.** It is needed for the claim that n₀ depends only on the listed constants and n₁, and C3 needs the conditions on n.
- **Lemma `pf:lem:check`(d), upper bound ½f̄t².** It is used to get m_i ≤ C₁t² for |t| ≤ L (Lemma `pf:lem:jc`).
- **Lemma `pf:lem:check`(e), the bound on E R_i².** It is a step of (e) itself.
- **Lemma `pf:lem:coord`(c), "in particular ν_λ{‖δ‖ ≤ ϱ} ≤ V_rϱ^r".** It is used in `pf:lem:jc` (l.326).
- **`pf:sec:reduction`.** T2 needs all of it (C3).
- **Lemma `pf:lem:local`, the computation of the mass of A₂.** Already short. A Chernoff rewrite would be a different argument (item 6).
- **Lemma `pf:lem:sb` → cite a Gaussian small-ball theorem.** The bib has no Li–Shao or Lifshits key. The known results are asymptotic as ε → 0, and the uniform non-asymptotic form with the Laplace scale mixture is not a single published statement. It would also be a different argument.
- **Lemma `pf:lem:qshift` → cite a published bound.** I know of no published shift inequality for products of Laplace measures with ℓ₂ cost on symmetric convex sets. The trivial ℓ₁ shift costs λ‖u°‖₁ ≍ V*√n, which is too large (outline, l.120).
- **Lemma `pf:lem:F` → cite discrete spline approximation (Mammen–van de Geer, Tibshirani 2014).** The constants and the structure (row and column support for the Schur test) differ.
- **Lemma `pf:lem:interp` → cite a discrete Gagliardo–Nirenberg inequality.** I found no exact match, and there is no bib key.
- **Lemma `pf:lem:jc` → cite Ghosal–Ghosh–van der Vaart Lemma 8.1 directly.** That lemma is about KL neighbourhoods with a fixed prior. Here Jensen runs jointly over (λ, θ), and a variance bound replaces the KL second moment, so the adaptation is needed.
- **The sentence at l.448 ("substantive use of r ≥ 2").** Keep it: it backs up the main-text claim.

## Total

Part A in-scope total: about 59 source lines in l.106–642 (A1 12, A2 2, A3 32, A4 4, A5 4, A6 3, A7 2). A further 6–7 shared notation lines could go if T2 agrees to A4. The optional A8 adds up to about 18 lines. Because most of the cut lines are long paragraphs or displays, I estimate about 1 to 1.5 PDF pages at the paper's layout, or nearer 2 with A8.
