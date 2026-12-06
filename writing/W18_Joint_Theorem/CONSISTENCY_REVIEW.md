# W18 consistency review: the whole paper after Theorem J (paper Theorem 2)

Reviewer: Fable 5.2 (independent whole-paper consistency reviewer; drafted nothing in the paper), 2026-12-06.

- **Read in full:** `paper/main.tex` and all 15 files of `paper/sections/`, first at 807dcb0, then again for
  `theory.tex` and `appendix_theory.tex` after the correctness pass (d968d9e) and after WD's ruling commit
  (f39bf9a). Everything below is stated against f39bf9a.
- **Edited:** `introduction.tex`, `methodology.tex`, `appendix_assumptions.tex`, `discussion.tex` (5 targeted
  edits, listed below), `MISMATCH_LIST.md` (5 new rows, section E), and this file.
- **Not edited:** `theory.tex`, `appendix_theory.tex` (proposals only, in the last section), every numerical
  section and its appendix, `appendix_pmala.tex`, `abstract.tex`, `main.tex`.
- **Build:** a copy of `paper/` in my scratch directory, `latexmk -pdf`, with my edits on top of f39bf9a:
  69 pages, 0 errors, 0 undefined references or citations, 0 multiply defined labels, 0 overfull or underfull
  boxes. The one warning (`!h` changed to `!ht`) is the algorithm float of Section 2 and predates W18.
  Nothing was built in `paper/`.
- **Not done:** no commit, no push, no R or Python compute. One disclosure: I ran a short Python
  text-substitution script once, on this review file only, to update its line numbers after f39bf9a. It
  touched no paper file and computed nothing.

## Result

- **Applied: 5.** **Proposed for `theory.tex` / `appendix_theory.tex`: 10** (4 substantive, 6 optional style).
  **Left, with reason: 14.**
- **No error remains in the files I own.** No sentence says the paper has no joint result. No sentence claims
  a result for a random $\sigma$. No "hard/soft floor", no "P2", no repo path or internal label in the rendered text.
- Two things I found independently in `theory.tex` were already fixed by the correctness pass, so I do not
  count them: the $c_1$ collision (F3, F8) and "one more requirement" against the appendix's two (F3).
- Line numbers: all files at f39bf9a plus my edits. Every proposal quotes its text, so it can be found by search.

## Findings by category

Severity: **error** (a false or contradictory statement), **inconsistency** (two places disagree, or one
symbol or word has two meanings), **style**.

### 1. Notation, assumptions, constants and numbering

