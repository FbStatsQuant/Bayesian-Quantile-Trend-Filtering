# W17 correctness review of Appendix A (proof of the new Theorem 1)

Reviewer: Fable 5.2 (review sub-agent), 2026-12-06. Paper state reviewed: local commit `1fef7e3`.
Files compared: `paper/sections/appendix_theory.tex` against `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` (`f2be79b`),
`paper/sections/theory.tex` against `theory/T21_Natural_Prior/PHASE_A_FINAL.tex` (Theorem I) and
`theory/T31_Joint_Random_Lambda/FEASIBILITY.md` (c).

## Result

- **No step fails and no result is unsupported. There are no GAPs.**
- **Helper A's ten lemma proofs are sound.** Every step was recomputed by hand, not only compared with W16.
- Four small imprecisions were fixed in `appendix_theory.tex`. No statement changed. `theory.tex` was not edited.
- Counts: **error-fixed 0, imprecise-fixed 4, GAP 0, ok 31** (rows of the table below).
- Build: `latexmk -pdf -interaction=nonstopmode main.tex` in `paper/`: **59 pages**, no errors, no undefined references or
  citations, no multiply defined labels, no overfull boxes. One warning remains, "`!h' float specifier changed to
  `!ht'", from the algorithm float of Section 2 (not a W17 file of this pass). `latexmk -c` was run afterwards.

## What "re-derived" means here

For each proof I recomputed every displayed equality and inequality, every exponent, every constant and what it
depends on, and checked each hypothesis of each lemma at the place where the lemma is used. I also checked that each
`\ref` and `\eqref` points at the result that the sentence needs, and that each citation is to the result named.
No software was used (no R, no Python).

## Table

Line numbers are those of `paper/sections/appendix_theory.tex` after this pass (the four edits did not change the line
count). Class: **error-fixed**, **imprecise-fixed**, **GAP**, **ok**.

| # | Item | Location | Issue | Class | Fix applied |
|---|---|---|---|---|---|
| 1 | Small ball, eigenvalue step | Lemma `pf:lem:sb`, proof, l.178 | $b_{\rm ev}$ was used ("$\mu_1\le\tilde b\le b_{\rm ev}$") one sentence before it was defined, and the chain from $(q-J)\mu_q$ to $b_{\rm ev}q^{-2r}$ skipped the two bounds $q-J\ge q/2$ and $J\ge q/3$ that give the constant. The conclusion "for every $q\ge1$" was not stated, although the next paragraph uses it. | imprecise-fixed | $b_{\rm ev}$ is defined first; the chain is written as $(q/2)\mu_q\le(q-J)\mu_q\le\sum_{i>J}\mu_i\le\tilde bJ^{-(2r-1)}\le\tilde b(q/3)^{-(2r-1)}$; one closing sentence states $\mu_q\le b_{\rm ev}q^{-2r}$ for every $q\ge1$. Same mathematics as W16 l.853-861. |
| 2 | Gram matrix $\mathbf G_w$ | text before Lemma `pf:lem:smooth`, l.204 | "For $w\ge r$" without saying that $w$ is an integer (the sum runs over $l=0,\dots,w-1$). W16 l.352 says "integer". | imprecise-fixed | "For integers $w\ge r$". |
| 3 | Check loss, part (d) | Lemma `pf:lem:check`, proof, l.122 | "…for $|s|\le L$, with the sign of $s$" did not say what has the sign of $s$, and the integration that gives $\tfrac12\underline f t^2\le m_i(t)\le\tfrac12\bar f t^2$ was not mentioned. | imprecise-fixed | "and $F_i(s)-\tau$ has the sign of $s$; integrating from $0$ to $t$ gives the two bounds for $|t|\le L$." Same as W16 l.786. |
| 4 | Concentration, variance step | Lemma `pf:lem:conc`, proof, l.345 | The display $G_K-G_K^{(i)}\le|\widehat{\mathcal L}(\hat\delta)-\widehat{\mathcal L}^{(i)}(\hat\delta)|$ dropped the step of W16 (l.1082-1084) that justifies it: $G_K^{(i)}$ is a supremum, so it is at least its value at $\hat\delta$. | imprecise-fixed | One clause before the display: "Since $G_K=|\widehat{\mathcal L}(\hat\delta)-\mathcal L(\hat\delta)|$, $G_K^{(i)}\ge|\widehat{\mathcal L}^{(i)}(\hat\delta)-\mathcal L(\hat\delta)|$ and $\mathcal L$ does not involve the data,". |
| 5 | Coordinates | Lemma `pf:lem:coord`, l.70-103 (helper A) | None. Pascal's rule applied $r$ times, the inverse map, the cancellation of the Jacobian and of $(2/\lambda)^m$, the uniform bound `pf:eq:uniform-proper`, Pythagoras and the volume identity all recomputed. | ok | none |
| 6 | Check loss, parts (a), (b), (c), (e) | Lemma `pf:lem:check`, l.107-125 (helper A) | None. The three cases for $t>0$ and for $t<0$, the two integral representations of $R_i$ and $R_i^2$, and $\tfrac23\bar f|t|^3\le\tfrac12\underline f t^2$ for $|t|\le3\underline f/(4\bar f)$ recomputed. | ok | none |
| 7 | Spline approximation | Lemma `pf:lem:F`, l.147-162 (helper A) | None. The three cases cover every $j$ and do not overlap ($J'\ge1$); supports, the bound $\prod_{v\ne l}|x-v|\le(r-1)!$, the entry bounds and the Schur test recomputed. | ok | none |
| 8 | Small ball, rest of the proof | Lemma `pf:lem:sb`, l.169-181 (helper A) | None beyond item 1. Scale mixture, Markov, Eckart–Young, tail $\le\varrho^2/8$, head $\le\varrho^2/2$, $0.48$, $\beta_r$, and the bound on $K_\varrho$ recomputed. | ok | none |
| 9 | Quadratic shift | Lemma `pf:lem:qshift`, l.183-202 (helper A) | None. AM–GM step, $f_j(0)h_j^2$, the shift by $te_{j'}$, concavity of $\Lambda$, the three-slope inequality, the integral $(1-e^{-(2+K)})/(2+K)$ recomputed. | ok | none |
| 10 | $g_r\in(0,1]$ and smoothed truth | l.204-216 (helper A) | None beyond item 2. Riemann-sum bound, reproduction of polynomials, $\|K^{(j)}\|_2$, $\|K^{(j)}\|_1$, support and size of $d_j$ recomputed. | ok | none |
| 11 | Width | Lemma `pf:lem:width`, l.316-323 (helper A) | None. $\sqrt2\,h^{r-1/2}\le2^rn^{r-1/2}J^{-(r-1/2)}$ recomputed. | ok | none |
| 12 | Interpolation | Lemma `pf:lem:interp`, l.325-333 (helper A) | None. The cases $T\le a$; $T>a$, $nx^*\ge r$; $T>a$, $nx^*<r$ recomputed; they also cover $a=0$. | ok | none |
| 13 | Concentration, rest | Lemma `pf:lem:conc`, l.335-350 (helper A) | None beyond item 4. Symmetrization and contraction give the factor 4; Efron–Stein in the one-sided form. | ok | none |
| 14 | Score events | Lemma `pf:lem:score`, l.418-428 (helper A) | None. $\mathrm{Var}(\zeta_1^2)=v(1-4v)$, the three Chebyshev/Hoeffding bounds and $c_{\rm op}^2=3rc_F^2$ recomputed. | ok | none |
| 15 | Bias functional | Lemma `pf:lem:bias`, l.224-242 (helper B) | None. $r\le w\le m$ from $r^r\le\lambda\le(n/2)^r$, $n\ge2r+2$; exponent $(r-\tfrac12)(2-\tfrac1r)-(2r-1)=-(2r-1)/(2r)$. | ok | none |
| 16 | Evidence from prior mass | Lemma `pf:lem:jc`, l.247-264 (helper B) | None. Stated at scale 1; it is W16's lemma at $\sigma_0=1$. Jensen, Fubini with the bound $\sqrt{C_2nx}$, variance, Chebyshev recomputed. | ok | none |
| 17 | Denominator | Lemma `pf:lem:den`, l.272-309 (helper B) | None. $\|\delta\|_2^2\le\tfrac54x$, $\delta_A\le n^{r-2}$, the bound on $K$, $n(2/(\lambda\varepsilon))^{2/(2r-1)}\le qx$, and $C_D=\tfrac54C_1+\tfrac32+C_{\rm sb}(1+q)$ recomputed. | ok | none |
| 18 | Uniform localization | Lemma `pf:lem:local`, l.358-408 (helper B) | None. Exponent $-(4r^2-8r+1)/(2(2r+1))$, $J_n\asymp n^{2/(2r+1)}$, the event, the rays, the masses of $A_1$ and $A_2$, and the Gamma moment generating function recomputed. | ok | none |
| 19 | Balls and shells | Lemma `pf:lem:shell`, l.430-467 (helper B) | None. Score decomposition, Laplace moment generating function, $-\log(1-z)\le2z$ on $[0,\tfrac12]$, Cauchy–Schwarz and Jensen recomputed. | ok | none |
| 20 | Mixture step and Jacobian (priority 2) | Appendix A.4, l.129-139 (lead) | None. With $d\theta=j\,dc\,du$, $\nu_\lambda$ has density $j^{-1}(\lambda/2)^me^{-\lambda\|D\theta\|_1}$, so $N_\lambda(B)=j^{-1}2^{-m}e^{\sum_i\rho_\tau(Z_i)}\int_B\lambda^me^{-\sum_i\rho_\tau(y_i-\theta_i)-\lambda\|D\theta\|_1}d\theta$. The factor named in the text is the right one, in the right direction. | ok | none |
| 21 | Properness | Appendix A.4, l.135-139; `theory.tex` l.28 | None. The factor $(\lambda/2)^m$ is kept inside $\nu_\lambda$; the bound `pf:eq:uniform-proper` is uniform in $\lambda$; the statement is "every $n>k+1$ and every data-free probability distribution on $(0,\infty)$", as FEASIBILITY (c) requires; the text says why the bound without the factor is not enough. | ok | none |
| 22 | Measurability | Appendix A.4, l.139 | None. | ok | none |
| 23 | Reduction to $\sigma_0=1$ | Appendix A.2, l.57-59 (lead) | None. $\lambda^md\theta=\sigma_0^{\,r}\lambda'^md\theta'$; the conditions transfer with $(\sigma_0\kappa,\sigma_0\kappa',B_1,n_1)$; the margins become $(L/\sigma_0,\sigma_0\underline f,\sigma_0\bar f)$; $\Delta_n^2(\sigma_0v)\le\max\{\sigma_0,\sigma_0^2\}\Delta_n^2(v)$. | ok | none |
| 24 | Head and outline | l.25-54 (lead) | None. The two "where the rate comes from" computations give $\varepsilon_n^2=n^{-(2r-1)/(2r)}$. | ok | none |
| 25 | Main proof: constants | A.10, l.476-492 (lead) | None. `pf:eq:eo`, $B_2$, $\lambda_0<\ell_n$, the four terms of $M_1$ and the dependence list recomputed. | ok | none |
| 26 | Main proof: denominator, outside, shells, assembly | A.10, l.494-555 (lead) | None. $J_o\ge(\underline f^2/256)M_1x$, $\|(I-P_{J_o})Su^*\|_2\le\sqrt x$, $4\beta_{J_o}\le x$, the factor $(8a)^{r/2}$, the geometric ratio $\le\tfrac12$, and the five terms of the assembly recomputed. | ok | none |
| 27 | Main proof: sample-size thresholds (rewritten by the lead) | A.10, l.557 | None. Each threshold can be chosen from $4\kappa'^{-1/r}n^{1/(2r)}\le x\le4C_1'n^{1/(2r)}$, so none depends on the truth; $x\log(2n)\le n/2$ gives $x\le n$; the list covers every "for all sufficiently large $n$" of the proof. | ok | none |
| 28 | Truncated Gamma prior | Proposition `pf:prop:exprior`, l.564-580 (lead) | None. $c_1$ recomputed; the exact mass $1-\exp\{-(\kappa'-\kappa)n^{-1/2}\}$ at $a_0=b_0=1$ is right. | ok | none |
| 29 | Dropped result: W16 Proposition "Prior mass" | inside `pf:lem:den`, l.290-294 | Inlined steps complete: $\delta_A\le n^{r-2}$ from Pascal's rule, the hypothesis $\delta_A\le\lambda\varrho/2$, $K\le1$, $n_D\ge r+2$. The center $u^\circ$ comes from Lemma `pf:lem:bias`(a), so nothing else of that proposition is needed. | ok | none |
| 30 | Dropped result: W16 Lemma "Fixed-penalty denominator" | inside `pf:lem:jc`, l.255-263 | Inlined steps complete: Jensen, the integrability bound for Fubini, independence of the $\bar\ell_i$, the variance bound, Chebyshev. | ok | none |
| 31 | Dropped result: W16 Proposition "Fixed-penalty localization" | inside `pf:lem:local`, l.373-405 | Inlined steps complete: part (a), the event $\Omega_G$, the rays, the masses of $A_1$ and $A_2$. Part (b) of the dropped proposition (division by the fixed-penalty denominator) is not on the path. | ok | none |
| 32 | Dropped result: W16 Proposition "Fixed-penalty shells" | inside `pf:lem:shell`, l.446-466 | Inlined steps complete: Cauchy–Schwarz split, Laplace moment generating function, remainder bound. | ok | none |
| 33 | `thm:contraction` against the appendix and against Theorem I | `theory.tex` l.52-78; `PHASE_A_FINAL.tex` l.162-234 | None. Same conditions, same rate $n^{-1+1/(2r)}$, same tail $n^{-1/(2r)}$. The paper states the theorem for the model's own $\lambda$; by the reduction this is Theorem I applied to the law of $\sigma_0\lambda$, with $M$ multiplied by $\max\{\sigma_0,\sigma_0^2\}$. The dependence of $M$, $C$ on $(k,L,\underline f,\bar f,\bar V,\sigma_0,\kappa,\kappa',B_1)$ and of $n_0$ on $n_1$ matches. | ok | none |
| 34 | Cross-references and citations | whole appendix | None. 44 distinct `\ref`/`\eqref` targets, all defined, each pointing at the result the sentence uses; every label of the appendix is referenced; 10 citation keys, all in `references.bib`, with the right lemma or theorem numbers (Ghosal et al. Lemma 8.1; van der Vaart and Wellner Lemma 2.3.6; Ledoux and Talagrand Theorem 4.12; Boucheron et al. Theorem 3.1). | ok | none |
| 35 | Wording rules | `appendix_theory.tex`, `theory.tex` | None. Fixed $\sigma_0$ only; "support condition" throughout; no "hard floor", "soft floor", "P2", "oracle", "unit-scale" or repository path in the rendered text. | ok | none |

Count: rows 1 to 4 imprecise-fixed (4); rows 5 to 35 ok (31); error-fixed 0; GAP 0.

## Verdict per result

| Result | Drafted by | Verdict |
|---|---|---|
| Lemma coordinates (`pf:lem:coord`) | helper A | correct, no change |
| Lemma check loss (`pf:lem:check`) | helper A | correct; one wording fix in (d) (row 3) |
| Lemma spline approximation (`pf:lem:F`) | helper A | correct, no change |
| Lemma small ball (`pf:lem:sb`) | helper A | correct; order and one chain made explicit (row 1) |
| Lemma quadratic shift (`pf:lem:qshift`) | helper A | correct, no change |
| Lemma smoothed truth (`pf:lem:smooth`), with $g_r\in(0,1]$ | helper A | correct; "integers" added (row 2) |
| Lemma bias functional (`pf:lem:bias`) | helper B | correct, no change |
| Lemma evidence from prior mass (`pf:lem:jc`) | helper B | correct, no change |
| Lemma denominator (`pf:lem:den`) | helper B | correct, no change |
| Lemma width (`pf:lem:width`) | helper A | correct, no change |
| Lemma interpolation (`pf:lem:interp`) | helper A | correct, no change |
| Lemma concentration (`pf:lem:conc`) | helper A | correct; one dropped step restored (row 4) |
| Lemma uniform localization (`pf:lem:local`) | helper B | correct, no change |
| Lemma score events (`pf:lem:score`) | helper A | correct, no change |
| Lemma balls and shells (`pf:lem:shell`) | helper B | correct, no change |
| Proposition truncated Gamma prior (`pf:prop:exprior`) | lead | correct, no change |
| Proof of Theorem 1 (A.10), with the thresholds | lead | correct, no change |
| Reduction to $\sigma_0=1$ (A.2) | lead | correct, no change |
| Mixture step, properness, measurability (A.4) | lead | correct, no change; the Jacobian factor is now in the right direction |

## GAPs for HQ

None.

## Notes for HQ (nothing here is a defect; nothing was changed for these)

1. **Inert terms in $A_0$.** $A_0=\max\{r,2,c_{\rm op}^{1/r},q\}$ (l.484) is copied from W16. The paper's proof uses only
   $A_0\ge q$. The other three terms come from the general theorem of the source and do no harm (they can only enlarge
   $M_1$). I left the definition as in W16.
2. **Event of `pf:eq:out`.** The display is stated "on $\Omega_E\cap\Omega_G$", as in W16. It holds on $\Omega_G$ alone,
   because $d_n$ is deterministic. Stating the larger intersection is correct and is what the assembly uses.
3. **Page range.** After this pass Appendix A is pages 27 to 43 and Appendix B starts on page 44; the total is still 59.
   `LOG.md` records Appendix A as pages 27 to 42. I did not determine whether the extra page comes from the three
   added lines of this pass or from item 4.
4. **Other uncommitted edits in the working tree.** `paper/sections/methodology.tex` and
   `paper/sections/appendix_pmala.tex` carry uncommitted changes that are not mine (sampler initialization, the
   metric cap, an extra line in Algorithm 1). I did not touch them. They are in the PDF that this build produced.
5. **Build side effects.** `paper/main.pdf` (tracked) was rebuilt. `latexmk -c` removed `paper/main.bbl`, as
   `latexmkrc` tells it to (`$clean_ext`); that file was not tracked.
6. Nothing was committed or pushed.
