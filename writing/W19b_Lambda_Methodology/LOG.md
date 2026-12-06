# W19b — the methodology states the current treatment of λ

**Writer:** Claude Fable 5.2 (sub-agent). **Date:** 2026-12-06. **Baseline:** commit `9fb362b`, 72 pp.

**Result:** 75 pp. Build with `latexmk` in `paper/` (MiKTeX): 0 errors, 0 undefined references or citations, 0 overfull boxes, 0 LaTeX warnings, 0 BibTeX warnings. **Not committed, not pushed** (the task order overrides the "local commit" line of BRIEF.md).

**Files edited:** `paper/sections/methodology.tex`, `paper/sections/appendix_pmala.tex`, `writing/W18_Joint_Theorem/MISMATCH_LIST.md` (section F appended). `paper/main.pdf` was rebuilt. Nothing else was touched: no theorem statement or proof, no numerical section, no abstract, introduction or discussion sentence.

**Inputs followed:** BRIEF.md with HQ's four rulings; `engineering/LAMBDA_SPEC_FOR_PAPER.md` (`LS`); and the notes relayed by WD during the task:
- open items are labelled "for HQ";
- the E30 row reads "being floored";
- Astra's five points on the joint sampler;
- HQ's refinement of ruling 3 (target firm, proposal options minimal and logged for confirmation);
- the joint exactness checks relabelled as checks of the earlier version;
- the z clamp stated for the individual sampler only;
- a LaTeX comment "prior provisional until selection RESULT.md" at `eq:hyperpriors`.

**Code names,** as in `LS`:
- `H` = `engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R`
- `HP` = `harness_priors.R`, `HR` = `harness_run.R` (same folder as the harness)
- `K` = `engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp`
- `J` = `method/joint/Joint_Sampler_PMALA_Augmented.R`
- `E30` = `engineering/E30_Joint/DESIGN_SPEC.md` (v1.2, appeared during this task; read-only for me)

Line numbers `M:` and `A:` are those of `methodology.tex` and `appendix_pmala.tex` **after** W19b.

---

## 1. Changes

### 1a. `methodology.tex`