| # | Where | Finding | Severity | Action |
|---|---|---|---|---|
| 1.1 | `theory.tex:135`, `:139` against `appendix_theory.tex:105`, `:490`, `:803` | The families $M_j$, $C_j$, $c_j$ of Theorem 2 meet $M_1$ (`pf:eq:M1`), $C_1=\max\{\bar f/2,1/L\}$ and the prior-mass constant $c_1$ at $j=1$. | inconsistency | Explicit collisions already removed by the correctness pass (F3, F5, F8). One gap is left: F5's sentence names $M_l$ and $C_l$ but not $c_l$. **Proposed T7** (optional). |
| 1.2 | `appendix_theory.tex:759` | "In the notation of Theorem 2, $M_l=\dots$ and $C_l=\dots$" pointed at a display that the ruling moved out of the statement. | inconsistency (created by the ruling) | **Resolved by WD in f39bf9a** ("In the notation of Section 3.4"). My T6 is withdrawn. |
| 1.3 | `appendix_theory.tex:574` against `methodology.tex:43`–`47`, `:200`, `:223` | "the weight of level $j$" for $w_j(\theta,\lambda)$. In Section 2 "weights" are $w_i$ and $w_{ij}=1/(\omega_\tau^2\sigma z_i)$. `theory.tex:111` calls $w_j$ "the integrand of (29)". | inconsistency | **Proposed T4** (word only). The symbol overlap $w_j$ / $w_{ij}$ is left: a rename touches about 30 tokens of A.11 that the correctness pass has just checked. |
| 1.4 | `methodology.tex:113`, `:161`, `:207`, `:223`, `:227`, `:242`–`258`; `appendix_pmala.tex:75` against `theory.tex` (Theorems 1, 2) | $M$ is the P-MALA metric in Section 2 and the contraction constant in Section 3. This predates W18. W18 extends it: $M_j$ is the metric of level $j$ in Section 2.6 and the single-level constant in Section 3.4. | inconsistency | **Left.** Renaming the metric touches Section 2, both algorithms and Appendix C. Owner decision. The two uses are a matrix and a scalar, in different sections. |
| 1.5 | `methodology.tex:191`–`193`; `appendix_pmala.tex:33`, `:47`, `:49`, `:61` against $\ell_n$ (`methodology.tex:24`, `theory.tex:54`, `appendix_pmala.tex:73`, `:86`) | Box bounds $\ell_j$, $\ell$, $\ell_i$ of the joint sampler against the prior's lower bound $\ell_n$. With $i=1,\dots,n$, "$\ell_n$" is also the last component of the box bound. | inconsistency | **Left.** Already in the W17 list (section D) as an owner decision; W18 adds no new use. If the owner wants it gone, the cheapest rename is of the box bounds only (`eq:joint_box` and Appendix C.3, C.4), for example $\underline b_j$, $\bar b_j$. |
| 1.6 | `appendix_theory.tex:105` | $\ell_i(t)$, the check-loss increments, against $\ell_n$ in the same proofs. | inconsistency | **Left.** Same W17 row; inherited from the W16 proof. |
| 1.7 | `appendix_theory.tex:54`, `:145`, `:317`, `:413` against `:574` | $J$ is a number of knots in A.1 to A.10 and the number of levels in A.11; $j$ is a coordinate index and then the level index. | inconsistency | **Left.** A.11 opens with the disclaimer ("$J\ge2$ is the number of quantile levels, not a number of knots, and $j$ and $l$ index the levels"). Enough. |
| 1.8 | `theory.tex:135`; `appendix_theory.tex:734`–`793` | The level index $l$ in $\sigma_{0l}$ reads like the digit in $\sigma_{01}$, and both occur in one sentence of Section 3.4. The paper's existing second level index is $h$ (`appendix_pmala.tex:73`). | style | **Proposed T10** (optional, main text only). The appendix is left: there $h$ is the knot spacing. |
| 1.9 | $\kappa$ / $\kappa_M$; $\sigma_0$ / $\sigma_{0j}$; $n_0$, $n_1$; $s_n$; $G_n$, $G_n^{\otimes}$; $\Theta$, $\boldsymbol\lambda$; $\Delta_n^2$; $V^*_j$; $\theta^*_{ij}$ | Checked across all files. Each has one meaning. $\kappa$ is the prior's constant everywhere and $\kappa_M$ the metric's. $\sigma_{0j}$ reduces to $\sigma_0$ in words at `theory.tex:139`. $s_n$ is only the supremum-norm radius (the lead renamed the other one $\gamma_n$). The index order $(i,j)$ = (observation, level) is the same in `eq:joint_order`, $w_{ij}$, $\theta^*_{ij}$. | none | No action. |
| 1.10 | Whole paper | Older overloads that W18 did not create: $L$ (Assumption A; Cholesky factor, `methodology.tex:147`), $\delta$ (step size; $\theta-\theta^*$), $B$ (Borel set; box $B_j$; $B_1$ of ($\Lambda1$); ball $B_\varrho$), $z$, $u$, $T$, $K$, $\xi$, $h$, $r$ ($k+1$; pseudo-responses $r_i$), $G$ (grid size, `data_application.tex:50`; prior $G_n$). | inconsistency | **Left.** Pre-existing; each is local to its section. Listed so that the owner has them in one place. |
| 1.11 | `appendix_theory.tex` and `appendix_assumptions.tex` (plain $y$) against the main text ($\boldsymbol y$) | A.11 follows the appendix ($\Pi_{\mathcal C}(B\mid y)$); Section 3.4 has $\Pi_{\mathcal C}(B\mid\boldsymbol y)$. | style | **Left.** The split is the appendix's own and is uniform inside it. |
| 1.12 | Numbering (from the built `.aux`) | Theorems 1, 2; Lemmas 1 to 20 in order; Remarks 1 to 3; Assumptions A, B; equations (29), (30) and (49) to (57) in order. Proposition 1 (properness of the joint posterior, A.11) precedes Proposition 2 (truncated Gamma, A.12), but the main text cites only Proposition 2, at `theory.tex:66`. | style | **Left.** The order inside Appendix A is right. Moving A.12 before A.10 would make the truncated Gamma result Proposition 1 again; owner's call, not needed. |
| 1.13 | `theory.tex:8` | Assumptions are lettered A, B and so are Appendices A, B ("Assumption B", "Appendix B"). | style | **Left.** Predates W18. |

