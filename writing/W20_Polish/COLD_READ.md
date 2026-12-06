# W20 — cold end-to-end read

**Reader:** Claude Fable 5.2 (review sub-agent, claude-personal), with no earlier work on the paper. **Date:** 2026-12-06. **Baseline:** commit `6c37b59`, 77 pp.

**Result:** 77 pp. Build with `latexmk -g` in `paper/` (MiKTeX): 0 errors, 0 warnings, 0 undefined references or citations, 0 overfull or underfull boxes, 0 BibTeX warnings. **Not committed, not pushed.** No R or Python compute; Python was used only to compare text and page breaks.

**Scope of the read:** all fifteen files of `paper/sections/`, `paper/main.tex` and the formatted bibliography (`main.bbl`, 36 entries), read in full in the source. Layout: the text of all 77 pages extracted from the PDF and compared page by page before and after; contact sheets of all 77 pages; the six pages whose breaks moved (1, 9, 10, 11, 12, 21) rendered at reading size.

**Files edited (5):** `abstract.tex`, `methodology.tex`, `theory.tex`, `simulations.tex`, `appendix_theory.tex`. Six edits in all. `paper/main.pdf` was rebuilt. Nothing else in the repo was touched except this file.

Line numbers are those of the working tree; no line was added or removed, so they equal those of `6c37b59`.

---

## 1. Changes, by section

### Abstract (`abstract.tex`)

| Line | Before → after | Reason |
|---|---|---|
| 2 | "The numerical results were obtained with **an earlier version of the sampler**, in which the prior on the penalty is not truncated. In simulations at the five levels ..., **its mean squared error** is within a factor of $1.22$ ..." → "... obtained with **earlier versions of the samplers**, in which ... In simulations at the five levels ..., **the mean squared error of the single-level sampler** is within a factor of $1.22$ ..." | Consistency of the "earlier version" note. The introduction says "earlier versions of the samplers", Section 4 and the Conclusion "earlier versions of the two samplers", and Appendix C.7 is titled "Earlier versions of the sampler". The abstract alone said one version of one sampler, right after the sentence on the joint sampler, so "the sampler" and "its" had two possible referents. The number and the claim are unchanged; the note stays. |

### 2 The model and the algorithm (`methodology.tex`)

| Line | Before → after | Reason |
|---|---|---|
| 175 (Section 2.5) | "... the work of a P-MALA move is therefore linear in $n$. **The step size $\delta$ is adapted toward acceptance $0.5$ during the burn-in and held fixed afterwards (Appendix C.5).**" → the second sentence removed. | Duplicated sentence. Step 5 of Section 2.4 (l.107) says the same thing with the same pointer two pages earlier ("During the burn-in, the P-MALA step size is updated by a Robbins--Monro recursion toward acceptance rate $0.5$; it is held fixed afterwards (Appendix C.5)"), and it sat between the two cost sentences of Section 2.5, which now follow each other directly. |

### 3 Posterior contraction (`theory.tex`)

Both edits are in Section 3.4, in the prose after Theorem 2. **No theorem statement, assumption, condition, constant or remark was edited.** See Section 2 for the classification.

| Line | Before → after | Reason |
|---|---|---|
| 139 | "... because the proof requires each single-level posterior to concentrate, in the supremum norm, within **half the separation** of the true curves." → "... within **half of the lower bound $\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\bar f\}$ on the separation** of the true curves." | Dangling referent left by T33. Before T33 the Scope remark defined "the separation $\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\bar f\}$"; that sentence went with the caveat, so "the separation" no longer had a definition in Section 3. T33 also made the appendix say that $g_0$ is "a lower bound on the separation" (A.1 index; "Constants" step of the proof). The sentence now names the same quantity as Lemma 19 ($g_0$) and the second condition of (51), and it agrees with the statement that $n_0$ depends on the levels only through their smallest spacing. |
| 142 | "Third, once this radius is below **half the separation**, curves close to the true ones are ordered ..." → "... below **half of that lower bound on the separation**, ..." | Same quantity, same wording as l.139. |

### 4 Simulations and data applications (`simulations.tex`)