| # | Where (after) | Change | Source |
|---|---|---|---|
| 1 | M:23–24 | LaTeX comment above `eq:hyperpriors`: "prior provisional until selection RESULT.md". Not rendered. The prior itself is unchanged. | HQ ruling 1; LS §1.2 |
| 2 | M:78 | "One sweep has five steps: the four block updates and, during the burn-in, an update of the P-MALA step size." | LS §3.1 step 8, §4 item 3; H:126–130, 805; HR:49 |
| 3 | M:85 (step 1) | New sentence: the P-MALA move is followed by exact draws of θ along fixed directions, at the current (λ, σ), with z integrated out. | LS §3.1 step 3, §3.4; H:481–493, 777–778; K:392–420 |
| 4 | M:97–101 (step 3) | The conditional `eq:lambdaupdate` is unchanged. Added: it involves neither z nor σ and is drawn exactly. The interweaving sentence now describes the spline subspace: it holds $P_q\theta$ fixed, moves along $\theta\mapsto P_q\theta+(\lambda/\lambda')(\theta-P_q\theta)$ with $\lambda'\ge\ell_n$, and q cycles through 10, 20, 40. The old text said "rescales the component of θ outside the null space of D". The display is unnumbered, so no equation number moved. | LS §2, §3.2, §3.3, §4 item 4; H:326–356, 400–418, 455–466, 786, 791–797 |
| 5 | M:108 (step 5) | δ is updated during the burn-in and held fixed afterwards; the number of directions is set once at the end of the burn-in. | LS §3.1 step 8, §3.4, §4 items 3 and 5; H:805–808, 817–822 |
| 6 | M:110 | New paragraph before the pointer to Algorithm 1: pilot-fit start; $\lambda^{(0)}=\mu_c\ell_n$; warm-up of H = 200 sweeps with λ held; the draws of λ, the interweaving step, the line draws and the step-size updates start at sweep H + 1. | LS §3.5, §4 items 1 and 2; H:259–273, 707–712, 742, 746–750, 782; HP:28–30; HR:40 |
| 7 | M:112–136 (Algorithm 1) | Rewritten in the if/else form of Algorithm 2. Start at the pilot fit (was $\theta^{(0)}=\by$); warm-up branch; line draws only after the warm-up; λ and the interweaving step only if t > H; δ update only if $H<t\le T_{\mathrm{burn}}$; a new line that sets the number of directions at $t=T_{\mathrm{burn}}$; "warm-up $H\le T_{\mathrm{burn}}$" added to the inputs. | LS §3.1 (sweep order), §4 items 1–3 and 5; H:744–825 |
| 8 | M:178 (§2.5) | "the work per sweep is therefore linear in n" → "the work of a P-MALA move is therefore linear in n"; "adapted toward acceptance 0.5" → "… during the burn-in and held fixed afterwards". | The line draws are not linear in n (open item 1); LS §4 item 3 |
| 9 | M:198–202 (§2.6) | The paragraph after `eq:joint_target` now states: independent penalties, each with the truncated Gamma prior and the same $\ell_n$; the conditionals of $z_j,\lambda_j,\sigma_j$ are the individual ones with $\theta_j$ in place of θ; an unnumbered display of the $\lambda_j$ conditional, with "the ordering adds no factor"; and Theorem 2 holds "when the scales are held fixed; the sampler draws each $\sigma_j$, a case that the theorem does not cover (Section 3.5)". | HQ ruling 3 (target firm); Astra items 1 and 5; LS §1.3; E30 §1 |
| 10 | M:223–227 (steps of the joint sampler) | Step 1: one sentence on the line draws within $B_j$. Step 3: "The exact draw from the truncated Gamma conditional is unchanged"; the interweaving step keeps $\theta_j\in B_j$ and $\lambda_j\ge\ell_n$. Step 5: $\delta_j$ updated during the burn-in and held fixed afterwards. | HQ ruling 3; E30 brief §0; E30 §2 |
| 11 | M:229 | Start at the pilot fits (ordered) and at $\lambda_j^{(0)}=\mu_c\ell_n$; each $\lambda_j$ held during the warm-up; the draws of $\lambda_j$, the interweaving step, the line draws and the step-size updates start afterwards. | HQ ruling 3; LS §4 items 1 and 2; E30 §2 "Start" |
| 12 | M:231–255 (Algorithm 2) | Start at the pilot fits with $\lambda_j\ge\ell_n$; a line-draw step after the P-MALA move and **before** the $z_j$ draw (Astra item 3); $z_j$ drawn alone; $\lambda_j$ drawn only if t > H (the old line drew it in the warm-up); the interweaving line states $\theta_j\in B_j$ and $\lambda_j\ge\ell_n$; $\delta_j$ update only if $H<t\le T_{\mathrm{burn}}$. | Astra item 3; E30 §2 |
| 13 | M:281–286 (§2.7) | $p_j=P_q\theta_j$ (was $QQ^\top\theta_j$ with Q a basis of the null space of D); "Holding $p_j$ and $\lambda_jv_j$ fixed" (was "$p_j$ and $\lambda_jD\theta_j$", which is false when $Dp_j\neq0$); the density is "the density of the individual step along this curve", restricted to $\theta_j(\lambda_j')\in B_j$ and $\lambda_j'\ge\ell_n$. `eq:joint_asis_curve` keeps its label and number. | Astra item 2; LS §4 item 4; E30 §3.3 |

### 1b. `appendix_pmala.tex`

| # | Where (after) | Change | Source |
|---|---|---|---|
| 14 | A:13 (C.1) | Added: the normalizing constant of the truncated prior depends on no parameter; neither z nor σ appears in the λ conditional; the σ conditional has no λ term; in the joint target the same conditionals hold at every level and the $\lambda_j$ are independent given Θ. | LS §2; Astra item 1 |
| 15 | A:15–20 (C.1) | New paragraph "Drawing the penalty": the exact truncated draw. Rejection from $\ell_n$ plus an exponential variable when $\ell_n$ is at least $(a_\lambda-1)^{1/2}/b_\lambda$ above the mode; otherwise inversion of the upper tail on the log scale; a rounding miss is replaced by $\ell_n(1+10^{-12})$. | LS §3.2; H:505–517 |
| 16 | A:33 (C.2) | The norms of the acceptance ratio use the same factor as the noise: $\lVert b\rVert_M^2=\lVert L^\top b\rVert_2^2$. The old sentence said they were evaluated from d and c separately, which is the old kernel and contradicted safeguard (ii). | K:269–288 (`pmala_move_sqrt`); E30 §3.1 |
| 17 | A:58–76 (C.4) | The interweaving step is now the one the sampler runs: spline projection $P_q$, group of transformations, density `eq:asis_density` with coefficient $(a_0+q-k-1)$, rate $b_0n^{-(k+1)}$, the term $\lVert e^\eta Dp+\lambda Dv\rVert_1$ and the range $\eta\ge\log\ell_n$; q cycles through 10, 20, 40 (values above $\lfloor n/4\rfloor$ replaced by it). The null-space form (q = k + 1) is kept as the special case in which the step is an ancillary draw. The equation keeps its label and number; it is set on two lines. | LS §3.3, §4 item 4; H:338–356, 400–418, 455–466, 675, 794 |
| 18 | A:78–83 (C.4, constrained version) | States why the density is the individual one times $\mathbb 1_{B_j}$, with the same coefficient of η; the slice range is written out, $\max\{\log\ell_n,\ \log\lambda-\log\varphi_+\}\le\eta\le\log\lambda-\log\varphi_-$; "$\ell_n$ is the lower bound of the prior" is said in words next to the box bounds $\ell_i$. | Astra item 2; E30 §3.3; J:376–399 |
| 19 | A:93 (C.5, start) | Pilot fit (running median plus residual quantile, moved here from C.7 word for word), $\sigma^{(0)}$ = mean check loss, $z^{(0)}$ from its conditional, $\lambda^{(0)}=\mu_c\ell_n$, $\delta^{(0)}=0.2$. Joint: per-level pilot fits, ordered, $\lambda_j^{(0)}=\mu_c\ell_n$. The old text had $\theta^{(0)}=\by$, $\sigma^{(0)}=1$, $z_i^{(0)}=\sigma^{(0)}$ and the joint start $\by+s_y\{\Phi^{-1}(\tau_j)-\dots\}\mathbf 1$; these now describe the extreme runs only (C.7). | LS §3.5, §4 item 2; H:259–265, 707–712; E30 §2 "Start" |
| 20 | A:95 (C.5, warm-up) | The warm-up step is computed by ADMM (at most 300 iterations) if its relative residuals fall below $10^{-6}$, otherwise by the interior-point method ($\varepsilon=10^{-8}$, at most 200 iterations). During the warm-up z and σ are drawn and λ is **held**; the old text said λ was drawn. | LS §3.5, §4 items 1 and 6; H:266–280, 742, 746–750, 782 |
| 21 | A:97 (C.5, adaptation) | δ is adapted from sweep H + 1 to the end of the burn-in and then held fixed; the diminishing-adaptation and containment caveat is removed here and moved to C.7, where it still applies. | LS §3.1 step 8, §4 item 3; H:126–130, 805–808; HR:49 |
| 22 | A:99–109 (C.5, new paragraph "Line draws", label `app:pmala:linedraws`) | Moved out of safeguard (ii) and completed: the directions; the log density along a direction and its slope changes; why the draws leave the posterior invariant; the cost per direction; 40 directions in the burn-in; the rule $n_{\mathrm{dir}}=\min\{n-k-2,\max(k+2,\lceil1.1\,n\tilde\lambda^{-1/(k+1)}\rceil)\}$ with $\tilde\lambda$ the median of λ over the second half of the post-warm-up burn-in, fixed afterwards; "the only tuning constant that depends on the draws of λ". One sentence for the joint sampler (Astra item 3). | LS §3.4, §4 item 5; H:481–500, 680–690, 777–778, 817–822; K:392–455; HR:50 |
| 23 | A:111–113 (C.5, safeguards) | (i) is stated "In the individual sampler"; the residual floor is $10^{-100}$ (was $10^{-10}$); the stable inverse Gaussian form is stated here. (ii) keeps "not capped" and the square-root factor; the line-draw text moved to its own paragraph. New (v): the burn-in reset of σ above $10\sigma^{(0)}$. The caveat on the clipping now says "the individual sampler targets (9)" and no longer names the joint target. | LS §4 items 6 and 7; H:240–253, 268, 802–803; HQ ruling on the z clamp; E30 §3.6 |
| 24 | A:118 (C.6) | The list of settings of the Section 2 algorithm: "$\sigma^{(0)}=1$" → "the pilot-fit start"; added the interweaving dimensions, the 40 burn-in directions and "during the burn-in". | LS §3.3–3.5 |
| 25 | A:125, 133–135 (Table `tab:pmala_settings`) | The three extreme rows: Version "Sec. 2" → "old$^{d}$"; caption note d: "Old prior and old kernel: the prior Gamma(1, $b_0$) without the restriction to $[\ell_n,\infty)$ and the earlier trend update, both described in Appendix C.7". **No number changed.** | HQ ruling 4; LS §4 item 9 |
| 26 | A:144–160 (C.7) | Retitled "Earlier versions of the sampler used for the reported fits" (label `app:pmala:interior` kept). The subsection used to list the pilot start, the λ hold, the spline interweaving step and two safeguards as differences from the main algorithm; these are now the main algorithm. It now states what is still different. Both versions: untruncated prior and draw, metric coefficient capped at $10^8$ with a Cholesky factor, no line draws, whole-run adaptation (with the Roberts–Rosenthal caveat). Interior and air: $\lambda^{(0)}=m$, the interweaving density with rate $b_0$ and no lower bound. Extreme: start at $\by$, $\sigma^{(0)}=1$, 300 ADMM warm-up iterations with λ drawn, floor $10^{-10}$, standard inverse Gaussian form, no σ reset, null-space interweaving where it is on. Every number of the old subsection is kept (25, 300, 200, 3,000, 0.486, 0.520, 153, 30th, 102, 132). | Needed for consistency with changes 17–23. Facts checked in the archived sources: `engineering/E14_Inner_Rerun/e14_run.R:67–68`; `engineering/E18_Air_Refit/e18_common.R:131–138`; `experiments/extreme_quantiles/packages/Extreme_Individual/source/Individual_Sampler_PMALA_Augmented.R:87–98, 190, 215, 319–369`; `…/Extreme_Joint_Sampler/source/Joint/Joint_Sampler_PMALA_Augmented.R:115–131, 193, 198–205, 327–372` |
| 27 | A:167–169 (C.8) | The joint paragraph is headed "Joint sampler, earlier version" and opens by saying that its checks were run on the earlier joint sampler and do not cover the truncated draw of $\lambda_j$, the lower bound in the constrained interweaving step, or the line draws. **No number changed.** | HQ ruling (joint exactness checks) |

### 1c. Not changed, and why

- **Abstract, introduction, discussion.** Their λ sentences are correct: "priors on the penalty and the likelihood scale", "a truncated Gamma prior satisfies these conditions", "The prior of our model, a Gamma distribution truncated at this lower bound". No edit. Their "cost per sweep is linear in n" sentences are not λ-treatment sentences and go to W20 (open item 1).
- **`theory.tex`, `appendix_theory.tex`.** Read only. Section 3.5 ("at each level, λ has this prior and is updated with the trend … the truncation keeps it at or above $\ell_n$") agrees with the edited Section 2.
- **Prior (M:25–29), `eq:posterior`, `eq:lambdaupdate`, `eq:zupdate`, `eq:sigmaupdate`, Sections 2.2–2.3.** Unchanged; they already match the code (LS §4 "What already matches").
- **Equation, table, figure and section numbers.** All unchanged. Two displays were added unnumbered. One label is new (`app:pmala:linedraws`, which resolves to C.5). C.7 has a new title.

### 1d. New symbols

None clashes with a symbol of `NOTATION_AUDIT.md`. For W20 to vet.

| Symbol | Meaning | Where |
|---|---|---|
| $n_{\mathrm{dir}}$ | number of line-draw directions | A:99–109 |
| $\tilde\lambda$ | burn-in median of λ used by the rule | A:105–109 |
| $a_\lambda,\ b_\lambda$ | shape and rate of the λ conditional | A:16 |
| $s_\lambda$ | rate of the exponential proposal | A:16 |
| $\lambda^\star$ | proposal of the rejection sampler (as $\theta^\star$ for P-MALA) | A:16–19 |

$P_q$ and q already existed in Appendix C.7; they now also appear in Sections 2.4 and 2.7 and in C.4. Q (the null-space basis) is no longer used in Section 2.7 or Appendix C, which removes the audit's "N (Appendix A) = Q (Section 2.7)" double notation.

---

## 2. Re-derivations

All are OK. Notation: $b=b_0n^{-(k+1)}$, $m=n-k-1$, $w_i=1/(\omega_\tau^2\sigma z_i)$, $r_i=y_i-\psi_\tau z_i$.

### D1. The paper's prior is exactly Proposition 2's — OK

- **Paper** (`eq:hyperpriors`): $\mathrm{Gamma}(a_0,\ b_0n^{-(k+1)})$ restricted to $[\ell_n,\infty)$, $\ell_n=\kappa n^{(2k+1)/2}$.
- **Proposition 2** (`appendix_theory.tex:873–879`): $\mathrm{Gamma}(a_0,b_0n^{-r})$ conditioned on $\lambda\ge\ell_n$, $\ell_n=\kappa n^{r-1/2}$, $r=k+1$.
- $r-\tfrac12=k+\tfrac12=(2k+1)/2$, so the two are the same law for all $a_0,b_0,\kappa>0$.
- **Code:** rate $b_0n^{-(k+1)}$ (H:675), lower bound $\kappa n^{k+1/2}$ (H:502, 673), $a_0=b_0=1$, $\kappa=10^{-4}$ (HP:7, 14). For k = 2: $\mathrm{Gamma}(1,n^{-3})$ on $[10^{-4}n^{5/2},\infty)$, as M:29 says.

### D2. Full conditional of λ, with the truncation — OK

The factors of `eq:posterior` that contain λ are

$$\underbrace{\lambda^{m}e^{-\lambda\lVert D\theta\rVert_1}}_{p(\theta\mid\lambda)}\ \times\ \underbrace{\frac{\lambda^{a_0-1}e^{-b\lambda}\,\mathbb 1(\lambda\ge\ell_n)}{\int_{\ell_n}^\infty t^{a_0-1}e^{-bt}\,dt}}_{\text{truncated prior}} .$$

- The denominator is a constant: it depends on $(a_0,b_0,\kappa,n,k)$ only.
- Hence $p(\lambda\mid\theta,z,\sigma,\by)\propto\lambda^{a_0+m-1}\exp\{-\lambda(b+\lVert D\theta\rVert_1)\}\,\mathbb 1(\lambda\ge\ell_n)$, the $\mathrm{Gamma}(a_0+m,\ b+\lVert D\theta\rVert_1)$ law restricted to $[\ell_n,\infty)$. This is `eq:lambdaupdate`.
- It is proper for every θ, because b > 0.
- Neither z nor σ appears, because the penalty is not scaled by σ (H:99; HR:48).
- Code: `rtgamma_lower(a0 + m, b + SD, p4ell)` (H:786).

### D3. The exact truncated draw — OK

Target on $[\ell_n,\infty)$: $g(x)\propto x^{a_\lambda-1}e^{-b_\lambda x}$, with $a_\lambda=a_0+m$, $b_\lambda=b+\lVert D\theta\rVert_1$.

**Rejection branch.**
- Proposal $x=\ell_n+E$, $E\sim\mathrm{Exp}(s_\lambda)$, with density $h(x)\propto e^{-s_\lambda x}$ on $[\ell_n,\infty)$ and $s_\lambda=b_\lambda-(a_\lambda-1)/\ell_n$.
- $g/h\propto x^{a_\lambda-1}e^{-(b_\lambda-s_\lambda)x}=x^{a_\lambda-1}e^{-(a_\lambda-1)x/\ell_n}$.
- Its logarithm has derivative $(a_\lambda-1)(1/x-1/\ell_n)\le0$ on $[\ell_n,\infty)$ when $a_\lambda>1$, so the ratio is largest at $x=\ell_n$.
- Acceptance probability $=\dfrac{(g/h)(x)}{(g/h)(\ell_n)}=\exp\bigl[(a_\lambda-1)\{\log(x/\ell_n)-(x-\ell_n)/\ell_n\}\bigr]\le1$. This is the code's test (H:509) and the paper's display.
- The branch needs $s_\lambda>0$, that is $b_\lambda\ell_n>a_\lambda-1$. The code's condition $b_\lambda\ell_n-(a_\lambda-1)\ge(a_\lambda-1)^{1/2}$ (H:506) implies it and reads $\ell_n\ge\text{mode}+(a_\lambda-1)^{1/2}/b_\lambda$, with mode $(a_\lambda-1)/b_\lambda$. The Gamma standard deviation is $a_\lambda^{1/2}/b_\lambda$, hence "about one standard deviation".

**Inversion branch.** With S the survival function of $\mathrm{Gamma}(a_\lambda,b_\lambda)$ and U uniform, $x=S^{-1}\{U\,S(\ell_n)\}$ has $\mathrm{pr}(x>t)=S(t)/S(\ell_n)$ for $t\ge\ell_n$: the truncated law. The code works with $\log S$ (H:511–512).

**Rounding.** A value below $\ell_n$ is replaced by $\ell_n(1+10^{-12})$ (H:513–514). The code also stops with an error if $\log S(\ell_n)\le-700$ in that case. The paper does not state the stop: the inversion branch is used only when $\ell_n$ is within about one standard deviation of the mode, where $S(\ell_n)$ is not small.

### D4. The interweaving density on its range — OK

Condition on $(z,\sigma)$. The target in $(\lambda,\theta)$ is

$$\pi(\lambda,\theta)\propto\lambda^{a_0+m-1}\exp\Bigl\{-b\lambda-\lambda\lVert D\theta\rVert_1-\tfrac12\sum_iw_i(\theta_i-r_i)^2\Bigr\}\mathbb 1(\lambda\ge\ell_n).$$

**Change of variables.**
- Split $\R^n$ orthogonally: $\theta=p+v$, $p=P_q\theta$ (dimension q), $v=(I-P_q)\theta$ (dimension $n-q$), so $d\theta=dp\,dv$.
- New coordinates $(\eta,p,s)$ with $\eta=\log\lambda$ and $s=\lambda v$; inverse $\lambda=e^\eta$, $v=e^{-\eta}s$.
- Jacobian: $d\lambda\,dv=e^{\eta}\,d\eta\cdot e^{-\eta(n-q)}\,ds$.

**Density in the new coordinates.**

$$\log\pi(\eta,p,s)=(a_0+m-1)\eta+\eta-(n-q)\eta-be^\eta-e^\eta\lVert D(p+e^{-\eta}s)\rVert_1-\tfrac12\sum_iw_i\{p_i+e^{-\eta}s_i-r_i\}^2+\text{const},\qquad\eta\ge\log\ell_n .$$

- Coefficient of η: $a_0+m-1+1-(n-q)=a_0+q-k-1$, because $m=n-k-1$.
- Penalty term: $e^\eta\lVert Dp+e^{-\eta}Ds\rVert_1=\lVert e^\eta Dp+Ds\rVert_1$.

**The move.** It redraws η from its conditional given $(p,s)$, an ordinary Gibbs step in these coordinates.
- With the current values $(\lambda,v)$, $s=\lambda v$, so $p+e^{-\eta}s=p+(\lambda/\lambda')v=\theta(\lambda')$ and $Ds=\lambda Dv$.
- The conditional is

$$\log f(\eta)=(a_0+q-k-1)\eta-b_0n^{-(k+1)}e^\eta-\lVert e^\eta Dp+\lambda Dv\rVert_1-\tfrac12\sum_iw_i\{\theta_i(e^\eta)-r_i\}^2,\qquad\eta\ge\log\ell_n,$$

and $f=0$ below $\log\ell_n$. This is `eq:asis_density`.

**Checks.**
- **Code.** H:343–345 evaluates exactly this, with `b` = $b_0n^{-(k+1)}$ (H:675) and `eta_lo = log(p4ell)` (H:794).
- **Group form.** The orbit $\{(e^t\lambda,\ p+e^{-t}v)\}$ is the set of points with the same $(p,s)$, and $g_t\circ g_{t'}=g_{t+t'}$ because $P_q(p+e^{-t}v)=p$. The Jacobian of $g_t$ is $e^{t}e^{-t(n-q)}$, and Lebesgue measure on t is the Haar measure of $(\R,+)$. The Liu–Sabatti density $\pi(g_t x)\lvert J_t\rvert$ is therefore the f above with $\eta=\log\lambda+t$. The paper cites that construction; the change of variables above is an independent check.
- **Propriety.** As $\eta\to\infty$, $-be^\eta$ dominates and the quadratic term stays bounded. The lower end is cut at $\log\ell_n$.
- **Special case q = k + 1** (the null space of D): $Dp=0$, the penalty term is the constant $\lambda\lVert Dv\rVert_1$, and $\log f=a_0\eta-be^\eta-\tfrac12\sum_iw_i\{\cdot\}^2$ on $\eta\ge\log\ell_n$, the equation the paper had before W19b. Then $\lambda'D\theta(\lambda')=\lambda Dv=\lambda D\theta$, so the standardized differences are held fixed and the step is an ancillary draw. For $q>k+1$ this fails ($\lambda'D\theta(\lambda')=\lambda'Dp+\lambda Dv$). That is why the old sentence of Section 2.7, "Holding $p_j$ and $\lambda_jD\theta_j$ fixed", had to change.
- **Cycle over q.** Each of the three kernels leaves π invariant, so a fixed cycle of them does (H:455–466, 692, 792).
- **Weights.** $w_i,r_i$ use the z drawn just before and the current σ (H:792). Any current z is admissible, because the move conditions on $(z,\sigma)$.

### D5. Joint target: prior of the penalties and the $\lambda_j$ conditional — OK

- **Prior.** `eq:joint_target` is $\mathbb 1_{\mathcal C}(\Theta)\prod_j\pi_j$, and each $\pi_j$ carries its own factor $\lambda_j^{a_0-1}e^{-b\lambda_j}\mathbb 1(\lambda_j\ge\ell_n)$. The prior of $\boldsymbol\lambda$ is thus the product of J copies of the truncated Gamma: independent, same law, same $\ell_n$ (the levels share n).
- **Agreement with Theorem 2.** Integrating $z_j$ out of $\pi_j$ at a fixed $\sigma_j=\sigma_{0j}$ gives $w_j(\theta_j,\lambda_j)$ of `theory.tex:109` times the prior density of $\lambda_j$, up to a constant. The Θ-marginal of `eq:joint_target` at fixed scales is therefore `eq:joint-post` with $G_n$ the truncated Gamma and $G_n^{\otimes}$ its J-fold product, which is Theorem 2's setting. The factor $\lambda_j^m$ is kept and is not renormalized over $\mathcal C$, in both places.
- **Conditional.** As a function of $\lambda_j$, `eq:joint_target` is $\lambda_j^{a_0+m-1}\exp\{-\lambda_j(b+\lVert D\theta_j\rVert_1)\}\mathbb 1(\lambda_j\ge\ell_n)$ times factors free of $\lambda_j$; the indicator of $\mathcal C$ depends on Θ only. So $\lambda_j\mid\Theta,\by\sim\mathrm{Gamma}(a_0+m,\ b+\lVert D\theta_j\rVert_1)$ on $[\ell_n,\infty)$. The joint conditional of $(\lambda_1,\dots,\lambda_J)$ given Θ is the product, so they are independent. No box term and no $\sigma_j$ (Astra item 1; E30 §1).
- **$z_j$ and $\sigma_j$.** The same argument gives `eq:zupdate` and `eq:sigmaupdate` at $\tau_j$ with $\theta_j$.

### D6. Constrained interweaving step in the joint sampler — OK

- Given the other levels, $\mathcal C$ restricts $\theta_j$ to $B_j=[\theta_{j-1},\theta_{j+1}]$ componentwise. The conditional of $(\lambda_j,\theta_j)$ given $(z_j,\sigma_j)$ and the other levels is π of D4 at level j times $\mathbb 1_{B_j}(\theta_j)$.
- In the coordinates $(\eta,p,s)$ of D4 the indicator is $\mathbb 1\{p+e^{-\eta}s\in B_j\}$: a restriction of the range of η, not a new factor. The Jacobian and the coefficient $(a_0+q-k-1)$ are unchanged.
- With $\varphi=\lambda/\lambda'=e^{\log\lambda-\eta}$: $p+\varphi v\in B_j$ iff $\ell_i\le p_i+\varphi v_i\le u_i$ for all i.
  - For $v_i\ne0$ this is an interval with endpoints $(\ell_i-p_i)/v_i$ and $(u_i-p_i)/v_i$ (in that order if $v_i>0$, reversed if $v_i<0$).
  - For $v_i=0$ it is the condition $p_i\in[\ell_i,u_i]$.
  - Intersecting with $(0,\infty)$ gives $[\varphi_-,\varphi_+]$.
- φ decreases in η, so $\log\lambda-\log\varphi_+\le\eta\le\log\lambda-\log\varphi_-$ (`eq:joint_asis_interval`). With the prior's range, $\max\{\log\ell_n,\log\lambda-\log\varphi_+\}\le\eta\le\log\lambda-\log\varphi_-$.
- The current point ($\varphi=1$, $\eta=\log\lambda\ge\log\ell_n$) is in the set, since $\theta_j\in B_j$.
- Matches Astra item 2 and E30 §3.3. The current joint code has the box interval and no lower bound (J:381–386).

### D7. Line draws — OK

- **Target.** With z integrated out, $p(\theta\mid\lambda,\sigma,\by)\propto\exp\{-\sigma^{-1}\sum_i\rho_\tau(y_i-\theta_i)-\lambda\lVert D\theta\rVert_1\}$ (Section 2.3; K:393).
- **Along a line.** With $e=\by-\theta$, $d=D\theta$, $w=Du$: $h(t)=-\sigma^{-1}\sum_i\rho_\tau(e_i-tu_i)-\lambda\sum_j\lvert d_j+tw_j\rvert$. Each term is concave and piecewise linear in t.
- **Slopes.**
  - Term i has slope $u_i\rho_\tau'(e_i-tu_i)/\sigma$, with $\rho_\tau'=\tau$ on the positive side and $\tau-1$ on the negative side. It drops by $\lvert u_i\rvert/\sigma$ at $t=e_i/u_i$.
  - Term j has slope $\pm\lambda\lvert w_j\rvert$ and drops by $2\lambda\lvert w_j\rvert$ at $t=-d_j/w_j$.
  - These are the breakpoints and drops of K:403–406.
- **Propriety.** The slope is $\sum_i c_i\lvert u_i\rvert/\sigma+\lambda\sum_j\lvert w_j\rvert>0$ at $-\infty$ and minus a sum of the same form at $+\infty$, with $c_i\in\{\tau,1-\tau\}$. The conditional is proper for every $u\ne0$, including the null-space directions ($w=0$).
- **Invariance.** The draw leaves $p(\theta\mid\lambda,\sigma,\by)$ invariant for a fixed direction. If $(\theta,z)$ is a draw of the conditional given $(\lambda,\sigma)$, then θ is a draw of its z-marginal, so is θ′ after the line draws, and $z'\sim p(z\mid\theta',\sigma)$ gives $(\theta',z')$ from the joint conditional. Nothing may use the old z between the line draws and the z draw, and nothing does (H:777–780).
- **Joint sampler.** The conditional of $\theta_j$ along the line is the same density times $\mathbb 1\{\theta_j+tu\in B_j\}$, an interval of t that contains 0. It is recomputed from the trend left by the preceding direction (Astra item 3; E30 §3.2).
- **Count rule.** `line_q_rule` (H:498–500): $\min\{n-r-1,\max(k+2,\lceil c\,n\lambda^{-1/r}\rceil)\}$ with $r=k+1$, $c=1.1$ (HR:50). Window: sweeps $w_0+\lfloor(T_{\mathrm{burn}}-w_0)/2\rfloor+1,\dots,T_{\mathrm{burn}}$ with $w_0=H$ (H:818). Set once and fixed, so the target is unaffected; only the kernel depends on the burn-in draws.