### 2. Felipe's framing (binding)

| # | Requirement | Where | Verdict |
|---|---|---|---|
| 2.1 | Same prior and hyperprior, ($\Lambda0$)/($\Lambda1$), support condition, coordinates, truncated-Gamma example, independent $\lambda_j$, per-level fixed $\sigma_{0j}$ | `theory.tex:107` ("The setting is that of Section 3.1 at every level, with the same prior for the penalty"), the statement (`:124`), `:137` (the example), `appendix_theory.tex:816` | **Holds.** The statement repeats Theorem 1's wording for the prior conditions and the constants $\kappa$, $\kappa'$, $B_1$, $n_1$. |
| 2.2 | Extras stated as additions | `theory.tex:118` ("Three requirements are added"), `:139` ("The two theorems differ in three places") | **Holds, with one omission**, 2.7 below. |
| 2.3 | Same notation and constant names where the theorems overlap | $M$, $C$, $n_0$, $\kappa$, $\kappa'$, $B_1$, $n_1$, $G_n$, $\ell_n$, $\Delta_n^2$, $\E_{\theta^*}$ | **Holds.** After WD's move of the display, both statements have the same shape: bound, dependence sentence, uniformity sentence. |
| 2.4 | One sentence: reduces to Theorem 1 at a single level, with the qualification on $C$ and $n_0$ | `theory.tex:140` | **Holds in the form ruled.** "Theorem 2 is stated for $J\ge2$. When $J=1$ there is no ordering constraint, the joint posterior is the posterior (29), and Theorem 1 applies to it directly." The qualification on $C$ and $n_0$ is gone on purpose (ruling: no claim about the constants at $J=1$). It agrees with `theory.tex:105` and `appendix_theory.tex:574` ($J\ge2$) and with `methodology.tex:213` (the joint sampler at $J=1$ is the individual sampler). |
| 2.5 | One sentence: equal $\sigma_{0j}$ give Theorem 1's setup exactly | `theory.tex:139` ("when the scales $\sigma_{0j}$ are all equal to a value $\sigma_0$, every level has exactly the setting of Theorem 1") | **Holds.** |
| 2.6 | Rate and tail compared; shared penalty not covered | `theory.tex:139` ("The rate ... and the order ... of the bound are also the same"); Remark (Scope), `:145` | **Holds.** |
| 2.7 | Any difference of setup that is not said | `theory.tex:118` | **One.** The list of additions names "Assumptions A and B ... with the same constants" but not the bound $V^*_j\le\bar V$ with one $\bar V$ for all levels, which the statement imposes. `appendix_assumptions.tex:29` names it. **Proposed T1.** I found no other unsaid difference: the per-level scales, the smaller constant in place of $\kappa$ at each level, $J\ge2$, the fixed levels, the maximum loss and the dependence of $n_0$ on the spacing are all stated. |
| 2.8 | $J\ge2$ | `theory.tex:105` (setting) and `:140` ("Theorem 2 is stated for $J\ge2$"), not inside the statement | **Left**, as in the correctness review (note 6): Theorem 1 relies on its section's setting in the same way. |

### 3. Claims

