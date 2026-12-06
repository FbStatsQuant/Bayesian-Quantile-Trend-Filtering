# T32 R1 pre-council statement sweep

**PRE-REVIEW.** This file is support only (OWNER_RULES P4). It checks statements, labels and citations. It proves nothing and does not check any proof. Nothing here is a council check.

- **Inputs:** `merged.tex` (588 lines) and `unification.md`, both at commit `0d0f30b`.
- **Sources read:**
  - T-11 with `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`.
  - Paper with `git show 4257cdc:paper/sections/{theory,methodology,appendix_theory}.tex`.
  - W16 `THEOREM1_PROOF.tex` in the working tree. It matches `f2be79b` (empty `git diff f2be79b`, clean status).
  - T21 `PHASE_A_FINAL.tex` and T31 `FEASIBILITY.md`, both clean in the working tree.
- **Also confirmed:**
  - `paper/sections` is identical between `a180436` and `4257cdc` (empty diff).
  - In the W17 working tree, `theory.tex` no longer contains `thm:joint`, `eq:joint-fixed` or "Scope", and `appendix_theory.tex` is unmodified. This matches the claim in the sources box and in unification §3.
- **Severity scale:** **M** = must-fix; **S** = should-fix; **N** = nit or information.

## 1. Summary vs statement

| # | Sev | Where | Finding | Suggested fix |
|---|---|---|---|---|
| S-1 | **M** | §1 Summary, l.92 | "$M$ is the largest single-level constant". In the note's own notation the single-level constants are $M_{I,j}$ (level-wise constants, l.421; table, l.519). But \eqref{eq:MC} sets $M=\max_j\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$, so the summary drops the scale factor. A reader would take $M=\max_jM_{I,j}$, which is a different constant. The paper's proof uses the same phrase only because there $M^{(l)}$ already contains the factor. | Write "the largest single-level constant in original units, $\max_j\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$". |
| S-2 | S | §1 Summary, l.92 | "$C$ is twice the sum of the single-level tail constants plus the probability of one exceptional event per level". In fact $C=\sum_j\{2C_{I,j}+c_{S,j}\}$, and $c_{S,j}$ is the constant in $\pr(\Omega_j^c)\le c_{S,j}n^{-1/(2r)}$, not a probability. | Write "plus the constant $c_{S,j}$ of the bound $c_{S,j}n^{-1/(2r)}$ on the probability of one exceptional event per level". |
| S-3 | S | §1 Summary, l.92 | The onset is said to depend "on the smallest spacing of the levels and on the single-level onsets". This omits the window onsets $n_{1j}$ and the constants (items (i)–(ii)). It also omits the caveat of item (iv): $n_0$ may depend on each $\tau_j$ through $n_{I,j}$. The deferral "(Theorem J states this exactly)" avoids a contradiction, but the summary reads as "levels enter through the spacing only". | Add "and possibly on each $\tau_j$ through $n_{I,j}$ (check-list item 7)". |
| S-4 | **M** | §1 "Not proved", l.104; check list `chk:core`, l.584 | Both say three EXISTING results are used as proved and not re-derived: T-11 `lem:den`, `lem:local` and Theorem 1. The list is incomplete. Lemma 6 (`lem:eo`, W16 `eq:eo-bounds` from T-11 `lem:bias`(b)) is stated with no proof. T-11 `lem:jc` is used inside `lem:den`. `unification.md` item 10 and Sol's item 9 both include `lem:jc` and `lem:bias`, so the note and `unification.md` disagree. | Add T-11 `lem:bias`(b) (via Lemma 6) and `lem:jc` to both lists. |
| S-5 | **M** | Remark 12 (`rem:kappaj`), l.551–553 | It asserts "Theorem J holds with $\kappa$ replaced by $\kappa_j$…" and is tagged "NEW, PRE-REVIEW, single-proposer (Fable)". It has no PROVED/COND/OPEN/FALSE status, although the box (l.75) says every result carries one. Only a sketch is given, so the remark can be read as proved. | Add a status, e.g. "OPEN in this note (sketch only; not proved here)", or reword it as "not claimed", like Remark 13. |
| S-6 | S | Lemma 9 (`lem:sup`) status, l.355; `chk:core`, l.584; Summary, l.98 | Lemma 9 is labelled "EXISTING, restated … No new mathematics", yet `chk:core` lists "the restatement in Lemma 9 (the passage from $x$ to $4C_1'd_n$, the constant $c_S$)" under "derived by both proposers". The box (l.75) reserves that tag for NEW claims. Parts of Lemma 9 are not in W16 `eq:out-Kn`: the explicit $c_S n^{-1/(2r)}$ bound (W16 Step 7 only has $\pr(\Omega_G^c)\le1/x$ "for large $n$"), $n^p\eta_n\to0$, and \eqref{eq:sn-explicit} (that one is from paper `pf:lem:sup`). | Make the label say so, e.g. "EXISTING bound (W16 `eq:out-Kn`); the arithmetic for $c_S$, deterministic $\eta_n$ and $n^p\eta_n\to0$ is derived by both proposers". |
| S-7 | N | §1 Summary, l.88; title line, l.68 | The "common $\kappa$" lives in unit-scale coordinates ($G_{n,j}$ is the law of $\sigma_{0j}\lambda_{{\rm raw},j}$, l.130). With distinct $\sigma_{0j}$, the lower ends on the raw penalties, $\kappa n^{r-1/2}/\sigma_{0j}$, differ across levels. This matches W16 (l.105), T21 (l.160) and T31. T-11 `sec:sigma` (l.1408) uses the other convention ("the floor becomes $\sigma_0\kappa n^{r-1/2}$"). | In the summary, say that $G_{n,j}$ is the law of the unit-scale penalty. |
| S-8 | N | Theorem J, onset item (i), l.445 | It attributes the dependence on $(L,\fu)$ only "through $s_n$, $\eta_{n,j}$ and $n_{S,j}$". $L$ and $\fu$ also enter through $g_0$ (item (iii) names only the spacing). The list itself is complete. | Add "and $g_0$" to item (i). |

