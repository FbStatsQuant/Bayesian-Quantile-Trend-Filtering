# T21-LT-CHECK: review log

**Task:** `AUDIT_TASK.md`, step 2. **Date:** Sat 2026-12-05.

**Auditors.**
- Fable = Fable 5.2 on claude-personal. Report: `report_fable.md`.
- Astra = GPT-6.2 Astra on codex. Report: `report_astra.md` (commit `ccfd390`).

**Procedure (Felipe's rule; T23a).** Both audited everything blind. Fable then read Astra's report and ruled on every point where the two disagree, with a one-line reason. There is no council and no judge: this is a verification task, not a proof.

**Blindness.** `report_fable.md` was complete before `report_astra.md` was opened. It has not been edited since.

**How each point was ruled.** I recomputed every number of Astra's that differs from mine, and checked each cited line in the source file, before ruling. "Both valid" means that the two answers are different correct choices and the ruling picks one for the dossier.

**Symbols used below.** $k=2$ is the working order, $r=k+1=3$, $n>r$ the sample size, $d_n=n^{1/(2r)}$. $\kappa>0$ is a fixed constant and $\ell_n=\kappa n^{r-1/2}$ the rate-level penalty. $G_n$ is the prior law of the unit-scale penalty and $p_n=G_n((0,\ell_n))$. $\Lambda1$ asks for fixed $(\kappa',B_1,n_1)$ with $G_n([\ell_n,\kappa'n^{r-1/2}])\ge e^{-B_1d_n}$ for $n\ge n_1$. $a_n=n\log(en)$. $\psi(x)=x-1-\log x$, so $\psi(\tfrac12)=\log2-\tfrac12=0.1931$. P5 is $\mathrm{Gamma}(a_n,a_n/(2\ell_n))$; P6 is the ramp-Pareto law with knee $2\ell_n$ and $\alpha=1$; the linear-shape Gamma is $\mathrm{Gamma}(c_an,c_an/(2\ell_n))$ with fixed $c_a>0$. $b(\kappa)=\liminf_n(-\log p_n)/n$. $H$ is the level of the lower-tail condition and of (T)$(H,t)$. $V^*=n^{r-1}\lVert D^{(r)}\theta^*\rVert_1$ for the truth $\theta^*$.

## Result

**The two audits agree on every verdict.** Both find: the truth class and the likelihood conditions PROVED in all 66 cells; $\Lambda0$, $\Lambda1$, the lower-tail condition in its strong form and at every level $H$ PROVED for P5 and P6; the linear-shape Gamma covered at level $H$ exactly for $H<c_a\psi(\tfrac12)$; learned $\sigma$ with P5 or P6 a gap with no theorem; no ED job needed.

**There are nine disagreements.** Three are about a status label (rows 1, 5, 6), three about which valid constants to print (rows 2, 3, 4), one about how to lay out the table (row 7), one about a DC1 number (row 8) and one about which source to cite (row 9). None changes a verdict.

**After the rulings the GAP list has one item:** learned $\sigma$ with P5 or P6. My G1, G2 and G3 are withdrawn as gaps (rows 1, 5 and 6).

## Disagreements