| # | Where | Finding | Severity | Action |
|---|---|---|---|---|
| 3.1 | `abstract.tex:2` | "for a fixed scale ... the posterior at a single quantile level contracts ..., and the joint posterior of several fixed levels with ordered trends contracts at the same rate at all levels simultaneously". Agrees with both theorems; the qualifier "for a fixed scale" governs both clauses. | none | No action. |
| 3.2 | `introduction.tex:23` | "the result requires two conditions on their distribution functions near the quantile" followed two results. | inconsistency | **Applied:** "both results require two conditions on their distribution functions near the quantiles". |
| 3.3 | `introduction.tex:23`, `:25` | Third contribution and roadmap: fixed $\sigma$, random $\lambda$, one level and several ordered levels, independent penalties, a fixed scale per level, a fixed number of levels. Agrees with the theorems. | none | No action. |
| 3.4 | `methodology.tex:186` | "independent a priori"; Theorem 2 and Section 3.4 say "independent under the prior" (five times). | style | **Applied:** "independent under the prior". The pointer to Theorem 2 says "at fixed scales"; correct. |
| 3.5 | `discussion.tex:6` | First paragraph: Theorem 1, then Theorem 2 "with independent penalties and a fixed scale at each level". Agrees. | none | No action. |
| 3.6 | `discussion.tex:8` | The lead's replacement "A natural next step is a contraction result for the posterior in which the scale has a prior ...". It was consistent with `theory.tex:152`. | — | **Applied, on Felipe's ruling (via HQ and WD):** the sentence is dropped and nothing replaces it. The conclusion now ends on the data applications. The limitation is still stated in the abstract ("for a fixed scale"), the introduction, `theory.tex:12` and `:152`, and `discussion.tex:6`. |
| 3.7 | `appendix_assumptions.tex:29` | "the constants $M$ and $C$ of Theorem 2 depend on the quantities listed above at every level, on the scales ..., and on $J$". The constants are common to the levels, so "at every level" was wrong. | inconsistency | **Applied:** "depend on the quantities listed above, with the scales $\sigma_{01},\dots,\sigma_{0J}$ in place of $\sigma_0$, and on $J$". Still true after the move of the display. |
| 3.8 | `appendix_assumptions.tex:85` | "The constants of the theorem also degrade ..." with two theorems in the paper. | style | **Applied:** "The constants of the two theorems". True for Theorem 2, whose constants are built from Theorem 1's at each level. |
| 3.9 | `abstract.tex:2`, `introduction.tex:23`, `discussion.tex:6` | The summaries name the two conditions on the distribution functions but not the bound on the total variation of the true curves ($V^*\le\bar V$), which both theorems need. | inconsistency (mild overclaim) | **Left.** The sentences predate W18 (W17 wording for Theorem 1) and W18 only extended them. Owner decision; see "For the owner". |
| 3.10 | `theory.tex:66`, `:137`; `appendix_theory.tex:816` against `air_simulation.tex:9`, `data_application.tex:14`, `discussion.tex:8` | "This is true for all $a_0$, $b_0$, $\kappa>0$", while two experiments use the shape $a_0=n$. Proposition 2 treats $a_0$ as a constant. | inconsistency | **Proposed T2**; also a new row in `MISMATCH_LIST.md`, section E. |
| 3.11 | All non-numerical files | Random $\sigma$: no overclaim. Non-crossing posterior only: `theory.tex:145`, abstract ("with ordered trends"), introduction ("restricted to ordered trends"). "No joint result": no surviving sentence (searched "next step", "not cover", "open", "future", "single level only"). | none | No action. |
| 3.12 | `theory.tex:107`, `:124`; `methodology.tex:186` | "independent under the prior" means the product prior $G_n^{\otimes}$ before the restriction to $\mathcal C$; `eq:joint-post` is unambiguous. With the restriction read as part of the prior, the implied prior of the penalties is not a product. | style | **Left.** The wording is uniform and the formula decides. For the owner only if a referee asks. |

### 4. Appendix: duplicated or conflicting results

