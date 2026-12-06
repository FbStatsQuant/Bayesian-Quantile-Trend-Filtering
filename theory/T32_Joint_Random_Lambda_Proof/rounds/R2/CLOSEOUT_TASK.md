# T32 close-out task (after the R2 judge; there is no round 3)

You are a fresh Fable 5.2 on Claude Personal, at effort high, and you write the close-out. Your input is `rounds/R2/merged.tex`. Write the final note `theory/T32_Joint_Random_Lambda_Proof/FINAL.tex` and compile it to `FINAL.pdf` with pdflatex, two passes, until every reference resolves. Then write `rounds/R2/closeout.md`: a change log mapping each item below to its line ranges in FINAL.tex.

## Apply exactly these items, and nothing else

### J: the judge's fixes
Apply Y1–Y4 from `rounds/R2/rulings.md` §5 (at l.389, 403, 467, 572 and 598). Use the replacement text exactly as the judge gives it.

### H3: source note at l.79
At the end of the sentence about the W17 working-tree edits, add: "W17 was later committed (`1fef7e3`); it also changed `appendix_theory.tex`, removing `pf:lem:cond` and `pf:lem:gap`. Lemmas cond and gap are complete here (H1)."

### H4: sign-off status labels
These are the Theory head's sign-off edits, which rulings.md §6 allows.
- **PRE-REVIEW wording.** Remove it from the header (l.68 and l.75), from the check-list intro (l.589) and from every status tag.
- **New review statement.** Replace that wording with: "Reviewed: R1 exhaustive council (Fable, Astra, Neon) and judge; R2 fixes-only council (Fable CP, Astra, Neon) and judge; close-out checked by one independent checker."
- **Labels.** Set every result's label to the one in rulings.md §6. Upgrade nothing beyond that table.
- **`cor:raw`.** Tag it "NEW, PROVED; added at close-out (HQ order); checked by the close-out checker only".

### H1: provenance note
Append this to the status lines of Lemma cond (`lem:cond`) and Lemma gap (`lem:gap`): "The source proof was removed from the paper in W17 (commit `1fef7e3`); the statement and proof here are complete as written." Change no mathematics. The judge confirmed H1 in rulings.md.

### H2: corollary in raw coordinates
Ordered by Felipe via HQ. Add it directly after Theorem J, label it `cor:raw`, and tag it NEW, PROVED. This corollary is the statement the paper will use.

**Setting.** This is the paper's Theorem 1 (`thm:contraction`, `paper/sections/theory.tex` l.52–78 in the working tree), applied at every level:
- Each level $j$ has a fixed working scale $\sigma_{0j}>0$. The scales may differ across levels; this matches the per-level $\sigma_j$ of the joint sampler, `eq:joint_target`.
- Each level has a raw penalty $\lambda_{{\rm raw},j}$: the $\lambda$ of the paper's `eq:post-random`, at level $j$.
- The raw penalties are independent across levels. Each has the same law $G_n$, and $G_n$ satisfies the paper's ($\Lambda0$), ($\Lambda1$) and support condition with the paper's constants $\kappa$, $\kappa'$, $B_1$ and $n_1$. Here $\ell_n=\kappa n^{(2k+1)/2}$ is on the raw scale.
- Assumptions A and B hold at every level, and $V^*_j\le\bar V$.

**Conclusion.** The bound of Theorem J holds. Its unit-scale constants are $\kappa_T=\kappa\min_j\sigma_{0j}$, $\kappa'_j=\sigma_{0j}\kappa'$, $B_{1j}=B_1$ and $n_{1j}=n_1$.

**Proof, about two lines.** Show that the law of the unit-scale penalty $\sigma_{0j}\lambda_{{\rm raw},j}$ satisfies:
- $\Lambda0$;
- the support condition at $\kappa_T$, since $\sigma_{0j}\lambda_{\rm raw}\ge\sigma_{0j}\kappa n^{r-1/2}\ge\kappa_T n^{r-1/2}$;
- $\Lambda1$ with $(\kappa'_j,B_1,n_1)$: the window $[\kappa_T,\sigma_{0j}\kappa']n^{r-1/2}$ contains the image of $[\kappa,\kappa']n^{r-1/2}$; also $\kappa'_j\ge\kappa_T$, and $d_n=n^{1/(2k+2)}$;
- independence across levels.

**Remark.** When all $\sigma_{0j}$ are equal to $\sigma_0$, $\kappa_T=\sigma_0\kappa$ and $\kappa'_j=\sigma_0\kappa'$ for every $j$. This is exactly the unit-scale form of the paper's prior.

**Constants.** State them as in Theorem J:
- $M=\max_j\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$;
- $C=\sum_j(2C_{I,j}+c_{S,j})$, free of the $\tau_j$ (it depends on $J$);
- $n_0$ as in Theorem J's item (iv): it depends on the levels only through their smallest spacing.

Also update the Summary to point to `cor:raw` as the paper-facing statement, and retitle the note "T32: final (close-out of Round 2)". Leave every other line unchanged.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX (MiKTeX) only.
- **Files.** Write only FINAL.tex, FINAL.pdf (with its LaTeX auxiliary files) and `rounds/R2/closeout.md`.
- **Git.** Do not commit. Never run git push.
- **Padilla.** Never cite Padilla Lemma 19 or Lemma 24 as valid.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.
