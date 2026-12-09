# W21 / T1 paper round two: worker `neonP2`

Edited copy: `writing/W21_Proof_Shortening/T1/paper_r2/neonP2.tex` (lines 243 to end only; lines 1–242 are byte-for-byte identical to `T1/paper_proof.tex`).
Build folder: `$HOME/lean-build/w21/T1/paper/neonP2` (0 errors, 0 undefined references or citations, 0 overfull `\hbox` warnings in the edited range; all `\label`s identical to `paper_proof.tex`).

## 1. Counts and page length

| Measure | Before (R1, lines 243–461) | After (R2, lines 243–404) | Change |
|---|---:|---:|---:|
| Source lines (`wc -l`) | 219 | 162 | −57 (−26.0%) |
| Words (`wc -w`) | 1923 | 1482 | −441 (−22.9%) |
| Characters (`wc -c`) | 23976 | 20563 | −3413 (−14.2%) |
| PDF length, our half (`A.9`–`A.12`) | 6.4 pages (p. 43 l. 33/47 – p. 50 l. 6/40) | 4.9 pages (p. 43 l. 33/46 – p. 48 l. 26/42) | −1.5 pages (−23.4%) |
| PDF length, full Theorem 1 proof (`A.2`–`A.12`) | 14.6 pages (p. 35 l. 19/37 – p. 50 l. 6/40) | 13.1 pages (p. 35 l. 19/37 – p. 48 l. 26/42) | −1.5 pages |
| Full paper PDF | 76 pages | 75 pages | −1 page |

Full `neonP2.tex` (`wc`): 461 lines / 5049 words / 56903 chars → 404 lines / 4608 words / 53490 chars. Pass 2 saved 15 words (−1.0%, below the 2% stopping rule) while resolving three overfull displays from Pass 1.

## 2. Changes (for `PAPER_DIFF.md`)

1. **Localization intro (old l. 245 → new l. 245).**
   - *Old:* "For $\rho,T>0$, the set $K(\rho,T)$ of Appendix~\ref{pf:sec:notation} is compact, convex and symmetric."
   - *New:* "For $\rho,T>0$, $K(\rho,T)$ is compact, convex and symmetric."
   - *Match:* Same statement; the global pointer to Appendix~\ref{pf:sec:notation} is already in Appendix~\ref{pf:sec:outline}.

2. **Lemma `pf:lem:width` (Width, old ll. 252–254 → new ll. 252–256).**
   - *Old:* Three prose sentences splitting $\langle\xi,\delta\rangle$, bounding the coarse term, then the fine term and applying $h\le 2n/J$.
   - *New:* Combines the split and both pointwise bounds into one inequality chain and compresses the expectation bounds into one sentence.
   - *Match:* Exact same steps: $(I-P_J)N=0$ (Lemma~\ref{pf:lem:F}), Cauchy–Schwarz with $\E\|P_J\xi\|_2\le(\operatorname{tr}P_J)^{1/2}\le\sqrt{J+r}$, maximum of $2m$ sub-Gaussian variables with variance proxy $c_F^2h^{2r-1}$ via \eqref{pf:eq:F}, and $h\le 2n/J$. Statement unchanged.

3. **Lemma `pf:lem:interp` (Interpolation, old ll. 261–264 → new ll. 263–265).**
   - *Old:* Separate sentences for $w>r$, $w=r$, the case $T\le a$, $nx^*\ge r$, and $nx^*<r$, repeating $a^{(2r-2)/(2r-1)}T^{1/(2r-1)}$ across cases.
   - *New:* Introduces local shorthand $b=a^{(2r-2)/(2r-1)}T^{1/(2r-1)}$ and tightens the wording for the $w>r$, $w=r$, and window-choice cases.
   - *Match:* Identical construction ($W\ni i_0$, Lemma~\ref{pf:lem:coord} for $w>r$, interpolation for $w=r$, $\mathbf G_w$ bound via $g_r$, $\varrho_w$, $C_0=r/g_r$, $C'=(1+\sqrt{C_0})/(r-1)!$, $w=n$ for $T\le a$, $w=\lceil nx^*\rceil$ for $nx^*\ge r$, $s\le\sqrt na$ for $nx^*<r$, and the same $C_I=\sqrt{C_0}+2^{r-1}C'$). Statement unchanged.