| # | Point | Fable | Astra | Ruling | One-line reason |
|---|---|---|---|---|---|
| 1 | Status of the explicit $\Lambda1$ triples $(\kappa',B_1,n_1)$ for P5 and P6 | GAP (documentation): the sources say "for large $n$" and print no $n_1$; closed by hand | PROVED: "a conservative specialization of the cited window bound" | **Astra: PROVED** | Two blind derivations from the same sourced bound agree, and the step is one line of arithmetic; the dossier prints that line because no source does. |
| 2 | Value of the triple for P5 | $(4\kappa,\,1,\,r+1)$ for every $k\ge1$; $B_1=\log2$ also works | $(4\kappa,\,\log2,\,4)$ at $k=2$ | **$(4\kappa,\log2,4)$ at $k=2$**; in general $n_1=r+1$ | Both valid; $\log2$ is the smaller $B_1$ and both auditors verified it (window mass $\ge\tfrac12$ for $n\ge4$; I get $\ge0.5587$ already at $n=3$). |
| 3 | Value of the triple for P6 ($\alpha=1$) | $(4\kappa,\,1,\,r+1)$; $B_1=\log2$ by the exact window mass | $(4\kappa,\,\log4,\,4)$, from the printed bound $\ge\tfrac14$ | **Astra: $(4\kappa,\log4,4)$**; my sharper values go in a note | Both valid; Astra's uses only the bound printed in `prop:v6`, so it adds no new computation. |
| 4 | Value of the triple for the linear-shape Gamma | $(4\kappa,\log2,\max\{r+1,\lceil8/c_a\rceil\})$ from T-11 `lem:grow`(a); or $(4\kappa,1,\max\{r+1,\lceil5/c_a\rceil\})$ | $(4\kappa,\log2,\max\{4,\lceil\log4/(c_a\psi(\tfrac12))\rceil\})$ | **Astra** | Both valid; Astra's is the P5 argument verbatim (same $B_1$) and its onset $\lceil7.18/c_a\rceil$ is below my $\lceil8/c_a\rceil$. |
| 5 | The linear-shape Gamma at the boundary $H=c_a\psi(\tfrac12)$ | GAP: not decided in a reviewed source; my hand derivation says it fails | PROVED: "for this exact Gamma, equality fails", by the two-sided bound | **Astra: PROVED, with the two-line deduction printed** | Both auditors derived the failure blind, by the same deduction from Lemma R2.1 and the definition; it is new in this audit and is marked so. |
| 6 | Is the linear-shape Gamma a gap? | GAP G3: no displayed $\Lambda1$, no ruled $c_a$, coverage of the designs conditional | PROVED; "application to an unspecified slope and scale is conditional" | **Astra: not a gap**; my three points stay as cautions | Every statement about the example is proved; a missing default for $c_a$ is a choice, not a missing proof. |
| 7 | Where the empirical numbers sit in the table | Inside the PROVED rows, as a last column | Separate rows with status EMPIRICAL | **Astra's layout** | The claim for every $n$ and an observation at finite $n$ are different items, so each gets exactly one status. |
| 8 | DC1's $V^*=157.92$ for S at $n=256{,}000$ | Flagged: it exceeds the proved bound $16\pi^2=157.914$; do not quote | Printed in the table with no flag (only the VS cancellation is noted) | **Fable** | $V^*\le16\pi^2$ is proved for every $n$, so a printed $157.92$ is rounding error; the dossier quotes DC1 only for $n\le64{,}000$. |
| 9 | Source cited for $\Lambda1$ of the linear-shape Gamma | T-11 `lem:grow`(a), l.966, and `tab:verif` row 8, l.646 | The Chernoff argument in the proof of `prop:v5`, l.583–584 | **Astra's for the constants; `tab:verif` l.646 for the label** | The ruled triple of row 4 comes from the Chernoff bounds, so that is the citation that matches it. |

## Points raised by one auditor only

These are not disagreements: the other report is silent. Each was checked against its source before being admitted to the dossier.

| # | Point | Raised by | Checked against | Enters the dossier? | Reason |
|---|---|---|---|---|---|
| S1 | BRIEF v1.2 and the W11 matrix predate the sign-off of `APPX1_FINAL.tex`; they still say "pre-review" and "not landed" | Fable | commits `a175866`, `74d7e00`, `f648ec7`; `ROUND_LOG.md` l.338–346 | Yes | The writer must cite the final file; Astra cites the two older documents without this caveat. |
| S2 | The right panel of `dc1_plots.pdf` has a clipped title that reads "M = 100" | Fable | the PDF; the plotted maximum $1.028$ matches the $1000$-draw table | Yes | It would misstate the run if the figure were reused. |
| S3 | For P5 the primary (T) pair is empty at practical $n$: at the Gaussian median with $\sigma_0=0.15$ the condition at level $H=4.333$ cannot start before $n\approx6.3\times10^6$ | Fable | `prop:v5`(f), l.576–580; arithmetic rechecked today | Yes, marked single-auditor hand arithmetic | It decides which pair the document should print. |
| S4 | A sufficient onset for the condition at level $H$, in terms of $D_0$; and $D_0$ has no numerical value in any source | Fable | `lem:forms`(b), l.186; T-11 l.1157 | Yes, as a limit | It tells the writer that $n_S(H)$ cannot be printed as a number. |
| S5 | For a Gamma prior with mean $2\ell_n$ and shape $a_n$: the strong form holds iff $a_n/n\to\infty$ | Fable | `lem:gamlow`, l.374–383 | Yes, marked single-auditor | It places P5 and the linear-shape Gamma in one family. |
| S6 | The SF pilots use $\sigma_{\rm or}(n)$, one value per size, while the theorem fixes one $\sigma_0$ | Fable | `APPX1_FINAL.tex` l.128 | Yes | A scope sentence. |
| S7 | Errors with no finite mean check loss (Cauchy) satisfy A and B but no (T) | Fable | standard fact; not in a reviewed source | Yes, marked as not sourced | It shows what does not generalise. |
| S8 | Cross-checks of DC1 against the analysis (mean, standard deviation, Chebyshev bound) | Fable | DC1 `RESULT.md` l.63–71 | Yes, short | They tie the empirical row to the proved row. |
| S9 | Three optional ED jobs (numerical $h_\tau$; DC1 for the other cells; a sharper mixed-normal radius) | Fable | n/a | Yes, marked optional | No status depends on them; the head decides. |
| S10 | Table 2 of `APPX1_FINAL.tex` prints $0.1329$ where $h_\tau=0.13298$ | Fable | l.120 against l.416 | Yes, as a trivial note | The admissible levels lie above $h_\tau/\sigma_0$, so the figure should be rounded up. |
| S11 | One radius, $\overline V=8378$, serves all 66 cells | Astra | `tab:V`, l.321–326 | Yes | Correct: it is the largest certified entry. |
| S12 | A third (T) pair from the exact $p$-th moment $K$; $K\le0.3609$ at the Gaussian median | Astra | `APPX1_FINAL.tex` l.386–391, l.423 | Yes, one line | Correct and sourced; it gives $H=3.783$ at $\sigma_0=0.15$. |
| S13 | $n_1=4$ certifies only $\Lambda1$; the theorem's onset $n_0(H)$ is separate | Astra | `thm:II`, l.338–342 | Yes | Correct, and it prevents a misreading of the triples. |
| S14 | Where each assumption enters the proof (conditioning, evidence envelope, window, level $H$) | Astra | `PHASE_A_FINAL.tex` l.289–342 | Yes, short | Correct; the writer needs it for the dependence graph. |
| S15 | A worked example for the linear-shape Gamma: $c_a=1$, $\sigma_0=1$, $H=0.16$ is usable; at $\sigma_0=0.15$ the interval is empty | Astra | agrees with my thresholds $c_a>0.689$ and $c_a>4.59$ | Yes | Correct: $0.13298<0.16<0.19315$. |
| S16 | The generator lines for independence (`simulate_data`, l.150–170) | Astra | `method/individual/Individual_Sampler_PMALA_Augmented.R` l.149–170 | Yes | Confirmed by reading; the noise ids are `Normal`, `Beta`, `Mixed`. |

## What the rulings change in my own report

`report_fable.md` stays as written, as the blind record. The dossier differs from it in these places:
- G1, G2 and G3 are no longer gaps (rows 1, 5, 6); the GAP list keeps only learned $\sigma$.
- The printed triples are Astra's: P5 $(4\kappa,\log2,4)$, P6 $(4\kappa,\log4,4)$, common $(4\kappa,\log4,4)$ (rows 2, 3).
- The table has separate EMPIRICAL rows (row 7).