| # | Where | Finding | Severity | Action |
|---|---|---|---|---|
| 4.1 | Lemma 16 (`appendix_theory.tex:595`) against `pf:eq:uniform-proper` in Lemma 1(b) (`:80`) | The same bound twice in two forms. At $\sigma=1$, $\int w\,d\theta=2^mj_n\exp\{-\sum_i\rho_\tau(Z_i)\}N_\lambda(\R^n)$, so Lemma 16 is (36) without the normalization by the truth, at a general scale, with $\int e^{-a\|c\|_2}dc=r!V_ra^{-r}$ evaluated. They do not conflict. Only a LaTeX comment says how they are related. | inconsistency (result stated twice) | **Proposed T5:** one sentence before Lemma 16. It also gives the lemmas a lead-in now that the four-step overview is cut. |
| 4.2 | A.4 (`:135`–`139`) against Lemma 17(a) and Proposition 1(b) | Properness and measurability of the single-level posterior are shown in A.4 (at $\sigma_0=1$, then by the reduction) and again in Lemma 17(a) and Proposition 1(b) (directly at $\sigma_{0j}$). Consistent. | style | **Left.** The second derivation is what the joint statement needs, and it is short. |
| 4.3 | Lemma 20 against Lemma 13(a) and `pf:eq:out` | Lemma 20 repackages them, with explicit references. $\pr(\Omega_G^c)$ is bounded by $1/x$ in A.10 and by $64\,\underline f^{-2}n^{-1/(2r)}$ in Lemma 20; both follow from the same inequality. | none | No conflict. |
| 4.4 | "The rescaled problems" (`:734`) against A.2 | Repeats the reduction for each level, with a reference to A.2; the constants agree. | none | No conflict. |
| 4.5 | `theory.tex:142` against the former overview of A.11 | "three main steps" in the main text, "four steps" in the appendix overview. | inconsistency | **Resolved by WD in f39bf9a** (the overview is cut). No edit proposed. |

### 5. Cross-references and citations

- Every `\ref`, `\eqref` and citation resolves (0 undefined, 0 multiply defined).
- I checked that each reference in the W18 text points at the right object: Section 2.6, (21), (22), (29), (30),
  Sections 3.1 to 3.5, Appendix A.4 (properness), A.11, A.12, Proposition 2, Lemmas 16 to 20, (36), (44), (45),
  (46), (49) to (57). All correct. `air_simulation.tex:9` points at Section 3.5 and its content is still what the
  sentence needs.
- There is no hard-coded "Theorem 1", "Theorem 2", "Lemma n", "Section n.n" or "Appendix X.n" in any section
  file. Theorems are always `Theorem~\ref{...}`; the two together are `Theorems~\ref{...} and~\ref{...}`.
- `appendix_theory.tex:759` now reads "In the notation of Section 3.4" (1.2); correct.
- Section titles: 3.3 is "The contraction theorem" and A.1 is "Outline of the proof", each written when the paper
  had one theorem. **Proposed T9** (optional).

### 6. Tense, terminology and style

| # | Where | Finding | Severity | Action |
|---|---|---|---|---|
| 6.1 | `theory.tex:142`, `:145`; `appendix_theory.tex:612` against `theory.tex:116`, `:150` | "Truncated" now has two meanings one section apart: the truncated Gamma prior ("the truncation keeps it at or above $\ell_n$", `:150`) and the restriction to $\mathcal C$ ("truncated to $\mathcal C$", "the truncation multiplies", "truncated product"). The same operation is also called "restricted to" and "conditioned on" $\mathcal C$. | style | **Proposed T3** (two sentences of Section 3.4) and **T11** (optional, the name of Lemma 17). The other two places (the $J=1$ sentence and the A.11 overview) went with the rulings. |
| 6.2 | Whole paper | "support condition" everywhere; no "hard floor" or "soft floor". "Floored" and "floor" in `appendix_pmala.tex:79`, `:123` are the numerical safeguard on $\lvert y_i-\theta_i\rvert$, unrelated. No "P2". | none | No action. |
| 6.3 | Rendered text | No repo path, commit hash or internal label ("Theorem J", "T32", "W18", "Corollary R"). | none | No action. |
| 6.4 | Source comments: `theory.tex:96`–`102`, `:120`–`122`, `:139`; `appendix_theory.tex:560`–`571`, `:591`, `:593`–`594`, `:611`, `:643`, `:663`–`665`, `:677`–`679`, `:694`–`696`, `:727`–`732`, `:793`; `appendix_assumptions.tex:27` | Internal labels, paths and commit hashes, in comments only. | style | **Left.** Not rendered. See "For the owner" (source upload). |
| 6.5 | `appendix_theory.tex:727`; `theory.tex:100` | Comments say "T32 Theorem J" where the brief asks for "Theorem J (paper Theorem 2)". | style | **Left.** Both mean T32's general theorem, of which the paper's is a special case; the longer name would be wrong there. |
| 6.6 | Old against new text | Present tense throughout ("shows", "states", "extends"). American spelling in both. The serial comma follows each file's own habit (with it in `theory.tex` and `appendix_assumptions.tex`, without it in `appendix_theory.tex`). "True quantiles" (Theorem 1 text, abstract) and "true quantile curves" (Section 3.4) are used for one level and for several. | none | No drift. No action. |
| 6.7 | `theory.tex:84`–`94` | Remarks 1 (rate of the estimator) and 2 (misspecification) name Theorem 1 only. Both hold for Theorem 2. | style | **Proposed T8** (optional). |

