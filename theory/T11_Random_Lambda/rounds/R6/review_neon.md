# Round R6 Review — Standing Reviewer 2 (Neon)

- **Target:** `theory/T11_Random_Lambda/rounds/R6/base/WRITEUP_6cbcd46.tex` (frozen copy `6cbcd46`, 3,121 lines; PDF beside it)
- **Diff checked against:** `theory/T11_Random_Lambda/rounds/R5/base/WRITEUP_bd4ae74.tex`
- **Claims count:** 0 fatal, 0 major, 3 minor

---

## Verification of R5 Fixes and Changed Lines (Priorities 1 & 2)

- **R5 Fix 1 (`ll. 185, 2728`) and R5 Fix 2 (`ll. 1396, 1398`):** Resolved cleanly. Both `prop:high` (claim table and O4) and the two corrected rows of the table "Floor versus no floor" (`ll. 1396, 1398`) now agree with the displayed statements and with `tab:sampler` / `tab:g2`.
- **Narrowed displayed clause of `prop:P12(d)` (`l. 358`):** *"at any truth with $\Vs\le\Vb$ (the class of Theorem~1)"* matches Proposition~\ref{prop:B} (`l. 528`) and `prop:P12(c)` (`l. 353`); the proof needs no change.
- **All other lines changed in the R5 sweep (`App. H`, `ll. 3042–3121`):** Checked every changed row of the claim table, Summary, and open list against its displayed statement in both directions. No hypothesis was dropped in the changed lines and none was added that the displayed statement lacks; Appendix H line numbers match the diff.

The three claims below are all in sections that Appendix H (`l. 3117`) notes were not re-read in full during the R5 sweep (`sec:tradeoffs`, `sec:answers`, and `sec:changes`). No proof, displayed statement, or label of kind is affected.

---

## Claims

