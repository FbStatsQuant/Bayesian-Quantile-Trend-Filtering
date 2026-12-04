# Clarity and Readability Review — W11 Compliance Matrix

**Reviewed:** `writing/W11_Compliance_Matrix/COMPLIANCE_MATRIX.tex` and `COMPLIANCE_MATRIX.pdf` (14 pages).
**Scope:** Clarity, readability, notation hygiene, table legibility, and navigation for Felipe (project owner, statistician). No mathematical content changes are proposed.

**Overall impression:** The prose is plain and direct, math is cleanly written in LaTeX, and Felipe's naming ("Theorem 1 / support condition", "Theorem 2 / lower-tail condition") is respected throughout (no "hard floor" or "soft floor" appears anywhere). The main readability obstacles are one penalty-notation clash (`\lambda` vs. `\lambda_{\rm raw}`), a late-defined comparator label (`G`), unglossed internal test/process shorthand, and a few landscape-table layout issues that break visual comparison.

**Summary by priority:** 5 **important**, 9 **useful**, 2 **cosmetic** (16 points total).

---

### N1 — Inconsistent notation for raw vs. unit-scale penalty (`\lambda` vs. `\lambda_{\rm raw}`)
- **Location:** Section 2.1 (l.139, l.141), Table 3 (l.195), Section 4.2 & Table 8 (l.336, l.350, l.354), Section 5.2 (l.388–389, l.419), Table 11 row A-1 (l.473), Section 7.2 (l.504).
- **Problem:** Section 2.1 defines $\lambda = \sigma_0 \lambda_{\rm raw}$ as the unit-scale penalty, yet two lines later refers to "raw $\lambda$" (instead of $\lambda_{\rm raw}$). Section 7.2 then uses $\lambda \sim \mathrm{Gamma}(1,10^{-3})$ for the raw penalty, and Table 11 row A-1 states that the prior is "on raw $\lambda$, while the theorems are stated for $\sigma_0\lambda$"—which under Section 2.1's definition reads as $\sigma_0^2\lambda_{\rm raw}$. Similarly, Section 4.2 states that all constants in Table 8 are in unit scale, while the P1 and P3 cells quote raw code defaults without flagging the switch right there.
- **Proposed change:** Use $\lambda_{\rm raw}$ everywhere the unscaled penalty is meant: replace "raw $\lambda$" with $\lambda_{\rm raw}$ throughout, change Table 11 row A-1's `$\sigma_0\lambda$` to `$\sigma_0\lambda_{\rm raw}$`, and write $\lambda_{\rm raw} \sim \mathrm{Gamma}(\dots)$ in Section 7.2. In the lead-in to Table 8 (l.336), add: *"Bounds in Table 8 are for the unit-scale penalty $\lambda = \sigma_0\lambda_{\rm raw}$; code defaults in column 1 are stated on $\lambda_{\rm raw}$ (see Note 3)."*
- **Priority:** **important**

---

### N2 — Comparator `"G"` is used on pages 2 and 13 but not defined until page 14
- **Location:** Table 1 (l.112, p. 2), Table 10 (l.456, p. 13), Table 11 row A-1 (l.473, p. 13); first defined in Section 7.2 (l.504, p. 14).
- **Problem:** A reader encounters `G` alongside P1, P2, and P5 on page 2 and again in Section 6 with no explanation of what `G` is until the final page.
- **Proposed change:** Gloss `G` on first use in Table 1 (`"priors G (the paper's current un-truncated Gamma, Section 7.2), P1, P2, P5"`) and add a one-line note beneath Table 7 pointing to Section 7.2 for comparator `G`.
- **Priority:** **important**

---