### 7. Numerical sections (not edited)

- No sentence in the numerical sections or their appendices cites Theorem 2 or contradicts it, and none
  describes a fixed $\lambda$ as the method. The old prior is described as the prior of the runs; that is the
  W17 list, which still applies.
- **Five rows added** to `MISMATCH_LIST.md` (new section E), none a duplicate:
  1. `air_simulation.tex:7`, `:9`, Table `tab:air_n500`: the estimand is the quantile of the peak-free series,
     not the $\tau$-quantile of $y_i$, which is the target of both theorems.
  2. `air_simulation.tex:9`, `data_application.tex:14`, `discussion.tex:8`: the shape $a_0=n$ is outside
     "for all $a_0$, $b_0$, $\kappa>0$" (Section 3.2, Proposition 2).
  3. `data_application.tex:12`: the SPod series is serially dependent; both theorems assume independence.
  4. `data_application.tex:50`: the growth data have replicates at each grid point; both theorems have one
     observation per entry of the trend.
  5. `simulations.tex:19`, `air_simulation.tex:7`, `data_application.tex:14`, `:52`: all other fits are
     level-by-level, so the six-level joint runs are the only fits to which Theorem 2 could apply.

## The rulings relayed by WD: what I did and what they touch

1. **Conclusion's next-step line (mine): done.** `discussion.tex:8` now ends "... and the growth centiles of
   Dutch children." No replacement sentence. No reference pointed at the dropped sentence.
2. **Display of $M$, $C$, $c_j$ moved out of the statement (WD, f39bf9a): checked.** The one pointer it
   broke, `appendix_theory.tex:759`, is fixed in the same commit. Nothing in my files depends on where the
   display sits; `appendix_assumptions.tex:29` speaks of "the constants $M$ and $C$ of Theorem 2", which is still right.
   The source comment before the statement (`theory.tex:120`–`122`) maps names of a display that now comes
   after the statement; cosmetic.
3. **Four-step overview of A.11 cut (WD, f39bf9a): checked.** No label and no cross-reference pointed into
   it. The names it introduced are defined where they are used: $g_0$ in Lemma 19, $s_n$ in Lemma 20,
   "single-level posterior" in the paragraph before. The cut removes the mismatch "three main steps" /
   "four steps" (4.5). Lemmas 16 to 19 now follow the notation paragraph with no lead-in; **T5** gives one.
4. **No claim about Theorem 2's constants at $J=1$ (WD, f39bf9a): checked.** `theory.tex:140` has the
   two-sentence form (2.4), and the closing paragraph of A.11 (`appendix_theory.tex:793`) no longer discusses
   $J=1$. No other file has such a claim: `methodology.tex:213` and `appendix_pmala.tex:35`, `:130` say that
   the joint *sampler* at $J=1$ is the individual sampler, which is a statement about the algorithm.
   None of my proposals touches a $J=1$ sentence.

## For the owner

1. **Next-step sentence:** dropped as ruled (3.6).
2. **$J=1$:** the paper now says that Theorem 2 is stated for $J\ge2$ and that Theorem 1 applies directly at
   $J=1$ (2.4). The earlier qualification on $C$ and $n_0$ is gone, as ruled.
3. **Summaries omit the bounded-variation condition** (3.9). If wanted, one clause is enough, for example in
   `introduction.tex:23`: "... adapted from Madrid Padilla and Chatterjee (2022), and a bound on the total
   variation of the true quantile curves, but no moment condition." Not applied.