### D8. $z_i$ and σ conditionals (stated in the paper, unchanged) — OK

- **$z_i$.** $(e_i-\psi z)^2/(2\omega^2\sigma z)=e_i^2/(2\omega^2\sigma z)-e_i\psi/(\omega^2\sigma)+\psi^2z/(2\omega^2\sigma)$, so $p(z_i\mid\cdot)\propto z_i^{-1/2}\exp\{-\tfrac12(\chi_i/z_i+\tilde\psi z_i)\}$ with $\chi_i=e_i^2/(\omega^2\sigma)$ and $\tilde\psi=(\psi^2/\omega^2+2)/\sigma$.
  - $\psi^2/\omega^2=(1-2\tau)^2/\{2\tau(1-\tau)\}$ and $(1-2\tau)^2+4\tau(1-\tau)=1$, so $\tilde\psi=1/\{2\tau(1-\tau)\sigma\}$.
  - $1/z_i$ is inverse Gaussian with mean $(\tilde\psi/\chi_i)^{1/2}=1/\{\tau(1-\tau)\lvert e_i\rvert\}$ and shape $\tilde\psi$: `eq:zupdate`.
- **σ.** Powers $\sigma^{-n/2}\cdot\sigma^{-n}\cdot\sigma^{-a_\sigma-1}$; exponent $-\sigma^{-1}[b_\sigma+\sum_i\{z_i+(y_i-\theta_i-\psi z_i)^2/(2\omega^2z_i)\}]$. This is $\mathrm{IG}(a_\sigma+3n/2,\ \cdot)$: `eq:sigmaupdate`. There is no λ term, because the penalty is not scaled by σ (H:283–287 with `lambda_SD = 0`, `m = 0`).