### N3 — Undefined symbols and forward references in Tables 3 and 4 (`\mathrm{IG}`, "part (b)", Beta `\gamma`, and the `(1/2, 3/4)` gap)
- **Location:** Table 3 (l.195, l.200, p. 4); Table 4, row 2 Beta column (l.236, p. 5).
- **Problem:**
  1. Table 3 introduces $\sigma \sim \mathrm{IG}(a_\sigma, b_\sigma)$ before $\mathrm{IG}$ is defined as inverse-Gamma (which does not happen until Section 5.2, p. 11, l.387), and the last row says `"yes, for the rate in part (b)"` without telling the reader where `"part (b)"` is stated.
  2. In Table 4's Beta column, $\underline{f} = 10(1-\tau)\{1-(1-\tau)^\gamma\}$ for $\tau \ge 3/4$, `"with \gamma \ge 0.31342"`, leaves $\gamma$ undefined (a reader cannot tell what $\gamma$ represents or why it is given as an inequality). Furthermore, listing formulas only for $\tau \le 1/2$ and $\tau \ge 3/4$ makes a careful reader wonder what covers $1/2 < \tau < 3/4$.
- **Proposed change:** In Section 2.3 (l.180), introduce the notation `"an inverse-Gamma prior $\sigma \sim \mathrm{IG}(a_\sigma, b_\sigma)$"`, and in Table 3 (l.200) write `"yes, for the rate in part (b) (Section~\ref{sec:sigma})"`. In Table 4's Beta cell, briefly gloss $\gamma$ (e.g., `"where $\gamma \ge 0.31342$ is the exponent of Lemma D3"`) and add `"(none of the 11 study levels lies in $(1/2, 3/4)$)"`.
- **Priority:** **important**

---

### N4 — Unglossed internal shorthand (process roles, test IDs, gate codes, MCMC moves, and abbreviations)
- **Location:** Title & Section 1 (l.68, l.76 fn.1, l.86, l.112–114, l.125–128); Section 3.1–3.2 (l.208, l.216, l.269, l.275, l.296–303); Section 4.1 (l.315); Section 4.2 (l.354, l.360); Section 5.2–5.3 (l.412, l.435–436); Section 6 (l.456–458, l.476, l.483); Section 7.2 (l.516).
- **Problem:** Many project-internal identifiers are used without a one-line explanation:
  - *Project/process shorthand:* `T21` (title), `HQ` (l.86), `WD` (l.303, never linked to "Writing Department"), `E31` / `Lead A` / `Lead B` (Table 1), `proposers` / `round-1 judge` / `round-2 council` / `round-2 judge` (l.216), `fix X1/X2/X11/X17/X19` and `W6` (l.269, Table 6), `Q1`/`Q3` in `PA` citations (l.354, l.412), `thm:joint` (fn.1), `hyper` (Table 7 header), and the signal codes `VS` / `S` (l.208).
  - *Engineering test and MCMC shorthand:* `FS-03`, `FS-03s`, `15C` (`part C`/`part D`, `"gated"` vs `"reported"` controls), bare test numbers (`tests 11, 14, 15, 15B-A, 15B-B, 9`), register prefixes (`FS-01`–`FS-10`, `FG-1`–`FG-7`, `FS-04`), cluster job IDs (`3075263`, `3077648`, `3082480`, `3082481`), MCMC move names (`ASIS`, `line draws`, `the earlier kernel` at l.516), and the opaque `"Numerical guards in the exact draws"` (Table 11 row B-5).