4. **$a_0=n$** (3.10): the air-quality fits use a shape that the truncated-Gamma statement does not cover.
   T2 makes the theory sentence exact; the experiments are a separate decision.
5. **Notation renames** that only the owner can order: the box bounds $\ell_j$ against $\ell_n$ (1.5), the
   metric $M_j$ against the constants $M_j$ (1.4), the integrand $w_j$ against the weights $w_{ij}$ (1.3).
6. **Source comments** (6.4): if the `.tex` source is ever uploaded (arXiv keeps it public), the comments with
   T32, W18, repo paths and commit hashes go with it. Strip them at submission.
7. **W17 mismatch list, stale rows** (not a W18 matter): its rows on the start "$\lambda^{(0)}=m$" at
   `appendix_pmala.tex:73`, `:86` and on the metric cap $10^8$ no longer match the file, which now has
   $\lambda^{(0)}=\mu_c\,\ell_n$ and "used without a cap". The interior version (`appendix_pmala.tex:115`) still
   starts at $\lambda^{(0)}=m$.

## Proposed edits to theory.tex / appendix_theory.tex

Exact old → new. Each "old" string occurs exactly once in its file at f39bf9a (checked by search).
T1, T2, T4, T5 are substantive; T3 and T7 to T11 are optional style. T6 is withdrawn: WD applied it in f39bf9a.
None touches the statement of Theorem 2 or a $J=1$ sentence, and none conflicts with the three rulings.

### T1. `theory.tex:118` — the bound $\bar V$ belongs to the first addition (2.7)

Old:
```latex
Assumptions~\ref{ass:A} and~\ref{ass:B} hold at every level with the same constants, the penalties are independent under the prior,
```
New:
```latex
Assumptions~\ref{ass:A} and~\ref{ass:B} and the bound $V^{*}_j\le\Vb$ hold at every level with the same constants, the penalties are independent under the prior,
```
Reason: the statement imposes one $\bar V$ for all levels; the list of additions should name it, as
`appendix_assumptions.tex:29` does.

### T2. `theory.tex:66` — the hyperparameters are constants (3.10)

Old:
```latex
This is true for all $a_0$, $b_0$, $\kappa>0$.
```
New:
```latex
This is true for all constants $a_0$, $b_0$, $\kappa>0$ that do not depend on $n$.
```
Reason: Proposition 2's $c_1$ and $n_1$ depend on $a_0$; Sections 4.3 and 4.4.1 use $a_0=n$, which this
sentence must not seem to cover. The later "for all $a_0$, $b_0$, $\kappa>0$" (`theory.tex:135`,
`appendix_theory.tex:816`) refer back to it and can stay.

### T3. `theory.tex:142` and `:145` — keep "truncated" for the prior (6.1; optional)

Old (proof sketch):
```latex
is then the product of the $J$ single-level posteriors truncated to $\mathcal C$, so the truncation multiplies the mass of any event
```
New:
```latex
is then the product of the $J$ single-level posteriors conditioned on $\mathcal C$, so the conditioning multiplies the mass of any event
```
Old (Remark, Scope):
```latex
because the posterior is then not, in general, a truncated product of single-level posteriors.
```
New:
```latex
because the posterior is then not, in general, a product of single-level posteriors conditioned on $\mathcal C$.
```
Reason: `theory.tex:116` and Lemma 17 already say "conditioned on $\mathcal C$"; Section 3.5 uses "the
truncation" for the prior.

### T4. `appendix_theory.tex:574` — "weight" (1.3)

Old:
```latex
For $\theta\in\R^n$ and $\lambda>0$, the weight of level $j$ is
```
New:
```latex
For $\theta\in\R^n$ and $\lambda>0$, the integrand of level $j$ is
```
Reason: `theory.tex:111` calls $w_j$ "the integrand of (29)"; "weights" are $w_i$, $w_{ij}$ in Section 2.

### T5. `appendix_theory.tex:595` — say that Lemma 16 restates (36) (4.1)