4. **Lemma `pf:lem:conc` (Concentration, old ll. 266–281 → new ll. 267–274).**
   - *Old:* Two unnumbered displays (definition of $G_K$ in the statement; bound on $G_K-G_K^{(i)}$ in the proof) and verbose phrasing for symmetrization, contraction, and Efron–Stein.
   - *New:* Both displays moved inline; phrasing tightened while keeping every citation (`vandervaart1996weak` Lemma 2.3.6, `ledoux1991probability` Theorem 4.12, `efron1981jackknife`, `boucheron2013concentration` Theorem 3.1).
   - *Match:* Exact same statement (pure rewording) and proof: measurability via countable dense subset, boundedness by $2\|\delta\|_1$, symmetrization, conditional contraction with $\ell_i(0)=0$ and symmetry of $K$, one-coordinate replacement $Z_i'$, interval bound from Lemma~\ref{pf:lem:check}(a), and one-sided Efron–Stein.

5. **Lemma `pf:lem:local` (Uniform localization, old ll. 283–331 → new ll. 276–312).**
   - *Old:* Verbose pointer to notation in the statement; editorial sentence in (a) ("This is the substantive use of $r\ge 2$: at $r=1$ the exponent of $n$ is $+1/2$."); display for $\E\sup_{K_n}\langle\xi,\delta\rangle$ in *The event*; display for $\Nl(A_1)$ in *Mass of $A_1$*; three displays (including a 2-line `align*`) in *Mass of $A_2$*; separate paragraph "(b) Add the bounds...".
   - *New:* Statement tightened without changing any hypothesis, constant, or conclusion (keeps `→ 0` in (a) per C5 and all constants per C3). Proof of (a) keeps the exact display of $\rho_n^{2r-2}T_n$ and $4r^2-8r+1\ge 1$ ($r\ge 2$) per C3, dropping only the commentary sentence. *The event* folds Lemma~\ref{pf:lem:width} into the Lemma~\ref{pf:lem:conc} bound inline (using $\Omega_G=\{G_{K_n}\le\alpha_n\}$). *Rays* tightens wording with the same partition $A_1,A_2$. *Mass of $A_1$* introduces $\gamma=\alpha_n/(2\sqrt n\rho_n)$ and writes the integral inline. *Mass of $A_2$* moves the \eqref{pf:eq:vol} + $\bar t^r\le r!e^{\bar t}$ step inline and puts the Chernoff/Gamma-MGF chain into one single-line display, followed by "Adding the bounds on $\Nl(A_1)$ and $\Nl(A_2)$ yields (b)."
   - *Match:* Every inequality, threshold ($n\ge(\kappa\Vb/2)^2$, $n\ge n_L$), event $\Omega_G$ with $\pr(\Omega_G^c)\le 64/(\fl^2n\rho_n^2)$, and final bound is unchanged.

6. **Subsection `pf:sec:shells` intro and Lemma `pf:lem:score` (old ll. 336–348 → new ll. 315–323).**
   - *Old:* One-sentence reminder of $t$ and $\Omega_\zeta(J)$ (already defined in Appendix~\ref{pf:sec:notation}); one display for $\mathrm{Var}(\zeta^\top Q\zeta)$.
   - *New:* Drops the redundant notation reminder and inlines the $\mathrm{Var}(\zeta^\top Q\zeta)$ formula; minor wording tightening on the Hoeffding and $\|t\|_2^2$ steps.
   - *Match:* Exact same statement and proof: $\E\zeta^\top Q\zeta=v\,\mathrm{tr}Q$, $\mathrm{Var}(\zeta^\top Q\zeta)\le\tfrac14\|Q\|_F^2$ via $\mathrm{Var}(\zeta_1^2)=v(1-4v)\le 1/4$ and $2v^2\le 1/4$, Chebyshev for $Q=P_J$, Hoeffding + \eqref{pf:eq:F} summed over $j$, and Chebyshev for $Q=WW^\top$ using $c_{\op}^2=3rc_F^2$ and $h<m/J+1\le 2m/J$.