These summaries agree with their statements:

- **Constants and onset.** Title box; sources box; the summary display (l.89–91) against \eqref{eq:thmJ}; "Where each required item is" (labels of Lemmas 1, 2, 10, 11, Proposition 3 and Steps 1–3); the illustration (no display equates the $\sigma_{0j}$; $C$ matches \eqref{eq:MC}); the constants table (every row checked against \eqref{eq:consts}, \eqref{eq:s-eta} and \eqref{eq:MC}).
- **Hypotheses and check list.** "Where each hypothesis is used"; check-list items 1–9 against the remarks.
- **`unification.md`.** Rows 1–4; §2; the §3 label table (the numbering Lemma 1/2/6/9/10/11, Proposition 3, Remarks 12/13 and eq. (12) matches the counters); §4 items 1–9; §5.
- **Specific items the task asked about:**
  - The common $\kappa$ and level-specific $(\kappa_j',B_{1j},n_{1j})$ are consistent everywhere.
  - Every $\sigma_{0j}$ appears in $M$, $c_{S,j}$, the half-gap condition and the unit-scale constants.
  - The $\tau$ caveat on $n_I$ is consistent across Theorem J (iv), the table (l.520), `chk:tau` and unification row 4.

## 2. Citations

| # | Sev | Where | Finding |
|---|---|---|---|
| C-1 | S | Theorem 1 status, l.389 | The status cites T-11 `cor:A1`(a) as the EXISTING source and says the statement is copied from W16. The display of `cor:A1`(a) (T-11 l.334–335, under "fixed $M,C>0$ for all sufficiently large $n$") contains neither the uniformity clause nor the list "$M,C_I$ depend only on $(k,L,\fl,\fu,\Vb,\kappa,\kappa',B_1)$". T21 `thm:I` records (label, l.235) that both were read from T-11 `thm:A` (l.320–327) and from the proof of `cor:A1` (l.1773). Theorem J's claim that "$M$ and $C$ do not depend on the levels" rests on that "only". **Fix:** add one sentence of provenance (T21 l.235). **For check-list item 7:** T-11 `thm:A` says "$n_0$ may also depend on $\kappa,\Vb,\Upsilon$ and the onset of the hypotheses" (no $\tau$; its only $\tau$-dependence is under (L4b), which `cor:A1` does not use). The paper's `thm:main` says its constants and $n_0$ are "not on $\tau$". W16 l.704 lists no $\tau$, as the note says. |
| C-2 | N | Lemma 11 (`lem:gap`), "verbatim", l.407–415 | The text is not literally verbatim. The hypothesis drops "$0<$" in "$0<\fu<\infty$". It writes $F_i$ for $F_{y_i}$. The proof drops "because $\ts_{i,j+1}$ is a $\tau_{j+1}$-quantile". None of this changes the substance. **Fix:** say "verbatim up to notation", or restore the wording. |
| C-3 | N | Theorem 1 restatement, l.383–387 | Compared with W16 `thm:1` (l.200–206): $M$ is renamed $M_I$, the preamble "Fix $\tau$, …, $\sigma_0$" is replaced by "in a unit-scale problem", and "with these constants" is added. The status mentions only the renaming of $(L,\fl,\fu,\Vb)$. No hypothesis is dropped and no conclusion is strengthened. |
| C-4 | N | Lemma 1 status, l.184 | W16 `eq:uniform-proper` and T21 `lem:ev` bound the truth-normalized $N_\lambda(\R^n)$, which is $y$-dependent: $\le e^{\sum_i\rho_\tau(Z_i)}\int e^{-a\|c\|}dc$, or $C_{ev}e^{Q_*}$. Lemma 1 bounds $\int w_j\,d\theta$, which is $y$-free. The two are the same bound only after the factor $e^{-\sum_i\rho_\tau(Z_i)}$ and $j_n$ are taken into account. "The same bound" is fair; a half-sentence would make it exact. |

Verified with no finding (label exists, content as claimed, not strengthened, line numbers right):

| Source | Labels and lines |
|---|---|
| T-11 @ `cf5d81e` | `eq:mix` l.229–231. Properness remark l.232. `cor:A1`(a) l.334–336, proof l.1773. `sec:sigma` l.1406/1408 (reduction, constants $(L/\sigma_0,\sigma_0\fl,\sigma_0\fu)$, $\Vb/\sigma_0$, the $\max\{\sigma_0,\sigma_0^2\}$ factor). `lem:bias`(b) l.1540 (needs $n\ge2r+2$ and $r^r\le\lambda\le(n/2)^r$, matching \eqref{eq:nb}). `lem:jc` l.1550–1565. (E3) l.1575. `lem:den` l.1589–1610 ($n_D(\kappa,r)$, $\pr(\Omega_E^c)\le5/(4x)$, $C_D$ as in \eqref{eq:consts}). `lem:local` l.1616–1630 ($n_L$ depends only on $(\kappa,r,L,\fl,\fu,\Vb)$; (a), and (b) with $64/(\fl^2n\rho_n^2)$). Proof of `thm:A` l.1730–1734 (the bound behind $\eta_n$). Erratum: `hq/TODO.md` item 2 ("l.253/l.1603 … drops $m\ge2$ (read $n_D\ge r+2$)", added 12-06, "no result affected"). |
| W16 @ `f2be79b` | $\Lambda0$/$\Lambda1$/support condition l.157–172. `thm:1` l.200–206. `eq:uniform-proper` l.286, proof from l.725 (lines 731–741). `lem:den` l.493. `lem:local` l.505. Step 1 l.574–576. `eq:mix` l.582. Step 3 l.588–612. Conditions l.592. `eq:eo-bounds` l.593 ($n\ge(\kappa')^2$ at l.597). `eq:out-Kn` l.645. Step 7 l.689–704, with $M=4M_1C_1'$, $M_1$ and $A$, $C_f$ and $C_I=C_0(\kappa')^{1/r}$ exactly as quoted on l.529–531. The thresholds on l.704 list no $\tau$. |
| Paper @ `4257cdc` | `methodology.tex`: `eq:prior_theta` l.18–21 (factor $\lambda^m$), `eq:posterior` l.53–59 ($\lambda^{a_0+m-1}$), `eq:joint_target` l.179–185 (indicator on $\Theta$ only, product of $\pi_j$). `theory.tex`: `eq:joint-fixed` l.89–91, the sentence on l.92 ("every $n\ge1$ and all $\lambda_j\ge0$"), `thm:joint` l.96–106, Scope remark l.112–114 ($n^{-13/70}$). `appendix_theory.tex`: `pf:eq:proper` l.27–31 (including $\{\sigma/[\tau(1-\tau)]\}^n$), `pf:sec:reduction` l.51–53, first display of `pf:sec:joint` l.359–362, `pf:lem:cond` l.367–376, `pf:lem:gap` l.378–392, `pf:lem:sup` l.396–411, closing remark l.450. |
| T21 | `def:Lambda` l.162–170. `thm:I` l.228–234. Onset remark l.235. `lem:ev` l.243–249. The note avoids T21's "floor" names and uses "support condition" instead. |
| T31 | The route (integrate out the penalties, then truncate), the large-$\lambda$ reason (marked heuristic, as the note says), the tilt, independence, the renormalised-model exclusion, properness "every $n>r$", Lemma cond "one sentence changes", Lemma gap verbatim. All match how the note uses T31. |
| Internal | The solved form $n_b=\max\{2r+2,(r^r/\kappa')^{2/(2r-1)},4^r(\kappa')^2\}$ is equivalent to \eqref{eq:nb}. The exponents of \eqref{eq:sn-explicit} and the $r=3$ value $n^{-13/70}(\log n)^{2/5}$ check out. The numbering in `unification.md` matches the theorem counters. Theorem J's $M$ and $C$ agree with Sol's item 7. |

## 3. Scope rules

| Rule | Result | Evidence |
|---|---|---|
| Fixed $\sigma_0$ only | Pass | l.73, l.130, Theorem J, unification §5. No learned scale anywhere except "out of scope". |
| Theorem 2 (lower-tail condition) out of scope | Pass | l.73; unification §5. |
| No condition-then-mix route | Pass | l.73. Remark 13(iii) explains the exclusion and labels the large-$\lambda$ reason heuristic. Lemma 2 integrates $\Lambda$ out first. |
| No "hard floor" or "soft floor" wording | Pass | `grep -i floor` finds nothing in `merged.tex` or `unification.md`. |
| No ALD data assumption | Pass | l.116: "The data are never assumed to follow the working (asymmetric Laplace) likelihood". The class is A/B only. |
| Nothing marked council-checked | Pass | l.75, l.573, l.584; unification l.3 and item 9. Every label is PRE-REVIEW. |

## 4. Counts and must-fix list

**Counts:** 12 findings in total.

| Group | M | S | N |
|---|---|---|---|
| Summary vs statement (8) | 3 | 3 | 2 |
| Citations (4) | 0 | 1 | 3 |
| Scope rules | 0 | 0 | 0 |

**Must-fix**

1. **S-1.** In the summary (l.92), give $M$ with its scale factor, $\max_j\max\{\sigma_{0j},\sigma_{0j}^2\}M_{I,j}$, not "the largest single-level constant".
2. **S-4.** In "Not proved" (l.104) and `chk:core` (l.584), add T-11 `lem:bias`(b) (Lemma 6, which has no proof here) and `lem:jc` to the EXISTING inputs used as proved, so that both lists match `unification.md` item 10.
3. **S-5.** Give Remark 12 a status (PROVED, COND, OPEN or FALSE, e.g. "OPEN, sketch only"), or mark it "not claimed".
