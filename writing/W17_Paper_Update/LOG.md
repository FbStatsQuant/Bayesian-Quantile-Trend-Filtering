# W17 log: the paper is updated to the new Theorem 1

Lead writer: Fable 5.2 (W17 lead, in the WD thread). Go: Felipe, 12-06, relayed by HQ. Nothing is committed by the lead;
the WD head builds, checks and commits.

Sources: `writing/W15_Theorem1_Statement/THEOREM1_STATEMENT.tex` (v1.6, e0aed9a) for the statement;
`writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex` (final, f2be79b) for the proof;
`theory/T31_Joint_Random_Lambda/FEASIBILITY.md` (c) for properness; `writing/W04_Paper/STYLE_GUIDE.md` for the voice.

## Sections touched

| File | Summary |
|---|---|
| `paper/sections/theory.tex` | Old Theorem 1 (`thm:main`, fixed $\lambda$), old Theorem 2 (`thm:joint`), the subsection `sec:joint-result` and the Scope remark are erased. New Theorem 1 (`thm:contraction`): random $\lambda\sim G_n$, the conditions ($\Lambda0$), ($\Lambda1$) and the support condition, fixed $\sigma_0$. New subsection `sec:prior-conditions` states the three conditions in general and gives the prior of Section 2.1 as the example. The posterior is the mixture `eq:post-random`; properness is restated for every $n>k+1$ and every data-free probability distribution on $(0,\infty)$. The two remarks (rate of the estimator, misspecification) are kept and updated. `sec:theory-remarks` is rewritten: random $\lambda$ is covered; it ends with the three-sentence note on $\sigma$ (inverse-gamma prior in practice, a modeling choice, the theorem is at fixed $\sigma_0$). |
| `paper/sections/methodology.tex` | Hyperprior `eq:hyperpriors`: $\lambda\sim\mathrm{Gamma}(a_0,b_0n^{-(k+1)})$ restricted to $[\ell_n,\infty)$, $\ell_n=\kappa n^{(2k+1)/2}$, with $a_0=b_0=1$, $\kappa=10^{-4}$; the untruncated Gamma is no longer the model's prior. The joint posterior `eq:posterior`, the update `eq:lambdaupdate` and the Require line of Algorithm 1 follow. The metric scale of P-MALA is renamed $\kappa_M$ (it was $\kappa$, which is now the prior's constant). |
| `paper/sections/abstract.tex` | The theorem sentence: fixed scale, a prior on the penalty with no mass below a limit of order $n^{(2k+1)/2}$, one quantile level; no joint result. |
| `paper/sections/introduction.tex` | Third contribution and the roadmap sentence rewritten for the new theorem; no joint result. |
| `paper/sections/discussion.tex` | The theorem sentence rewritten; the sentence on `thm:joint` removed; the closing next step is the joint posterior of several ordered levels. |
| `paper/sections/appendix_assumptions.tex` | Five references moved to `thm:contraction`; the list of what $M$ and $C$ depend on is updated. The margin table is untouched. |
| `paper/sections/appendix_pmala.tex` | The $\lambda$ terms of the full conditional and the interweaving density `eq:asis_density` follow the new prior; metric scale renamed $\kappa_M$ (three places). The settings table and the description of the runs are not touched (see `MISMATCH_LIST.md`). |
| `paper/sections/appendix_theory.tex` | Rewritten: the proof of the new Theorem 1, folded in from W16 in the paper's format and voice (below). The proofs of the old Theorem 1 and of the old Theorem 2, with the lemmas `pf:lem:cond`, `pf:lem:gap`, `pf:lem:sup`, are gone. |

Not touched: `simulations.tex`, `air_simulation.tex`, `data_application.tex`, `scalability.tex`, `numerical.tex`,
`appendix_simulations.tex`, `appendix_data_application_plots.tex`, the margin table `tab:ass:margins`, `main.tex`,
`references.bib`.

## The appendix: how W16 was folded in