---

## 3. Code versus theorems

Reported, not smoothed over.

1. **Random scale.** Both samplers draw σ (IG(0.1, 0.1)); Theorems 1 and 2 fix $\sigma_0$ and $\sigma_{0j}$. This is the accepted gap; Section 3.5 states it, and Section 2.6 now repeats it for the joint sampler (change 9).
2. **Joint sampler not yet the one described.** The joint code that produced the paper's joint numbers (`J`) has an untruncated Gamma prior per level and no lower bound, so its target does not satisfy the support condition of Theorem 2. The paper describes the sampler E30 is building. Until E30 is validated, Sections 2.6–2.7 have no validated code behind them, and the sentence of Section 3.5, "Theorems 1 and 2 cover the penalty as the samplers of Section 2 treat it", is true of the joint sampler only as described. MISMATCH_LIST section F, row 1.
3. **Clipping of the latent draws (individual sampler).** The code restricts each $z_i$ to $[10^{-8},10^4]$ and floors $\lvert y_i-\theta_i\rvert$ at $10^{-100}$ (H:249–251), so the individual sampler targets `eq:posterior` up to that clipping. The paper says so (safeguard (i) and its caveat). Engineering reports that the clamp binds about $5\times10^{-8}$ per draw, with no material effect (relayed by WD). The theorems are about the exact posterior. By HQ's ruling the clamp is not attributed to the joint sampler: E30 has no lower clamp and an overflow guard (E30 §3.6).
4. **The prior is provisional** (Section 4 below). Theorems 1–2 cover the sampler's target only for a prior that satisfies (Λ0), (Λ1) and the support condition. The current choice does, by Proposition 2.
5. **The theorems are about the posterior, not the chain.** The burn-in devices are not part of the target: the warm-up step, the λ hold, the σ reset, the adaptation of δ, and the choice of $n_{\mathrm{dir}}$ from burn-in draws. The retained sweeps apply a fixed sequence of kernels (period 3 through the q cycle). No statement in the paper links mixing or Monte Carlo error to the theorems.
6. **No reported fit uses the algorithm of Section 2.** Every number in Section 4 comes from an earlier version (old prior; capped metric, no line draws, whole-run adaptation; the extreme runs also have the start at $\by$). Appendix C.6–C.7 now say so row by row. MISMATCH_LIST section F, rows 2 and 4.
7. **Reported exactness checks are of the earlier versions.** Appendix C.8 reports no check of the truncated draw, the interweaving step with the lower bound, the line draws or the square-root metric. MISMATCH_LIST section F, row 6.
8. **Sample size and levels.** Theorem 2 is asymptotic for fixed levels; the joint runs are at n = 500 with spacing 0.01. Already in the W18 list, section A; nothing new.