| Line | Before → after | Reason |
|---|---|---|
| 92 (Section 4.1.2) | "These runs do not illustrate Theorem 2**: the theorem is asymptotic, its sample size $n_0$ depends on the smallest spacing of the levels, here $0.01$ at $n=500$, and it requires the support condition and fixed scales, neither of which holds in these runs.**" → "These runs do not illustrate Theorem 2**, which requires the support condition and fixed scales; neither holds in these runs.**" | Felipe's standing rule (Section 3 below). The sentence still says that the runs do not illustrate the theorem (HQ ruling 6), and the two reasons that remain are the scope statements that are to stay. The "earlier version" note at the head of the paragraph is untouched. No table value or result claim changed; the tokens $500$, $0.01$ and the index of $n_0$ left with the clause. |

### Appendix A (`appendix_theory.tex`)

| Line | Before → after | Reason |
|---|---|---|
| 35 (A.1, "Data, probability, and integration") | "As in **Section 2.1**, $\mathrm{Gamma}(a,b)$ is the Gamma distribution with shape $a$ and rate $b$" → "As in **Section 1**, ..." (`\ref{subsec:model}` → `\ref{sec:introduction}`) | Wrong cross-reference target. The convention is stated in the Notation paragraph of Section 1 (`introduction.tex` l.30); Section 2.1 uses it without stating it. |

No change in: `introduction.tex`, `numerical.tex`, `scalability.tex`, `air_simulation.tex`, `data_application.tex`, `discussion.tex`, `appendix_assumptions.tex`, `appendix_pmala.tex`, `appendix_simulations.tex`, `appendix_data_application_plots.tex`, `main.tex`, `references.bib`.

---

## 2. Edits to `theory.tex` and `appendix_theory.tex`, classified

| File:line | Edit | Class |
|---|---|---|
| `theory.tex:139` | "half the separation" → "half of the lower bound $\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\bar f\}$ on the separation" | **Beyond wording** (my classification, on the cautious side). It is prose that describes the proof, not a statement, and it changes no assumption, constant, bound or proof step. It does make the description more specific, and it adds one formula to the main text. The formula is $g_0$ of Lemma 19 (`pf:lem:gap`) character for character, and the condition described is the second one of (51) (`pf:eq:n0`), $(\max_l\sigma_{0l})s_n\le g_0/2$. To be checked by the safeguard against those two places. |
| `theory.tex:142` | "half the separation" → "half of that lower bound on the separation" | **Beyond wording**, same reason; it refers to the quantity of l.139. |
| `appendix_theory.tex:35` | `\ref{subsec:model}` → `\ref{sec:introduction}` | **Wording only** (cross-reference in a notation paragraph; no mathematics). |

Nothing else in these two files was touched. Theorem 1 (`theory.tex` l.72–78), Theorem 2 (l.123–129), the Scope remark (l.144–146), every lemma and every proof are byte-identical to `6c37b59`.

---

## 3. Caveats removed

One sentence carried the caveat, in two clauses; both are gone:

- `simulations.tex:92`: "the theorem is asymptotic";
- `simulations.tex:92`: "its sample size $n_0$ depends on the smallest spacing of the levels, here $0.01$ at $n=500$". I read this as a caveat of the "$n_0$ may be very large" kind: its only purpose in that sentence was to suggest that $n=500$ may be below $n_0$. The dependence of $n_0$ on the spacing is still stated where it belongs, in Theorem 2 and after it.

A search of the rendered text and of the sources (comments stripped) for "asymptotic", "very large", "finite sample", "smaller sample", "does not describe", "large enough", "in the limit" finds nothing else. `theory.tex` has none after T33.

**Kept, on purpose:**
- the assumptions of both theorems;
- the scope statements: the shared penalty and the fixed levels (Remark "Scope"); the fixed scale (`methodology.tex` l.202, `theory.tex` l.153, `simulations.tex` l.92); no statement on coverage (Remark "Misspecification");
- every "earlier version of the sampler" note (abstract, Section 1, head of Section 4, Sections 4.1.1, 4.1.2, 4.2, 4.4, Conclusion, Appendices C.6–C.8);
- "for all sufficiently large $n$" where a statement needs it (`theory.tex` l.66 for ($\Lambda1$) with $B_1=1$; the proofs);
- the statements of what $n_0$ depends on (`theory.tex` l.128 and l.139, `appendix_assumptions.tex` l.29, the end of A.12). They repeat the theorem and say nothing about its size.

**Left for HQ to judge (not removed):** `appendix_assumptions.tex` l.83 ("so the constants of Theorem 1 are larger for VS") and l.85 ("The constants of the two theorems also degrade where $\underline f$ is small, at $\tau\ge0.96$, and where $\bar f$ is large ... The assumptions still hold there, so the rate is unchanged"). These are about the size of $M$ and $C$ in the simulation settings, not about asymptotics, and they are consistent with Theorem 1 (the constants depend on $\underline f$, $\bar f$ and $\bar V$, not on $\tau$). They do weaken the framing slightly. If Felipe's rule is meant to cover them, both sentences can be cut without touching anything else.