Structure (the paper's: each result is stated and proved in place, grouped by topic, as in the old appendix):
head and conventions; outline of the proof (six steps); reduction to $\sigma_0=1$; coordinates and the check loss;
the posterior as a mixture (mixture representation, properness, measurability); spline approximation; prior mass;
denominator; localization; shells; proof of Theorem 1; the truncated Gamma prior.

- **Results kept: 15 lemmas and 1 proposition.** Lemmas: coordinates, check loss, spline approximation, small ball,
  quadratic shift, smoothed truth, bias functional, evidence from prior mass, denominator, width, interpolation,
  concentration, uniform localization, score events, balls and shells. Proposition: truncated Gamma prior.
- **Results of W16 dropped (off the logical path), as the WD head allowed:** Proposition "Prior mass" (`prop:prior`),
  Lemma "Fixed-penalty denominator" (`lem:evid`), Proposition "Fixed-penalty localization" (`prop:local`) and
  Proposition "Fixed-penalty shells" (`prop:shell`). The chain stays complete: the steps that W16's random-penalty
  proofs borrowed from them are written out inside the kept proofs: the bound $\delta_A\le n^{r-2}$ and the
  Jensen-Chebyshev argument in the denominator lemmas; the event, the rays and the masses of $A_1$ and $A_2$ in the
  uniform localization lemma; the Cauchy-Schwarz split, the Laplace moment generating function and the remainder bound
  in the balls-and-shells lemma.
- **W16 Proposition `prop:exprior`(c)** (contraction for the example prior at any $\sigma_0$, in original coordinates)
  is not a separate statement: the paper's Theorem 1 is already stated for the model's $\lambda$ at fixed $\sigma_0$,
  so (c) is the theorem applied to the prior; one sentence after the proposition says so.
- **The 21 additions marked "Added in W16"** are kept, in the paper's terse voice, without the comments.
- **Properness** keeps the factor $(\lambda/2)^m$: it is part of $\nu_\lambda$, and the $\lambda$-uniform bound
  `pf:eq:uniform-proper` (W16 Lemma 1(b)) gives properness of the mixture for every $n>r$ and every data-free
  probability distribution on $(0,\infty)$. The old bound `pf:eq:proper`, which dropped the factor, is gone; the text
  says why it would not be enough.
- **Scale.** The paper states the theorem for the model's own $\lambda$ at fixed $\sigma_0$, with constants that depend
  on $\sigma_0$. The reduction subsection maps it to scale 1: the law of $\sigma_0\lambda$ satisfies the three
  conditions with $(\sigma_0\kappa,\sigma_0\kappa',B_1,n_1)$. The words "unit-scale coordinates" are not used.
  The Jensen-Chebyshev lemma is stated at scale 1 only.
- **Symbols (the paper's win).** $C_I$ (interpolation constant), $t$ (score vector), $M$, $C$, $n_0$ (constants of the
  theorem; W16: $M$, $C_I$, $n_I$), $n\varepsilon_n^2$ for W16's $d_n$. In the proof of the theorem: $B_2$, $A_0$,
  $\lambda_0$, $d_n$ for W16's $B$, $A$, $\lambda_A$, $\mathrm{den}$; W16's dimension function $K(\lambda)$ is written
  out as $n\lambda^{-1/r}$. Freed for the main text's symbols: summation index $k\to l$; Gram matrix $G_w\to\mathbf G_w$;
  knots $\kappa_l\to t_l$; Lagrange weights $a_l\to\omega_l$; small-ball constants $b_0,b\to\tilde b,b_{\rm ev}$;
  dummy $\kappa\to\gamma$ in $\int e^{-\gamma\|c\|_2}dc$; $\nu\to\nu_\lambda$, $N(B)\to N_\lambda(B)$.
  The word "oracle" is not used: $\lambda^*$ is the comparison penalty and $e_o^2$ the squared radius at it.
- **No table, no "Step" heads, no "Used for" lines, no provenance comments.** W16's table of constants became one
  sentence on what each constant depends on.
- **Citations:** the ten keys of the old appendix, with `\citet`/`\citep`.

## Team

- Opus 5.5 on Claude Work (`claudeAgent`), effort high: helper A (the ten building-block lemmas, from the old appendix
  text plus the W16 additions) and helper B (the five random-penalty lemmas, with the borrowed steps written out).
  Their fragments and the brief are in `drafts/` (`HELPER_CONVENTIONS.md`, `A*.tex`, `B*.tex`).
- The lead wrote the main-text edits, the appendix head, outline, reduction, mixture/properness step, proof of the
  theorem and the prior proposition (`drafts/L*.tex`), and assembled the appendix (`drafts/assemble.sh`). The lead read
  helper B's four fragments in full against W16's statements and spot-read helper A's; the statement-by-statement
  comparison of the whole appendix with W16 was given to Sol checker 2.
- GPT-6.2 Sol (`codex`), reasoning effort high: checker 1 (main text) and checker 2 (appendix, including a
  statement-by-statement comparison with W16). Flags and rulings: `SOL_FLAGS.md`.
- No Fable helpers, no council, no judge.

## Build

`latexmk -pdf -interaction=nonstopmode main.tex` in `paper/` (MiKTeX). See the last section for the final state.

## After the Sol pass

- Sol checker 1 (main text): 15 flags; 6 taken, 4 taken in part, 5 left. Sol checker 2 (appendix against W16):
  21 flags; 14 taken, 2 taken in part, 5 left. Every ruling, with its reason and the action, is in `SOL_FLAGS.md`.
- Edits that followed, by file: `abstract.tex`, `introduction.tex`, `discussion.tex` (the window condition is named
  next to the support condition; "lower bound" for $\ell_n$; the conclusion ends on one next step); `methodology.tex`
  ("lower bound"; "truncated Gamma distribution, that is, conditioned on $\lambda\ge\ell_n$"; the joint interweaving
  step keeps the penalty in the support of its prior); `theory.tex` ($n>k+1$ in the setting; `sec:simulations` for the
  verified designs; the remark on the estimator's rate carries $\sigma_0$; "expected excess check loss ... when it is
  finite"; first sentence of Section 3.4); `appendix_assumptions.tex` (role in the proof: denominator with the window,
  then localization with the support condition); `appendix_pmala.tex` (constrained interweaving: the density "on its
  range"); `appendix_theory.tex` (the 16 appendix flags taken or taken in part).
- One defect came from the lead's own tooling: the `printf` of `drafts/assemble.sh` turned `\ref` into a carriage
  return in the heading of the proof of the theorem. Sol checker 2 found it; it is fixed in the paper file, and the
  script is retired. The files in `drafts/` are the fragments as assembled, **before** the Sol edits: the paper file
  is the source, and `drafts/` need not be committed.

## Final state

- Build: `latexmk -pdf -interaction=nonstopmode main.tex` in `paper/`: **59 pages** (old: 54; +5). No errors, no
  undefined references, no multiply defined labels, no overfull boxes. One LaTeX warning remains, "`!h' float
  specifier changed to `!ht'", from the algorithm float of Section 2, which W17 did not touch.
- Main text: the theory section starts on page 11 and the numerical section on page 14, as before; Appendix A is
  pages 27 to 42 (it was 27 to 37), and the whole page delta is in Appendix A.
- Not done, by scope: the numerical sections and their tables, the margin table, any joint theorem, any claim about
  the new prior's simulation performance. See `MISMATCH_LIST.md`.