---

## 4. Provisional choice (flag)

- The paper's prior, $\mathrm{Gamma}(1,n^{-3})$ on $[10^{-4}n^{5/2},\infty)$, is the **current** choice. It stays **provisional until the selection `RESULT.md`** (LS §1.2).
- The paper has no text about the other candidates and no arm label. The only trace is the non-rendered comment at M:23–24.
- **If another candidate is selected,** LS §3.6 lists what changes in the λ block and in the prior term of the interweaving density. In the paper that would touch:
  - `eq:hyperpriors` and M:29;
  - `eq:posterior`, `eq:lambdaupdate` and the display of the $\lambda_j$ conditional (M:200);
  - Appendix C.1 ("Drawing the penalty");
  - the first two terms and the range of `eq:asis_density`, and the constrained range;
  - $\lambda^{(0)}$ and the settings sentence of C.6;
  - Section 3.2's example and Proposition 2.
- **Theorem coverage would need a new check by Theory:** a candidate without the support condition is outside Theorems 1–2 as stated. That decision is Felipe's.
- $\kappa=10^{-4}$ is ruled, not open (LS §1.2).

---

## 5. Joint sampler: items to confirm against E30

HQ's refinement of ruling 3: the target description is firm; the proposal options are kept to a minimum in the paper and logged here.