- **Proposed change:** Add brief, one-line glosses on first use:
  - In Section 1: gloss `T21` (natural-prior theory task), `HQ`, `WD` (Writing Department), and `E31` (Engineering's prior-prototyping workstream, split between Lead A and Lead B); in fn.1 write `"the joint-quantile theorem (\lb{thm:joint})"`.
  - In Section 3.1: gloss `VS` and `S` if they are abbreviations from the paper, explain `"the paper's margin table"` on first mention (l.275), and add one sentence describing the review workflow (proposers draft/fix, council reviews, judge issues the ruling).
  - In Section 3.2: state in the intro sentence that Fable, Neon, and Astra are the three round-2 council reviewers and `X2`, `X11`, etc. are round-2 fix IDs in `AX`.
  - In Section 4.1: gloss `\lb{hyper}` as the code's prior-selector argument, and note `PA`'s `Q1`/`Q3` labels in the citation note on p. 1.
  - In Sections 5.3 and 6: describe in plain words what the test suites check (sampler exactness and reproduction checks), explain `"gated"` vs `"reported"` in one clause, drop raw cluster job IDs (keeping file/line citations), gloss `ASIS` and `line draws`, and expand B-5 to say what the numerical guards protect against (e.g., overflow/underflow in the exact ramp-Pareto draws).
- **Priority:** **important**

---

### N5 — Syntactically ambiguous approval requirement for Type-2 gaps
- **Location:** Section 1, Legend, `gap` item (l.86, p. 1).
- **Problem:** `"needs the approval of both advisers, HQ and Felipe (OR rule T25)"` can be read either as an appositive (meaning HQ and Felipe *are* the two advisers) or as a list of four parties (both advisers, plus HQ and Felipe).
- **Proposed change:** Rephrase unambiguously to match `OR rule T25`—for example, `"needs the approval of both advisers as well as HQ and Felipe"` (if four parties) or `"needs the approval of both HQ and Felipe"` (if two).
- **Priority:** **important**

---

### N6 — Table 8 (Prior side) spills a single lonely row (P6) onto a mostly blank landscape page
- **Location:** Section 4.2, Table 8 (l.338–363, PDF pp. 9–10).
- **Problem:** P1–P5 fit on landscape Page 9, leaving P6 alone at the top of Page 10 with ~75% blank space. This separates P5 and P6 (the two Theorem 2 priors) across a page break. Meanwhile, the $\Lambda0$ column spends `0.05\linewidth` repeating `"holds"` in every row, and P4 uses a tall `\dfrac` fraction while P2 sets its fraction inline.
- **Proposed change:** Remove the repetitive $\Lambda0$ column and state in one sentence above Table 8 that all six priors satisfy $\Lambda0$ (data-free probability laws on $(0,\infty)$). Reallocate that `0.05\linewidth` to the dense columns, replace P4's `\dfrac` (l.356) with an inline fraction `\{1-(\kappa/\kappa')^{s_K/r}\}/\Gamma(s_K+1)`, tighten the repeated `"proved. Source:"` boilerplate in the Status column, and widen the caption (see N8). All six priors P1–P6 will then fit on a single landscape page.
- **Priority:** **useful**

---

### N7 — Table 5 (`V^* \le \overline{V}`) occupies a mostly blank landscape page when it fits easily in portrait
- **Location:** Section 3.1, Table 5 (l.246–265, PDF p. 6).
- **Problem:** Table 5 has only 4 columns and 6 short rows, leaving ~70% of landscape Page 6 empty and forcing the reader through a second landscape page unnecessarily. In addition, column 3's header repeats `"DC1"` twice (`"DC1: computed V^* at \tau=0.5 (DC1 l.18--37)"`), and `"VS, mixed normal"` wraps while `"S, mixed normal"` does not.
- **Proposed change:** Close `\end{landscape}` after Table 4 and set Table 5 in portrait immediately above "Notes on Tables 4 and 5" (e.g., column widths `0.16`, `0.32`, `0.24`, `0.22` of `\textwidth`). Shorten column 3's header to `"DC1: computed V^* at \tau=0.5 (l.18--37)"`.
- **Priority:** **useful**

---

### N8 — Narrow 4-inch captions on landscape pages, colliding `\underline{f}` / `\overline{f}` lines, and awkward header wraps in Table 4
- **Location:** Preamble (l.58–60); Table 4 (l.224–238, p. 5); Table 5 (l.248, p. 6); Table 8 (l.341, p. 9).
- **Problem:** Because `longtable` defaults to `\LTcapwidth=4in`, captions on ~9-inch landscape pages wrap into narrow 4–6-line blocks centered above wide tables. In Table 4 row 2 (Gaussian and Mixed normal columns), the underline of $\underline{f}$ and the overline of $\overline{f}$ on consecutive lines nearly touch vertically, and column 1 (`0.105\linewidth`) produces awkward orphan wraps (`"Hypothesis (used"` / `"by)"`, `"(Theorems 1 and"` / `"2)"`).
- **Proposed change:** Set `\setlength{\LTcapwidth}{0.88\linewidth}` inside `landscape` environments. In Table 4, widen column 1 to `0.125\linewidth` (trimming `0.01\linewidth` each from columns 2 and 3) and insert `\\[2pt]` between the $\underline{f}$ and $\overline{f}$ lines in row 2.
- **Priority:** **useful**

---

### N9 — Put "The result in five lines" before Table 1 and add a one-line table-lookup guide
- **Location:** Section 1 (l.91–130, pp. 1–2).
- **Problem:** Table 1 (12 repository file paths) splits across pages 1–2 and pushes "The result in five lines" to the middle of page 2. Also, items 2–4 of the five-line summary cite P1–P6, `(M)`, A-1–B-8, and FG-6 without pointing the reader to the tables where they are defined.
- **Proposed change:** Move "The result in five lines" right after the Legend so the full takeaway sits on Page 1, and add inline table pointers (`Tables 4–5`, `Tables 7–8`, `Table 9`, `Tables 10–11`)—plus a one-sentence roadmap ("To check a specific hypothesis: Table 3 maps theorems to hypotheses; Tables 4–5 cover designs; Table 8 covers priors; Table 9 covers learned $\sigma$; Tables 10–11 cover code"). Place "Sources and how they are cited" + Table 1 immediately afterward so Table 1 stays together on Page 2.
- **Priority:** **useful**

---

### N10 — Table 9 lists a data hypothesis (`(M) on the designs`) under a `Prior` column header
- **Location:** Section 5.2, Table 9 (l.402–417, p. 12).
- **Problem:** Column 1 is titled `Prior`, yet its fourth row is `"(M) on the designs"`, which is a data assumption rather than a prior.
- **Proposed change:** Either rename column 1 to `Prior / hypothesis` and add a `\midrule` above row 4 to separate the data assumption from the priors, or move row 4 into a one-sentence note immediately below Table 9.
- **Priority:** **useful**

---

### N11 — Table 6 (Open data-side review items) splits one issue across three rows and orphans its last row on Page 8
- **Location:** Section 3.2, Table 6 (l.282–301, pp. 7–8).
- **Problem:** Rows `F1`, `N1`, and `Astra X2 (claim A1)` all report the exact same six-decimal rounding error in the list at `AX l.247`. Listing it three times makes the open-items list look longer than it is (seven rows for five distinct issues) and pushes a single orphan row (`Astra X19`) onto the top of Page 8.
- **Proposed change:** Collapse `F1`, `N1`, and `Astra X2 (claim A1)` into a single row (`"F1, N1, Astra X2 (A1)"`) citing all three reviewers, their severities, and line references. This loses zero content, clarifies that only five distinct minor issues exist, and keeps all of Table 6 on Page 7.
- **Priority:** **useful**

---

### N12 — Disconnect between the Section 1 status legend and Section 6 (Code alignment)
- **Location:** Section 1 (l.76, l.80–89) and Section 6 (l.441–460, pp. 12–13).
- **Problem:** Section 1 states `"Each cell gives a status and a source"` using the four bold status words, yet Tables 10 and 11 use none of them (reporting Engineering's `"type-1 gaps"`, `"exact by reading"`, and `"ALL PASS"` instead).
- **Proposed change:** Add one sentence to the opening paragraph of Section 6 (l.443) noting that code-alignment cells report Engineering's gap types (type 1 / type 2, defined in the Legend) and sampler-test outcomes rather than the mathematical statuses **proved** / **proved, pre-review**.
- **Priority:** **useful**

---

### N13 — Move the mapping audit trail out of main prose in Section 4.1, and fold Footnote 2 into Note 1
- **Location:** Section 4.1 (l.332, p. 8); Notes on Table 8, Note 1 and Footnote 2 (l.367, p. 11).
- **Problem:**
  1. In Section 4.1 (l.332), three lines of internal cross-checks (`"Checks of this mapping: OR rule E31 ... LB l.10--11."`) interrupt the flow before the two genuinely important warnings (PA's item 1 is P2; P1 is not on PA's menu).
  2. On Page 11, Note 1 (`"The log-uniform prior^2 is in a footnote, as HQ lists it."`) is a one-line wrapper whose sole job is to send the reader to Footnote 2 at the bottom of the same page.
- **Proposed change:** Move `"Checks of this mapping: ..."` to a footnote on Table 7 (keeping the two warnings in main text), and move Footnote 2's content directly into Note 1 on Page 11.
- **Priority:** **useful**

---

### N14 — Unused symbol (`a_\tau`), implicit Gamma parameterization, constant-name slip (`C`), and arithmetic bridge in Note 3
- **Location:** Section 3.1 (l.220, p. 4); Notes on Tables 4 & 5, note 3 (l.271, p. 7); Section 4.2 (l.336, p. 8); Notes on Table 8, note 5 (l.371, p. 11).
- **Problem:**
  1. $a_\tau = \min(\tau, 1-\tau)$ is defined at l.220 but never used anywhere in the document.
  2. $\mathrm{Gamma}(a, b)$ is used throughout Section 4 and Section 7 without stating once that it is shape–rate (currently inferred from P2's "rate" and P5's "mean $a_n/b_n$").
  3. Note 5 on Table 8 (l.371) says `"The constants M and C do not depend on H"`, whereas Theorem 2 in Section 2.3 (l.178) names them $M$, $C_I$, and $C_-$.
  4. Note 3 on Tables 4 & 5 (l.271) reports that the simulated mean settles at $0.8865$ and says `"This agrees with note 1"`, leaving the reader to compute $0.1330/0.15 \approx 0.8867$ mentally.
- **Proposed change:** Delete unused $a_\tau$ from l.220; state `"$\mathrm{Gamma}(a,b)$ denotes the shape–rate Gamma distribution (mean $a/b$)"` once in Section 4.2 (l.336); change `"M and C"` to `"M, C_I and C_-"` at l.371; and add `"(matching $h_\tau/\sigma_0 \approx 0.1330/0.15 = 0.8867$ from note 1)"` at l.271.
- **Priority:** **useful**

---

### N15 — Minor naming and quotation-rule slips (`Theorem II`, unquoted `OPEN`/`FALSE`, unused `COND`)
- **Location:** Section 1 (l.89, p. 1); Section 5.3 (l.423, p. 12); Section 7.2 (l.514, p. 14).
- **Problem:**
  1. Line 423 refers to `"Theorem II"` outside a quotation, breaking the document's consistent use of Felipe's `"Theorem 2"`.
  2. Line 89 lists four source labels (`PROVED`, `COND`, `OPEN`, `FALSE`) and promises `"They appear below only inside quotations."` However, `COND` never appears anywhere else in the document, and `OPEN` (l.423) and `FALSE` (l.514) appear without quotation marks.
- **Proposed change:** Change `"Theorem II"` to `"Theorem 2"` at l.423; remove `COND` from l.89 and add quotation marks around `"OPEN"` (l.423) and `"FALSE"` (l.514) (or revise l.89 to `"appear below in small capitals when quoting a source's label"`).
- **Priority:** **cosmetic**

---

### N16 — Small formatting and wording polish (Table 7 hyphenation, date format, Section 8 item 6, minor consistency)
- **Location:** Section 1 (l.93, p. 1); Table 7 (l.326, p. 8); Section 5.2 (l.389, p. 11); Table 10 (l.458, p. 13); Section 8 item 6 (l.526, p. 14).
- **Problem:**
  1. Table 7 column 1 (`0.09\textwidth`) hyphenates `(log-uniform)` across two lines (`(log-` / `uniform)`).
  2. Table 10 writes `"12-03"` whereas every other date uses ISO `YYYY-MM-DD`.
  3. Section 8 item 6 combines two unrelated entries (`FG-6` deferred sign-off and `Out of scope`).
  4. At l.93, `"it follows their later state"` has a distant antecedent for `"it"`, and l.389 writes $e^{-B_1 n^{1/(2r)}}$ instead of $\exp(-B_1 d_n)$ used in Table 2.
- **Proposed change:** Widen Table 7 column 1 to `0.11\textwidth`; write `2026-12-03` in Table 10; split Section 8 item 6 into item 6 (FG-6) and item 7 (Out of scope); replace `"it follows"` with `"this document follows"` at l.93; write `\exp(-B_1 \dn)` at l.389.
- **Priority:** **cosmetic**