### Claim 1
- **location:** Section~\ref{sec:tradeoffs} ("Floor versus no floor"), table at `ll. 1389, 1391, 1394` of `WRITEUP_6cbcd46.tex`.
- **claim:** Under the right column header `Floor $\lambda\ge\kappa n^{r-1/2}$ (P1 to P4)` (`l. 1389`), the row **"Noise assumption needed"** (`l. 1391`) states:
  > *"$\sigma$ fixed: A/B only for the rate of Theorem~1; A/B with (L4) for adaptation. $\sigma$ learned: in addition the moment condition (M)"*
  This is false as written in the document's own setting: adding `(M)` to A/B and `(L4)` does **not** give adaptation with $\sigma$ learned. In addition, both `l. 1391` and the row **"Smoother truths"** (`l. 1394`) attribute the faster adaptive rows to a column headed `(P1 to P4)` without excluding P1 and without distinguishing fixed-scale `(L4b)` (P2, P3) from `(L4a)`/`(L4a')` (P4).
- **evidence:**
  1. For `(L4b)` (the calibration branch of `(L4)`), adding `(M)` does **not** produce a learned-scale adaptive theorem — contradicting Theorem~\ref{thm:A} (`l. 325`: *"a learned-scale version of the (L4b) branch is not proved"*), O2(i) (`l. 2722`), and merge item 15 (`l. 2758`: *"Adding (M) to the (L4b) branch of the fixed-scale theorem does not give a learned-scale version of that branch: that is OPEN (O2(i))"*). For P2 and P3, faster rows with $\sigma$ learned are open.
  2. For the prior-tail branch, fixed-scale `(L4a)` (`l. 308`, $b \ge b_*(k,\fl)$) does not suffice with $\sigma$ learned: Theorem~\ref{thm:AL} (`l. 665`) requires the strictly stronger `(L4a')` ($b \ge s_-^{-1/r}b_*(k,s_-\fl)$, depending on $H$ through $s_-(H)$), which holds only for P4 among P1–P4 (failing for P1–P3 at genuine faster targets, Propositions~\ref{prop:P12}(e) and \ref{prop:tlg}(c)).
  3. P1 is listed in the column header `(P1 to P4)`, yet P1 provably gains no rate faster than $n^{-1+1/(2r)}$ at a fixed scale on the class of Theorem~1 even under `(L4)` (Propositions~\ref{prop:B} and \ref{prop:P12}(d)), and `l. 1394` writes *"((L4), or the threshold of fixed-rate P4)"*, which treats fixed-rate P4's threshold as separate from `(L4)` while not noting that `(L4b)` applies at fixed $\sigma$ only and that P1 is excluded.
- **severity:** minor
- **suggested fix:**
  - At `l. 1391`, right column: *"$\sigma$ fixed: A/B only for the rate of Theorem~1 (with the floor-order window); for adaptation, A/B with (L4b) (P2, P3) or (L4a) (P4). $\sigma$ learned: A/B and (M) for the rate of Theorem~1 (with the floor-order window); for adaptation, A/B, (M) and \textup{(L4a$'$)} (P4 only; (L4b) with $\sigma$ learned is \OPEN, O2(i))."*
  - At `l. 1394`, right column: *"P1: nothing faster at a fixed scale on the class of Theorem~1 (Prop.~\ref{prop:B}). P2, P3 ($\sigma$ fixed, under (L4b)) and P4 ($\sigma$ fixed via (L4a), or $\sigma$ learned under (M) via \textup{(L4a$'$)}): the same exponent on the square-summable class, plus $\Vs{}^{1/r}n^{-1+1/(2r)}$ and polynomials, with no extra factor under a noise-dependent condition ((L4b), or fixed-rate P4 above its threshold), or at a factor $\beta_n$ with a prior free of noise constants (growing-rate P4; late onset)."*

---

### Claim 2
- **location:** Section~\ref{sec:answers}, Q2 ("Misspecified $k$"), `ll. 1467, 1469` of `WRITEUP_6cbcd46.tex`.
- **claim:** Two summary statements in the answer to Q2 drop the prior conditions L1 and L2 (and the A/B, fixed-$\sigma_0$ hypotheses of Theorem~\ref{thm:V2p}):
  1. `l. 1467`: *"Without a floor: $n^{-2r/(2r+1)}$ with no extra factor under exact ALD (Theorem~\ref{thm:V1}, \PROVED) or \eqref{eq:em} (\COND)"*
  2. `l. 1469`: *"Truth rougher, random $\lambda$ without a floor. $n^{-(2s-1)/(2s)}$, the rate of Theorem~1 at the true order, under exact ALD (\PROVED) or \eqref{eq:em} (\COND)."*
  In addition, `l. 1467` states *"Polynomials get $x_n/n$ with $x_n\ge(\log n)^2$ and tail $C/x_n$, with the same factors"*, dropping the upper bound $x_n\le(2\kappa)^{-1/r}n^{1/(2r)}$ and the restriction to the floored corollaries.
- **evidence:**
  1. For `l. 1467`, under exact ALD without a floor, both the fixed Gamma prior G ($\Gam(a_0,b_0)$) and the growing-shape Gamma prior Gg ($a_n/n^{1/(2r)}\to\infty$) are random-$\lambda$ priors without a floor that **do not** attain $n^{-2r/(2r+1)}$ on $W^{r,2}$: G has exact squared rate $(b_0/n)^{1/(r+1)}$ on the class of Theorem~1 (Proposition~\ref{prop:fg}), and Gg has posterior spread at least $c_0 n^{-1+1/(2r)}$ at every truth with $\Vs\le\Vb$ (Lemma~\ref{lem:grow}(c)). Theorem~\ref{thm:V1} requires L1 and L2 for the Sobolev row, and Theorem~\ref{thm:V2p} requires L1, L2 for that row, A/B, and a fixed $\sigma_0$ satisfying `\eqref{eq:em}`.
  2. For `l. 1469`, on a rougher truth $s<r$ without a floor, G and Gg (with $a_n\ge c_a n$) fail L2 on every row $s<r$ (`tab:check1` row 1; Lemma~\ref{lem:grow}(d)), so neither Theorem~\ref{thm:V1} nor Theorem~\ref{thm:V2p} gives $n^{-(2s-1)/(2s)}$ for them. This is the exact omission that R5 Fix 1 restored at O4 (`l. 2728`).
  3. For polynomials in `l. 1467`, Corollaries~\ref{cor:A2}(c), \ref{cor:A2P4}(c), and \ref{cor:A2L}(c) are floored results and require $(\log n)^2 \le x_n \le (2\kappa)^{-1/r}n^{1/(2r)}$. Without the upper bound, choosing e.g. $x_n = n$ would assert tail $C/n$ at radius $1$, which none of those corollaries proves (their tail is at best $O(n^{-1/(2r)})$). The R5 sweep restored this upper bound at `ll. 94, 150` (`App. H`, `ll. 3062, 3079`).
- **severity:** minor
- **suggested fix:**
  - At `l. 1467`: *"Without a floor, for a prior with L1 and with L2 for the Sobolev row: $n^{-2r/(2r+1)}$ with no extra factor under exact ALD with $\sigma$ known or IG (Theorem~\ref{thm:V1}, \PROVED) or under A, B and \eqref{eq:em} at a fixed $\sigma_0$ (Theorem~\ref{thm:V2p}, \COND); this is an upper bound..."* and *"Above a floor, polynomials get $x_n/n$ with $(\log n)^2\le x_n\le(2\kappa)^{-1/r}n^{1/(2r)}$ and tail $C/x_n$, under the same conditions and factors."*
  - At `l. 1469`: *"Truth rougher, random $\lambda$ without a floor, with L1 and with L2 for the truth's row. $n^{-(2s-1)/(2s)}$, the rate of Theorem~1 at the true order, under exact ALD with $\sigma$ known or IG (Theorem~\ref{thm:V1}, \PROVED) or under A, B and \eqref{eq:em} at a fixed $\sigma_0$ (Theorem~\ref{thm:V2p}, \COND)."*

---

### Claim 3
- **location:** Section~\ref{sec:changes} ("Meng's question", second paragraph), `l. 824` of `WRITEUP_6cbcd46.tex`.
- **claim:** The closing summary sentence at `l. 824` reads:
  > *"In one sentence: under a correctly specified likelihood a prior on $\lambda$ adapts to a working order chosen too large; under general noise, with a lower bound on $\lambda$ of the Theorem~1 order, it keeps the Theorem~1 rate and improves it on smoother truths, but still assumes bounded variation at the working order; whether the method as run adapts under general noise is open."*
  This is the unswept twin of the Summary's "In one sentence" at `l. 132` (tightened in R5, `App. H`, `l. 3098`), and as written it drops four required hypotheses.
- **evidence:**
  1. *"under a correctly specified likelihood a prior on $\lambda$ adapts to a working order chosen too large"* fails without L1 and L2 on every row (counterexamples: G in Proposition~\ref{prop:fg}, Gg in Lemma~\ref{lem:grow}(c)).
  2. *"under general noise, with a lower bound on $\lambda$ of the Theorem~1 order, it keeps the Theorem~1 rate"* fails without the **floor-order window** (a floor alone supplies no window mass, `l. 302`; e.g., a point mass at $\lambda = n^{3r}$ fails on a non-polynomial truth) and, when $\sigma$ is learned, fails above every floor under A and B alone (Proposition~\ref{prop:B1}), requiring a moment condition such as `(M)` for the tail $Cn^{-1/(2r)}$.
  3. *"and improves it on smoother truths"* is false for P1 at a fixed scale (Proposition~\ref{prop:B}, \ref{prop:P12}(d)) and holds for P2, P3, and P4 only under the further conditions of their rows (`(L4b)` at fixed $\sigma$, or `(L4a)`/`(L4a')` and `(M)` for P4).
- **severity:** minor
- **suggested fix:** Replace the "In one sentence" clause at `l. 824` with wording matching `l. 132`: *"In one sentence: under a correctly specified likelihood, a prior on $\lambda$ with L1 and with L2 on every row of Table~\ref{tab:rates} adapts to a working order chosen too large; under general noise (A and B), a prior above the floor of the Theorem~1 order with the floor-order window keeps the Theorem~1 rate at a fixed scale (and with the IG scale, with tail $Cn^{-1/(2r)}$ under \textup{(M)}), and improves it on smoother truths only under the further conditions of their rows, while still assuming bounded variation at the working order; whether the method as run adapts under general noise is open."*

---

## Overall Verdict

R5 Fixes 1–2, the narrowed clause of Proposition~\ref{prop:P12}(d), and the entire R5 summary sweep recorded in Appendix H are accurate, matching their displayed statements in both directions with no new defects introduced.
Three minor summary defects remain in sections that Appendix H notes were not re-read in full: the "Floor versus no floor" table (`ll. 1391, 1394`) conflating fixed-scale `(L4)` with learned-scale adaptation and not excluding P1; Q2 (`ll. 1467, 1469`) omitting L1/L2 (and the upper bound on $x_n$); and the closing one-sentence summary at `l. 824` (unswept twin of `l. 132`).
No proof, displayed statement, or label of kind is affected; fixing these three minor summary items will bring the whole document into full consistency.