**To confirm against E30's joint spec after `JOINT_RESULT.md`** (E30 may drop a piece that cannot be made exact under the box, and the paper then follows the code):

| Item | Where the paper says it | E30 design v1.2 today |
|---|---|---|
| Uncapped square-root metric in the box move | A:25 ("used without a cap"), A:111 safeguard (ii) (general statement; no joint-specific sentence) | §3.1: planned |
| Line draws within $B_j$, before $z_j$ | M:223 (one sentence), Algorithm 2 (one line), M:229, A:109 (one sentence) | §3.2: planned |
| $\delta_j$ held fixed after the burn-in | M:227, Algorithm 2, A:97 | §2 block 5: planned |
| Number of directions per level, from the draws of $\lambda_j$ | **Not stated** for the joint sampler (Algorithm 2 has no such line) | §2 block 6: per level |
| Pilot-fit start, $\lambda_j^{(0)}=\mu_c\ell_n$, $\lambda_j$ held in the warm-up | M:229, Algorithm 2, A:93–95 | §2 "Start": planned |
| Interweaving on the spline cycle q = 10, 20, 40 | M:281–286, A:78–83 | §3.3: planned |

**Joint safeguards: to confirm against E30's `JOINT_LAMBDA_SPEC`.**
- The paper states for the joint sampler only the box check after every update (A:111) and the handling of an empty interval or a non-finite density in the constrained interweaving step (A:83).
- The z clamp is stated for the individual sampler only.
- Not described, and to be added or not once the spec exists: the overflow guard on $z_j$, the rounding guard of the boxed line draws, and the hard check $\lambda_j\ge\ell_n$ (E30 §2, §3.2, §3.6).
- Safeguard (v), the burn-in reset of σ, is worded for both samplers (E30 §2 block 4 has it).

