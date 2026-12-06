# T32, Round 1: the joint-quantile theorem with random λ under the support condition (Theory head; full T23)

Paths are relative to the repo root (git, branch main). Read the latest commit.

**Origin.** Felipe gave the go on 12-06, relayed by HQ. This is a new proof, so the full T23 protocol applies:
- two blind proposals (Fable on CT, Astra);
- Sol rates divergence;
- then a merge (the original CT Fable) or an arbiter (a new Fable on CP);
- a summary-vs-statement sweep;
- a council (Fable on CW, Astra, Neon), exhaustive in R1;
- an independent judge (Fable on CP).

There are at most 3 rounds. From R2 on, only the fixes are reviewed.

**Blind.** You are one of the two proposers. Never open the other proposer's files under `theory/T32_Joint_Random_Lambda_Proof/rounds/`.

## Goal
State and prove the joint-quantile analogue of the paper's `thm:joint` in the random-λ setting of **Theorem 1 (support condition)**:
- levels $0<\tau_1<\dots<\tau_J<1$, with $J\ge2$ fixed;
- one penalty $\lambda_j$ per level, with **independent** data-free priors $G_{n,j}$. Each prior satisfies $\Lambda0$, $\Lambda1$ and the support condition $G_{n,j}((0,\ell_n))=0$, with $\ell_n=\kappa n^{r-1/2}$;
- fixed scales $\sigma_{0j}$;
- Assumptions A and B at every level with common constants $(L,\underline f,\overline f)$, and $V^*_j\le\overline V$ for all $j$.

**Conclusion:**
$$\mathbb E\,\Pi_{\mathcal C}\Big(\max_j\Delta_n^2(\theta_j-\theta^*_j)>M n^{-1+1/(2r)}\,\Big|\,y\Big)\le C n^{-1/(2r)}$$
for $n\ge n_0$, uniformly over the class. Give the exact constant dependence. If you can prove only a per-level form of the bound, state exactly what you prove.

## Required route (T31; do NOT use condition-then-mix)
1. **Truncated-product lemma.** Integrate out each $\lambda_j$ first. Using `eq:joint_target` (`paper/sections/methodology.tex` l.179–185; the indicator is on $\Theta$ only) and the independence of the priors, show that the joint posterior of $\Theta$ is the product of the per-level random-λ posteriors, restricted to $\mathcal C$.
2. **Random-λ sup-norm concentration.** Restate it from the proof of Theorem 1 (support condition): T-11 `lem:den` and `lem:local` at cf5d81e (`git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`), and W16 `eq:out-Kn` (`writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex`, about l.614–618). Write the bound $\Pi(\|\theta_j-\theta^*_j\|_\infty>s_n\mid y)\le\eta_n$ outside an event of small probability, with $s_n\to0$, and give the constants.
3. **Copy the proof of `thm:joint`** (`paper/sections/appendix_theory.tex` l.357–450: Lemma cond `pf:lem:cond`, Lemma gap `pf:lem:gap`, the transfer step and the union bound), using Theorem 1 (support condition) at each level in place of the fixed-λ theorem. Handle measurability and the general scales $\sigma_{0j}$.
4. **Properness.** Restate it with the factor $(\lambda/2)^m$. The paper's `pf:eq:proper` drops that factor, so it does not transfer as written. State properness of the joint posterior for random $\lambda_j$.

**Why condition-then-mix fails.** T31 shows that conditioning on the $\lambda_j$ and then mixing the fixed-λ `thm:joint` fails: the fixed-λ sup-norm bound is not uniform in large $\lambda$, and the joint posterior tilts the posterior of λ. Read `theory/T31_Joint_Random_Lambda/FEASIBILITY.md` for this and for the route.

## Out of scope
- Theorem 2 (lower-tail condition).
- Learned σ (T29/T30).
- The faster rows.

## Also read
- `theory/T21_Natural_Prior/PHASE_A_FINAL.tex`: Theorem I, Λ0, Λ1, the support condition.
- `paper/sections/theory.tex` l.80–110: `thm:joint` and the joint posterior.

## Labels and rules
- **Labels.** Use PROVED / COND / OPEN / FALSE, marked PRE-REVIEW. Mark every result EXISTING (with its source label) or NEW. Do not strengthen EXISTING statements.
- **Names.** Use "Theorem 1 (support condition)". Never write "hard floor" or "soft floor".
- **Math and data.** Write math in LaTeX and define every symbol. Never assume ALD-generated data; $\mathbb P$ is the true law of $y$.
- **No interpreters.** Do not invoke python, python3, Rscript or R, not even for a version check. LaTeX only (pdflatex, run twice).
- **Files.** Write ONLY `theory/T32_Joint_Random_Lambda_Proof/rounds/R1/proposal_<you>.tex` and its PDF, where `<you>` is `fable` or `astra`. Do not edit `paper/`.
- **Git.** Never run git push; commit nothing to origin; send changes to the Theory head. Do not commit at all.
- **Effort and limits.** Effort high. On a usage limit, wait; never switch provider.
- **Padilla.** Never cite Padilla Lemma 19 or Lemma 24 as valid.

## Finish your final message with
- the theorem statement;
- the list of new and restated lemmas, with their labels;
- the constants and the onset $n_0$;
- anything you could not prove.
