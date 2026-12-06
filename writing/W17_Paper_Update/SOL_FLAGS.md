# W17: Sol flags and the lead's rulings

Checkers: GPT-6.2 Sol (`codex`, `gpt-6.2-sol`, reasoning effort high). Checker 1 read the edited main-text files;
checker 2 read the new Appendix A against W16. Their raw tables are `drafts/SOL1_FLAGS.md` and `drafts/SOL2_FLAGS.md`.
Ruling: **take** (acted on), **take in part**, or **leave** (with the reason).

## Checker 1: main text (15 flags)

| # | Flag (short) | Ruling | Reason | Action |
|---|---|---|---|---|
| 1 | Abstract, introduction and conclusion read as if the support condition alone gives contraction; the introduction omits the bounded-variation assumption | take in part | The window condition must be visible in the claim. The data-side sentence of the introduction is old text and concerns the distribution of the data only. | Abstract and conclusion: "no mass below a lower bound of order $n^{(2k+1)/2}$ and enough mass at that order". Introduction: the three conditions are named. Bounded variation not added. |
| 2 | The joint interweaving step (Methodology items and Section 2.7) restricts $\lambda_j'$ to the box only, not to $\lambda_j'\ge\ell_n$ | take | Forced by the new prior. | `methodology.tex`: item 3 of the joint sampler and the last sentence of Section 2.7 now require the support of the prior; `appendix_pmala.tex`: the constrained slice update targets the density "on its range". The pseudocode line is a summary and is unchanged. |
| 3 | Misspecification remark: "minimizes the expected check loss and hence the Kullback-Leibler divergence" fails without a moment (Cauchy noise is allowed) | take | Correct, and a two-word fix in the section being rewritten. | "expected excess check loss and hence, when it is finite, the Kullback-Leibler divergence". |
| 4 | Appendix C, version of the sampler used for the interior runs: "leaves \eqref{eq:posterior} invariant" and "for $q=k+1$ it is the step of Appendix C.4" now point at the new prior | leave | That block describes the runs under the old prior (flag, don't fix). | Added to `MISMATCH_LIST.md`. |
| 5 | $n\le k+1$: the sampler text allows it and uses an $n\times(k+1)$ basis; Theory leaves $n>k+1$ implicit | take in part | Theory needs it; the degenerate case of the sampler is old text. | `theory.tex` setting: "let $n>k+1$, so that $D$ has $m=n-k-1$ rows". Sampler text unchanged. |
| 6 | "the data determine $\lambda$ above this limit"; "$\norm{D\theta}_1\approx m/\lambda$" for posterior draws | take in part | The first is my sentence and too strong. The second is old text. | "above this lower bound $\lambda$ is updated with the trend". |
| 7 | Settings table: the Version column sends the extreme-quantile runs to Section 2, which now has the new prior | leave | Table of the old runs (flag, don't fix). | Added to `MISMATCH_LIST.md`. |
| 8 | `theory.tex`: "verifies them for ... Section~\ref{sec:numerical}" should be the benchmark simulations | take | One-label fix; the appendix verifies the VS and S designs only. | Now `sec:simulations`. |
| 9 | "effective penalty $\sigma_0\lambda_{\rm TV}$" and the estimator's tuning written with $\lambda_{\rm TV}$ | take | $\lambda_{\rm TV}$ is the model's penalty on the TV scale; the comparison should carry $\sigma_0$. | Remark reworded: penalty on $\TV(\theta)$ is $\sigma_0\lambda_{\rm TV}$; the estimator's tuning is "a penalty on $\TV(\theta)$ of order $(n\log n)^{1/(2k+3)}$", compared with $\sigma_0\ell_n/n^k$. |
| 10 | The metric is called $M$ with and without its cap; with $\lambda\ge\ell_n$ the cap $10^8$ binds for every admissible $\lambda$ at large $n$ | leave | The notation is old. The observation is a fact about the sampler under the new prior (at the defaults the cap binds for all $\lambda\ge\ell_n$ once $n$ exceeds about 1,460) and is for Engineering. | Added to `MISMATCH_LIST.md` for HQ. |
| 11 | Appendix B, role in the proof: the denominator also uses the window of ($\Lambda1$); $\bar V$ belongs to the denominator step | take | The paragraph described the old proof order. | Paragraph reordered: denominator (small ball, window, $\bar V$), then localization (support condition). |
| 12 | Appendix B: "the constants of the theorem are larger for VS", "degrade" | leave | Old text, not changed by W17, and consistent with the stated dependence of $M$ and $C$ on $\bar V$, $\underline f$, $\bar f$. | None. |
| 13 | Interweaving density: "has log density" (unnormalized); write $\eta\ge\log\ell_n$; "$a_0\eta$ includes the factor $e^\eta$" | leave | Old wording. The range is written as $\log(\kappa n^{(2k+1)/2})$ on purpose: next to it $\ell_i$ denotes the box bounds. | None. |
| 14 | "restricted to", "conditioned on", "truncated", "limit" for the same prior and cutoff | take | One name and one word for $\ell_n$. | Name: truncated Gamma prior. Displays keep "restricted to $[\ell_n,\infty)$" (the owner's wording); the definition says once "that is, conditioned on $\lambda\ge\ell_n$"; $\ell_n$ is "the lower bound" in prose everywhere. |
| 15 | Style: theorem follow-up; "treats the penalty as the samplers do"; the conclusion repeats the fixed-scale scope | take in part | The practical paragraph and the conclusion were loose. The follow-up sentence after the theorem follows the old text's pattern. | Section 3.4 opens with "The prior of the model satisfies the three conditions, so Theorem 1 covers the penalty as the samplers treat it"; the conclusion ends on the single next step. |

## Checker 2: Appendix A against W16 (21 flags)

| # | Flag (short) | Ruling | Reason | Action |
|---|---|---|---|---|
| 1 | A stray carriage return broke `\ref` in the heading "Proof of Theorem ..." (the heading and the table of contents printed "ef{thm:contraction}") | take | A real defect, from the `printf` of the assembly script; the build log could not show it. | Heading restored; the whole file checked for carriage returns; the script is retired. |
| 2 | Mixture step: "dividing by this constant" has the Jacobian factor in the wrong direction (the ratio is unaffected) | take | Sol is right; W16 names the factor $j^{-1}$. | The step names $j>0$, gives the density $j^{-1}(\lambda/2)^me^{-\lambda\|D\theta\|_1}$ and multiplies both integrals by $j^{-1}2^{-m}\exp\{\sum_i\rho_\tau(Z_i)\}$. |
| 3 | Outline: the localization bound holds on a good event; the shell bound is in expectation on a good event, with a volume factor | take | The outline should not promise more than the lemmas. | Steps 3 and 4 of the outline reworded. |
| 4 | Outline, "where the rate comes from": "the prior mass of an $\varepsilon_n$-ball is $\exp\{\dots\}$" | take | The lemma gives a lower bound on the centered small-ball probability of the differences. | Reworded as a lower bound on that probability. |
| 5 | Head: the identification of `eq:post-random` with $\Pi_\lambda$ holds at $\sigma_0=1$ only | take | True. | "at $\sigma_0=1$", with a pointer to the reduction. |
| 6 | Standing setup: $r\ge2$ not stated | take | Used throughout ($k\ge1$). | "$r=k+1\ge2$". |
| 7 | Check-loss proof: "$t<0$ is symmetric"; the ranges of $t$ are not repeated in the proof | leave | This is the old appendix's wording, which the paper keeps; the ranges are in the statement. The expansion is not one of the marked W16 additions. | None. |
| 8 | Small-ball proof: independence across coordinates and of the Gaussian sequence from $V$ left implicit | take in part | The law is stated "given $V$", which covers the second point. | Added "we use this representation independently in each coordinate". |
| 9 | Score-events proof: the intermediate bounds $1/16$ and $1/8$ are not shown | leave | The bounds used ($\le1/4$) are the ones the statement needs; no content is lost. | None. |
| 10 | Thresholds at the end of the proof are written with $x$, which depends on the truth; $x\le n$ left implicit | take | The thresholds must be free of the truth for uniformity. | The threshold is $4C_1'n^{1/(2r)}\log(2n)\le n/2$, with the sentence that $4\kappa'^{-1/r}n^{1/(2r)}\le x\le4C_1'n^{1/(2r)}$ makes every threshold free of the truth. |
| 11 | Last sentence on the prior: the data hypotheses are not restated | take | One clause. | "Under Assumptions A and B and $V^*\le\bar V$, the bound of Theorem 1 therefore holds ...". |
| 12 | The asymptotic $\sim3\kappa n^{-1/2}$ of the window mass at $\kappa'=4\kappa$ is not given | leave | The exact formula for general $\kappa'$ is given and contains it. | None. |
| 13 | The main text cites the mixture subsection for properness at every $\sigma_0$; the subsection is at $\sigma_0=1$ | take | One sentence closes it. | Added: by the reduction, properness holds at every fixed $\sigma_0>0$. |
| 14 | $G_n'$ (reduction) versus $G_n$ (proof, prior subsection) | take | The reset was implicit. | The reduction says the prime is dropped; the prior subsection says its $G_n$ is the model's prior before the reduction. |
| 15 | Width proof: $u$ must be $D\delta$, not $D\theta$ | take | True; W16 says so. | "where now $u=D\delta$". |
| 16 | $C$ in the outline's exponents; $C_0$ used for two constants | take in part | The outline's generic $C$ is the old appendix's usage. The two $C_0$ were a real overlap. | The constant of the assembly is now $C_\ast$ (with $C=C_\ast\kappa'^{1/r}$); $C_0=r/g_r$ stays in the interpolation proof. |
| 17 | Quadratic-shift proof: $e_{j'}$ undefined | take | One clause. | Defined as the coordinate unit vector of the neighbor $j'$. |
| 18 | $t(\delta)$ (localization gauge) and $t$ (score vector) | leave | Both are the old appendix's symbols, in different subsections; one is a function of $\delta$. | None. |
| 19 | Bold labels of the outline's list | leave | They are the old appendix's own format; the paper's format wins. | None. |
| 20 | PDF bookmark of the reduction heading says "unit scale" | take | Matches the visible heading. | Bookmark string is "sigma0 = 1". |
| 21 | Two long proof paragraphs (quadratic shift, evidence) could be split | leave | They follow the old appendix's terse single-paragraph proofs. | None. |

## Tally

| Checker | Flags | Take | Take in part | Leave |
|---|---|---|---|---|
| 1 (main text) | 15 | 6 | 4 | 5 |
| 2 (appendix) | 21 | 14 | 2 | 5 |
| Total | 36 | 20 | 6 | 10 |