---

## 6. MISMATCH_LIST rows added

`writing/W18_Joint_Theorem/MISMATCH_LIST.md`, new section F, six rows:

1. **Joint sampler code being floored (E30); joint runs to be redone with it** (ruling 3).
2. **Settings table, extreme rows relabelled** "old prior, old kernel"; no number changed (ruling 4).
3. `simulations.tex:19`: the sentence "run with three updates, stated in Appendix C.7 …" now describes features of the main algorithm and omits the differences that remain.
4. No reported fit uses the algorithm of Section 2 as now stated (the kernel, beyond the old prior that the W17 list records).
5. "Cost per sweep linear in n" (`abstract.tex:2`, `introduction.tex:23`, `discussion.tex:6`) and the timings of `scalability.tex`, against the line draws.
6. Appendix C.8: no reported check of the new pieces; the joint paragraph relabelled as the earlier version.

---

## 7. Open items

### For HQ

1. **Cost claim.** With the line draws a sweep costs $n_{\mathrm{dir}}\times O(n\log n)$ on top of the linear part, with $n_{\mathrm{dir}}\le\lceil1.1\,\kappa^{-1/(k+1)}n^{1/(2k+2)}\rceil$ (about $24\,n^{1/6}$ at k = 2), and the directions need one dense eigendecomposition of $D^\top D$ per (n, k) (H:485–493).
   - Section 2.5 now claims linearity for the P-MALA move only, and Appendix C.5 states the cost of a direction.
   - The summary sentences in the abstract, the introduction and the discussion still say the sweep is linear, and `scalability.tex` timed sweeps without line draws. Not edited (W20, or a new timing).