7. **Lemma `pf:lem:shell` (Shells, old ll. 350–377 → new ll. 325–342).**
   - *Old:* Four unnumbered displays inside the proof ($I_1,I_2$; split of $\langle\zeta,\delta\rangle$; Laplace MGF bound; $\bar I_1$), two subheadings (*The score.*, *The remainder.*), and a 2-sentence post-proof remark ("The score is never averaged over the data...").
   - *New:* Inlines $I_1,I_2$, the split of $\langle\zeta,\delta\rangle$ (noting $(I-P_J)\delta=(I-P_J)S(u-u^*)$), and $\bar I_1$; merges the entire \eqref{pf:eq:vol} + Laplace MGF + $-\log(1-z)\le 2z$ + $\|t\|_2^2$ chain into one single-line display (factored by $V_r(2ay_0)^{r/2}$); removes the two subheadings and the unreferenced post-proof remark.
   - *Match:* Statement unchanged; every step of the proof (Knight's identity, Cauchy–Schwarz in $L^2(\nul)$, $(I-P_J)N=0$, coarse Cauchy–Schwarz, $|\langle t,u^*\rangle|\le\xi$, \eqref{pf:eq:pyth}, \eqref{pf:eq:vol}, Laplace MGF with $4t_j^2/\lambda^2\le 1/2$, $-\log(1-z)\le 2z$, remainder bound via Lemma~\ref{pf:lem:check}(d),(e) and independence, Tonelli, Lemma~\ref{pf:lem:coord}(c), Jensen) is preserved verbatim in math.

8. **Proof of Theorem~\ref{thm:contraction} (`pf:sec:main`, old ll. 380–461 → new ll. 345–404).**
   - *Intro & Constants (old ll. 382–400 → new ll. 347–361):* Tightens the opening sentence and the lead-ins to \eqref{pf:eq:eo}, \eqref{pf:eq:window}, and \eqref{pf:eq:M1}; moves the $n\ell_n^{-1/r}<qx$ chain inline; drops the retyped formula for $C_D$ (already displayed in Lemma~\ref{pf:lem:den}); condenses the constant-dependence sentence after \eqref{pf:eq:M1} while keeping the exact dependence of $C_1'$, $B_2$, $C_D$, $C_f$, $M_1$, and $M$ (per C5). *Match:* All definitions, formulas \eqref{pf:eq:eo}, \eqref{pf:eq:window}, \eqref{pf:eq:M1}, and conditions on $n$ (per C3) are unchanged.
   - *Denominator & Outside the localization set (old ll. 402–411 → new ll. 363–372):* Tightens wording around \eqref{pf:eq:den} and \eqref{pf:eq:out}. *Match:* Identical hypotheses ($n\ge\max\{n_1,n_D,\kappa'^2\}$, $n\ge n_L$, support condition), constants ($5/(4x)$, $64/(\fl^2n\rho_n^2)$), displays \eqref{pf:eq:den} and \eqref{pf:eq:out}, and asymptotic justification for $\le 1/x$.
   - *Shells (old ll. 413–449 → new ll. 374–395):* Inlines $\Omega_o$ and the shell inclusion $\{\Delta_n^2(\delta)>4M_1e_o^2\}\subset\mathcal A_n^c\cup\bigcup_{j\ge0}\mathcal E_{a_j}$; collapses the 2-line `align*` for $\|(I-P_{J_o})Su^*\|_2$ into one display (noting $h^r/\lambda^*\le\{128/(\fl^2M_1)\}^r$); combines the two displays for $\E[\Nl(\mathcal E_a)\ind_\Omega]$ and $d_n^{-1}\E[\Nl(\mathcal E_a)\ind_\Omega]$ into one display; fixes "Dividing the same chain by $n$" to the accurate "multiplying by $\log(2n)/n$". *Match:* Every step, constant ($J_o$, $\Omega_o$, $C_o$, $\Omega$, $\mathcal E_a$, $C_{\rm sh}$), and labeled display (\eqref{pf:eq:Omegao}, \eqref{pf:eq:shellsum}) is identical.
   - *Assembly (old ll. 451–461 → new ll. 397–404):* Merges the second display ($C_\ast/(ne_o^2)\le C\,n^{-1/(2r)}$) directly onto the end of the `align*`, giving the explicit value $C_\ast=(\tfrac{13}4+C_o+C_{\rm sh})/4$ (from $\tfrac54+1+C_o+1+C_{\rm sh}$ divided by $4$ since $x=4ne_o^2$); condenses the threshold and uniformity paragraph while keeping all 10 conditions on $n_0$, the two-sided bound on $x$ from \eqref{pf:eq:eo}, $x\log(2n)\le n/2$, $x\le n$, exact parameter dependencies of $M,C,n_0$, uniformity, and the final reference to Appendix~\ref{pf:sec:reduction}. *Match:* Same chain of inequalities and identical uniformity/threshold claims, slightly more explicit via $C_\ast=(\tfrac{13}4+C_o+C_{\rm sh})/4$.

## 3. Left as is, and why

- **All lemma statements** (except pure inline rewording in `pf:lem:conc` and `pf:lem:local`): fixed by `PAPER_R2_BRIEF.md` Rule 3 and `COORDINATION.md` C3/C5.
- **All 15 `\label`s** in the edited half (`pf:lem:width`, `pf:lem:interp`, `pf:lem:conc`, `pf:lem:local`, `pf:sec:shells`, `pf:lem:score`, `pf:lem:shell`, `pf:sec:main`, `pf:eq:eo`, `pf:eq:window`, `pf:eq:M1`, `pf:eq:den`, `pf:eq:out`, `pf:eq:Omegao`, `pf:eq:shellsum`): fixed by Rule 3.
- **All constants/sets/events listed in Appendix~\ref{pf:sec:notation}** ($C_I$, $n_L$, $\Omega_G$, $\Omega$, $\lambda^*$, $q$, $W$, $C_1'$, $B_2$, $C_f$, $M_1$, $d_n$, $\mathcal A_n$, $J_o$, $\Omega_o$, $\mathcal E_a$, $C_{\rm sh}$, $C_o$, $C_\ast$): kept because the shared notation section (lines 1–105) is fixed.
- **Display of $\rho_n^{2r-2}T_n$ in Lemma~\ref{pf:lem:local}(a)** and the **`C_1'`, `B_2`, `C_D` dependence sentence after \eqref{pf:eq:M1}**: explicitly cited by Theorem 2 (`COORDINATION.md` C3 and C5).
- **Full list of thresholds for $n_0$ and uniformity claims at the end of `pf:sec:main`**: required by Theorem~\ref{thm:contraction} and cited by Lemma~\ref{pf:lem:sup} in Theorem 2's proof.
- **Proof of Lemma~\ref{pf:lem:score}**: already compressed to one paragraph with no redundant steps; only the $\mathrm{Var}(\zeta^\top Q\zeta)$ display was inlined.

## 4. Open checks / caveats for the lead

- **Removed commentary sentences (2):** (i) In Lemma~\ref{pf:lem:local}(a), "This is the substantive use of $r\ge 2$: at $r=1$ the exponent of $n$ is $+1/2$." (Appendix~\ref{pf:sec:outline} and Section~\ref{sec:main-result} still note that localization is where $r\ge 2$ / $k\ge 1$ is needed, and the proof still states "as $4r^2-8r+1\ge 1$ ($r\ge 2$)"). (ii) After Lemma~\ref{pf:lem:shell}, "The score is never averaged over the data: only the nonnegative remainder is. This is why no lower bound on $\sigma_0$ is needed." Neither is cited anywhere in `paper/sections/`, and neither is a proof step; flag for lead in case Felipe wants either editorial remark kept.
- **Explicit $C_\ast$ in Assembly:** Writing $C_\ast=(\tfrac{13}4+C_o+C_{\rm sh})/4$ makes the constant explicit instead of existential ("there are a constant $C_\ast$..."); verified algebraically ($\tfrac54+1+C_o+1+C_{\rm sh}=\tfrac{13}4+C_o+C_{\rm sh}$, divided by $4$ since $x=4ne_o^2$).
- **No mathematical gaps or uncertainties remain.** Every step was checked symbol-by-symbol against `paper_proof.tex` and `paper/sections/appendix_theory.tex`.