Old:
```latex
\begin{lemma}[evidence at a given penalty]\label{pf:lem:ev}
```
New:
```latex
The first lemma restates the bound \eqref{pf:eq:uniform-proper} for the integrand $w_j$: at the scale $\sigma_{0j}$, without the normalization by $\exp\{\sum_i\rho_\tau(Z_i)\}$, and with the integral over $c$ evaluated.

\begin{lemma}[evidence at a given penalty]\label{pf:lem:ev}
```
Reason: the two bounds are the same result in two forms, and only a comment says so. Place the sentence
above the comment lines that precede the lemma (`:591`–`594`). With the overview cut, it is also the
lead-in to the lemmas.

### T6. Withdrawn

It replaced "In the notation of Theorem 2" by "In the notation of Section 3.4" at `appendix_theory.tex:759`.
WD applied the same change in f39bf9a.

### T7. `appendix_theory.tex:759` — complete the correctness pass's sentence (1.1; optional)

Old:
```latex
The subscript is the level: $M_l$ and $C_l$ are not the constants $M_1$ of \eqref{pf:eq:M1} and $C_1$ of Lemma~\ref{pf:lem:jc}.
```
New:
```latex
The subscript is the level: $M_l$, $C_l$ and $c_l$ are not the constants $M_1$ of \eqref{pf:eq:M1}, $C_1$ of Lemma~\ref{pf:lem:jc} and $c_1$ of Proposition~\ref{pf:prop:exprior}.
```
Reason: $c_l$ at $l=1$ meets the $c_1$ of the next subsection.

### T8. `theory.tex:137` — the two remarks hold for Theorem 2 (6.7; optional)

Old:
```latex
so the theorem covers the joint target \eqref{eq:joint_target} at fixed scales, for all $a_0$, $b_0$, $\kappa>0$.
```
New:
```latex
so the theorem covers the joint target \eqref{eq:joint_target} at fixed scales, for all $a_0$, $b_0$, $\kappa>0$. The two remarks that follow Theorem~\ref{thm:contraction}, on the rate of the estimator and on misspecification, apply to Theorem~\ref{thm:joint} as well, at each level.
```
Reason: the rate is the same, and every probability statement of Theorem 2 is also under the true
distribution of the data.

### T9. Section titles written for one theorem (5; optional)

`theory.tex:68`. Old:
```latex
\subsection{The contraction theorem}\label{sec:main-result}
```
New:
```latex
\subsection{The contraction theorem for a single level}\label{sec:main-result}
```
`appendix_theory.tex:34`. Old:
```latex
\subsection{Outline of the proof}\label{pf:sec:outline}
```
New:
```latex
\subsection{Outline of the proof of Theorem~\ref{thm:contraction}}\label{pf:sec:outline}
```
Reason: the paper now has two contraction theorems and two proofs. The labels do not change.

### T10. `theory.tex:135`, the display paragraph after Theorem 2 — the index $l$ (1.8; optional)

Old:
```latex
with $\kappa\min_{l}\sigma_{0l}/\sigma_{0j}$ in place of $\kappa$.
```
New:
```latex
with $\underline\kappa/\sigma_{0j}$ in place of $\kappa$, where $\underline\kappa=\kappa\min_{1\le h\le J}\sigma_{0h}$.
```
Reason: $\sigma_{0l}$ reads like $\sigma_{01}$; $\underline\kappa$ is the proof's symbol
(`appendix_theory.tex:736`), so text and proof then agree. The index $h$ is the paper's second level index
(`appendix_pmala.tex:73`) and is otherwise unused in `theory.tex`.

### T11. `appendix_theory.tex:612` — name of Lemma 17 (6.1; optional, only together with T3)

Old:
```latex
\begin{lemma}[truncated product]\label{pf:lem:tp}
```
New:
```latex
\begin{lemma}[product conditioned on $\mathcal C$]\label{pf:lem:tp}
```
Reason: the lemma's own closing sentence says "conditioned on $\mathcal C$".

## WD disposition of the proposed edits (applied after f39bf9a)
- **Taken:** T1, T2, T3, T4, T5, T7, T9 (both titles), T10, T11.
- **Left:** T8. It would add a new claim, that the rate and misspecification remarks apply to Theorem 2, after the correctness pass, so it is left for the owner rather than added unreviewed.
- **Build:** 69 pp, 0 errors, 0 undefined refs, 0 overfull boxes. Theorem 2 is on p.15 and its proof (A.11) on p.46.