2. **`simulations.tex:19`** is out of step with Appendix C.7 (MISMATCH row 3). W20.
3. **Appendix C.7 was restructured and retitled.** This was needed because its list of differences had become the main algorithm. Every number is kept. Please confirm the new title, "Earlier versions of the sampler used for the reported fits", and the new paragraph on the extreme runs, which carries the old start and warm-up text.
4. **Exactness checks of the current sampler are not in the paper** (truncated draw, interweaving step with the lower bound, line draws, square-root metric). If ED supplies the harness test results, and E30 its gates, Appendix C.8 can report them.
5. **Line draws: the paper gives no reason for them.** I did not invent one. Two sentences are my own reading and can be cut:
   - A:109, the heuristic that $n\tilde\lambda^{-1/(k+1)}$ is the order of the number of windows the posterior averages over. It reuses the remark after Theorem 1 and the code comment "K(λ) = n λ^(−1/r)" (H:495).
   - A:95, "From a start that is rough in $D\theta$, such as the pilot fit, …". The old sentence gave this reason for a start at $\by$; I kept it for the pilot fit. ED can confirm that this is still why the warm-up exists.
6. **Run length and number of chains** of the Section 2 algorithm (30,000 sweeps, 10,000 burn-in, 4 chains; LS §3.1) are not stated in the paper. The four multiples $\mu_c$ imply four chains. To settle when the refits land.
7. **Section 5 above:** the joint proposal options and safeguards to confirm with E30. One decision is needed: whether the paper should say that each level has its own number of directions.
8. **Notation for W20:** the new symbols of 1d. In A:83, $\ell_n$ now stands next to the box bounds $\ell_i$ (the open clash 2a.1 of the audit); it is disambiguated in words, not renamed.
9. **Small implementation details left out of the paper:** the error stop of the truncated draw when $\log S(\ell_n)\le-700$ (never reachable in the inversion branch; D3); the clamp of the start to $1.01\ell_n$ (H:728; never binds with the $\mu_c$ used); the deduplication of the q grid for small n.
10. **Page count:** 72 → 75. About one page in Section 2 (two longer algorithms, the start and warm-up paragraph, the display of the $\lambda_j$ conditional) and two in Appendix C (the truncated draw, the interweaving derivation, the line draws, the paragraph on the extreme runs).

### For Felipe (publication, or anything that would change a theorem statement)

1. **The prior is provisional** until the selection `RESULT.md` (Section 4). If the selected prior has no support condition, Theorems 1–2 do not cover the sampler's target, and Sections 2.1, 3.2 and 3.5 would have to change with it.
2. **Section 3.5's sentence** "Theorems 1 and 2 cover the penalty as the samplers of Section 2 treat it" holds for the joint sampler once E30's sampler is validated. No edit was made to `theory.tex`.

---

## 8. Checks

- **Build:** `latexmk` in `paper/`, 75 pages; `main.log` has no error, no undefined reference or citation, no overfull box and no LaTeX warning; `main.blg` has no warning.
- **Numbers:** a token-by-token comparison of the numbers in the two edited files against `9fb362b` shows no number removed. Added numbers are those of the code: 200, 40, 20, 1.1, $10^{-100}$, $10^{-12}$, $10^8$, $10^{-6}$. The settings table differs only in the three Version cells and caption note d.
- **Labels:** every label of the baseline still exists; one is new (`app:pmala:linedraws`). No equation, table, figure or section number moved.
- **Rendering:** pages 7–12 (Sections 2.4–2.7, both algorithms) and 61–69 (Appendix C) were read in the PDF.
- **No R or Python was run.** Code was read only. No bulk script touched the paper; every change was a targeted edit.
- **Other changes in the working tree are not mine:** `engineering/E30_Joint/DESIGN_SPEC.md` and `engineering/E30_Joint/sampler/` changed during the task (the E30 build).