---

## 4. The checks that the task asked for

### 4a. Theorem 1: $n_0$ free of $\tau$

The statement (`theory.tex` l.77): "$n_0$ depends only on these constants and on $n_1$. None of $M$, $C$ and $n_0$ depends on $\tau$." Every later place agrees with it and relies on it; none re-derives or contradicts it.

| Place | What it says | Verdict |
|---|---|---|
| End of the proof of Theorem 1 (`appendix_theory.tex` l.628) | The thresholds depend only on $(k,L,\underline f,\bar f,\bar V,\kappa,\kappa',B_1)$, "$n_0$ depends also on $n_1$. No constant depends on $\tau$". | Agrees. |
| Theorem 2, statement (`theory.tex` l.128) | $M$, $C$ "not on $\tau_1,\dots,\tau_J$; $n_0$ may also depend on $n_1$, and it depends on the levels only through their smallest spacing". | Agrees. |
| Section 3.4, discussion (l.139) | "$n_0$ is at least the largest of the single-level ones and depends in addition on the smallest spacing of the levels". | Agrees. |
| Proof of Theorem 2, step "Theorem 1 at each level" (`appendix_theory.tex` l.826) | "$n_0^{(l)}$ depends only on these and on $n_1$; by Theorem 1, none of the three depends on $\tau_l$." | Relies on the statement, as intended. |
| Proof of Theorem 2, "Conclusion" (l.863) | $s_n$, $\eta_{n,l}$, $n_{\sup,l}$, $n_0^{(l)}$ "not on the levels; so the levels enter $n_0$ only through $g_0$". | Agrees. The thresholds $n_D(\kappa,r)$ and $n_L(\kappa,r,L,\underline f,\bar f,\bar V)$ behind $n_{\sup}$ are stated free of $\tau$ in Lemmas 9 and 13. |
| Paragraph after the proof (l.866); Appendix B, "Several quantile levels" (`appendix_assumptions.tex` l.29); end of A.13 (l.889) | The spacing enters only $n_0$, through $g_0$; for the model's prior, $n_0$ depends also on $a_0$ and $b_0$ (through $n_1$ of Proposition 2). | Agree. |

The two places where $\tau$ does appear in a constant, $\min\{\tau,1-\tau\}$ in (31) and in $C_{{\rm ev},j}$ of Lemma 16, are properness bounds; they do not enter $M$, $C$ or $n_0$.

### 4b. The amended Scope remark

It reads consistently with the rest: independent penalties and the shared-penalty limitation match the statement of Theorem 2, the first step of the proof sketch (l.142) and Lemma 17 ("the independence of the penalties is used, in the first equality"); "The levels are fixed" matches "the number of levels and the levels themselves do not change with $n$" (l.118) and "$J$ is fixed" in the proof. The only loose end that the amendment left was the undefined "the separation" at l.139 and l.142 (Section 1 above).

### 4c. $g_0$ as a lower bound

A.1 ("$g_0$, a lower bound on the separation"), Lemma 19, the "Constants" step and the paragraph after the proof agree with one another, with `theory.tex` l.137 ("at least $\min\{L,(\tau_{j+1}-\tau_j)/\bar f\}$ apart") and with Appendix B l.29. With the edit of l.139 and l.142 the main text says "lower bound" too.

### 4d. Other consistency checks, all clean

- **Renames:** no $\theta^\star$, $\lambda^\star$ or other starred proposal outside Section 3 and Appendices A–B; no $\ell_j$, $u_j$ box bounds; $M_{(j)}$, $C_{(j)}$, $c_{(j)}$, $\Psi_j$, $\Omega_{\sup}$, $\theta^{\mathrm{prop}}$, $\lambda^{\mathrm{prop}}$ are used throughout.
- **Assumptions, prior, $\lambda$:** Assumptions A and B, ($\Lambda0$), ($\Lambda1$) and "support condition" carry the same names everywhere. The prior (3), the conditional (11), the joint conditional of Section 2.6, Appendix C.1 and Proposition 2 state the same truncated Gamma distribution with the same rate $b_0n^{-(k+1)}$ and bound $\ell_n$.
- **Algorithms against text and appendix:** the order of the updates, the warm-up ($t\le H$), the metric (16), $\gamma=\delta/2$, the step-size updates for $H<t\le T_{\mathrm{burn}}$ and the rule for the number of directions agree between Algorithm 1, Section 2.4 and Appendix C.5; Algorithm 2 agrees with Sections 2.6–2.7 (the two known gaps are in Section 5, item 5).
- **Abstract, introduction, Conclusion against the theorems:** fixed scale, the three conditions on the prior, the rate, "at all levels simultaneously", fixed levels, the two distributional conditions and $\bar V$, no moment condition: all as in Theorems 1 and 2.
- **Cross-references:** every `\ref` checked against its target while reading; apart from `appendix_theory.tex` l.35 they point where the sentence says. No "see below" without a target.
- **Style:** no "hard floor" or "soft floor", no "P2", no repo path or internal label in the rendered text; no bare `\cite`; Theorem, Section, Appendix, Lemma, Table, Figure and Algorithm are capitalized and tied to their number everywhere.
- **Drafting text:** none in the rendered text. The provenance comments are untouched.

---

## 5. Found but not fixed

### For HQ → Theory (mathematics)

**None.** I found no mathematical inconsistency. I did not verify the proofs step by step; that was T33.

### For HQ → Engineering, or for the reruns

1. **Table 9, row "Timings": the Version cell is "---" (not recorded), but Section 4.2 (`scalability.tex` l.6) describes the timed version** ("an earlier one, of the kind described in Appendix C.7: it draws $\lambda$ from its untruncated conditional, caps the coefficient of the metric at $10^8$, and has no line draws"), which Engineering confirmed. The cell could read "App. C.7". Not changed: it is a table value. The row "Growth data" has the same "---", while `data_application.tex` l.5 says "earlier versions of the individual sampler" for both applications.
2. **`air_simulation.tex` l.9–11:** "it is chosen by the rule below" is followed by an outline of the rule (eligible rates, one paired standard error) rather than by the rule itself. A full statement needs the record of the selection; not mine to write.
3. **Captions of Tables 3 and 4 and the row label "Joint sampler (non-crossing)"** do not say "earlier version"; the paragraph above them does (W20 open item 9, with HQ).

### For the Writing head

4. **`MISMATCH_LIST.md`, section G1, row "A rows 1 and 2 (`simulations.tex:92`)"** quotes the wording that I removed ("asymptotic; $n_0$ depends on the spacing, $0.01$ at $n=500$"). The list is not mine to edit; the row needs one line. `POLISH_LOG.md` Section 4, item 6, quotes it too, as a record of W20.

### Settled rulings, left as they are

5. **Algorithm 2** has no line that sets the number of directions, and its "Require" line omits the order and the hyperparameters that Algorithm 1 lists ("to confirm against E30").
6. **77 pp and Figure 3**; no measured sweep times; no warm-up rationale; the "recall that" reminders of Appendix A; the provenance comments.

### Layout, left as it is

7. **p.19:** the heading of Section 4.1.2 has two lines of text under it, then a float page (Tables 1 and 2), and the paragraph resumes on p.21. A `\FloatBarrier` before the heading would put the tables first, at the risk of a 78th page; not tried.
8. **p.10–11 (after my edit of `methodology.tex` l.175):** p.10 now ends with "with the following changes." and the list starts on p.11. Before, p.11 began with the half-sentence that follows the display of $U_j$. Neither break is bad; I mention it because my edit moved it. The other pages whose breaks moved are 9, 12 and 21–23, by a few lines each; p.1 has one more abstract line and still fits.
9. **Appendices D and E:** Tables 12–14 and Figures 5–6 are on two float pages after the text of E.2 (as W20 left it).

### Considered, no change needed

10. **Abstract, joint result:** it does not say "independent penalties"; the introduction and the Conclusion do. The model's penalties are independent, so the sentence is true of the paper's joint posterior.
11. **"Conditional $\tau$-quantile" (abstract, Section 2.1) against "$\tau$-quantile of $y_i$" (Sections 1 and 3):** the same object; Section 3.1 defines it.
12. **Bibliography:** 36 entries, complete and uniform. The capital after a colon in a title is not uniform ("Clarabel: An ...", "curves: the LMS ..."); it follows the published titles.
13. **`appendix_assumptions.tex` l.83 and l.85:** see Section 3, "Left for HQ to judge".

### For Felipe (publication items, untouched)

14. The title ("with Sequential Gibbs Sampling"), the keywords, `\date{\today}` and the e-mail addresses.

---

## 6. Checks on my own edits

1. **Build:** `latexmk -g` in `paper/`: 77 pages; `main.log` has no error, no LaTeX or package warning, no overfull or underfull box, no undefined or multiply defined label; `main.blg` reports 0 warnings.
2. **Diff:** `git diff --stat -- paper/sections`: 5 files, 6 lines changed, none added or removed. The word-level diff shows the six edits of Section 1 and nothing else.
3. **Numbers:** numeric tokens compared with `6c37b59` for the five edited files. `abstract.tex`, `appendix_theory.tex`: identical. `methodology.tex`: one $0.5$ fewer (the removed duplicate). `simulations.tex`: $500$, $0.01$ and the index of $n_0$ fewer (the removed clause); the four tables are untouched. `theory.tex`: one index $1$ more (the $j+1$ of the added formula).
4. **Rendered text:** no "??", no "asymptotic", no "very large" in the 77 pages.
5. **Pages:** page breaks compared before and after from the extracted text: only pp. 1, 9–12 and 21–23 differ.

---

## 7. Math safeguard on cold-read theory edits

**Reviewer:** Claude Fable 5.2 (review sub-agent, claude-personal), separate from the cold reader. **Date:** 2026-12-06. **Checked:** `git diff 6c37b59 -- paper/sections/theory.tex paper/sections/appendix_theory.tex` (three edits, word-level diff shows nothing else).

**Verdict: all three edits pass. No mathematical content changed. No fix made.**

| Edit | Checked against | Result |
|---|---|---|
| `theory.tex:139`, "half of the lower bound $\min\{L,\min_{j<J}(\tau_{j+1}-\tau_j)/\bar f\}$ on the separation" | Lemma 19 (`pf:lem:gap`, `appendix_theory.tex` l.753–759): $g_0=\min\{L,\min_{1\le j<J}(\tau_{j+1}-\tau_j)/\bar f\}$ | The same quantity: the same $L$ and $\bar f$ (`\fu`, the constants of Assumption B, which Theorem 2 takes common to all levels) and the same minimum over neighboring levels ($j<J$ is $1\le j<J$). It also agrees with l.137 (the pairwise bound) and with the statement that $n_0$ depends on the levels only through $\min_{j<J}(\tau_{j+1}-\tau_j)$. |
| The condition that l.139 and l.142 describe | Second condition of (51) (`pf:eq:n0`): $(\max_l\sigma_{0l})s_n\le g_0/2$; (49) (`pf:eq:sup-l`); step "The constraint" (l.839–842) | Accurate. The posterior of level $l$ concentrates in the supremum norm within the radius $\sigma_{0l}s_n$ (`pf:eq:sup-l`), and the second condition of (51) says exactly that every such radius is at most $g_0/2$. The sentences speak of "the radius" of each single-level posterior, not of $s_n$, so the factor $\sigma_{0l}$ is already inside the quantity they name and does not belong in the sentence. With both radii at most $g_0/2$ the proof gets $\theta_{i,j+1}-\theta_{ij}\ge g_0-g_0/2-g_0/2=0$, which is "curves close to the true ones are ordered". "Below" at l.142 is the wording of `6c37b59`; the proof needs $\le$, and both give the conclusion. |
| `theory.tex:142`, "half of that lower bound on the separation" | l.139, one paragraph above | "That lower bound" has one referent, the formula of l.139. Same quantity. |
| `appendix_theory.tex:35`, `\ref{subsec:model}` → `\ref{sec:introduction}` | `introduction.tex` l.30, Notation paragraph of Section 1 | Correct target. Section 1 states "$\mathrm{Gamma}(a,b)$ for the Gamma distribution with shape $a$ and rate $b$", the convention that the appendix repeats. Section 2.1 (`methodology.tex` l.8–28) uses the notation and does not state the convention. Renders as "Section 1". |

Theorem 2, the Scope remark, Lemma 19, Lemma 20 and the proof of Theorem 2 are untouched by the diff.

**Build:** `latexmk -g -pdf` in `paper/` (MiKTeX): 77 pp; `main.log` has 0 errors, 0 warnings, 0 undefined or multiply defined references, 0 overfull or underfull boxes; `main.blg` 0 warnings. Labels resolve: `pf:lem:gap` = Lemma 19, `pf:eq:n0` = (51), `sec:introduction` = Section 1. **Not committed.** No R or Python.
