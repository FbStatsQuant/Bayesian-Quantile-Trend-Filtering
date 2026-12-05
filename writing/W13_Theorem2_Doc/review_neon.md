# Clarity and Readability Review — W13 (`THEOREM2_DOC`)

**Reviewer:** Clarity & Readability pass (`review_neon.md`)  
**Files reviewed:** `writing/W13_Theorem2_Doc/THEOREM2_DOC.tex` (1,261 lines) and `writing/W13_Theorem2_Doc/THEOREM2_DOC.pdf` (32 pages)  
**Scope:** Clarity, readability, flow, self-containedness, visuals/tables, naming compliance, and length only. No changes to mathematical content, statuses, or labels are proposed.

## Quick Compliance Summary

- **Naming check: PASS.** `"Theorem 2 (lower-tail condition)"`, `"at level H"`, and `"its strong form"` are used consistently. `"hard floor"` and `"soft floor"` never appear (`0` occurrences). `"soft thresholding"` appears once, in §0.1 (p. 3, l. 131), as required.
- **LaTeX math formatting: PASS.** All mathematics is typeset in LaTeX; prose sentences are generally short, direct, and clear.
- **Priority counts:** **6 important**, **9 useful**, **3 cosmetic** (18 points total: N1–N18).

---

## Important

### N1. Coordinate convention contradiction between §0.2 and §§1, 2.2
- **Location:** §0.2 (p. 3, l. 152), §1 (p. 5, ll. 202–217), §2.2 (p. 6, ll. 242–252), §4.1–4.2 (p. 13, ll. 488, 500).
- **Problem:** §0.2 states: *"From here on, every symbol denotes these [unit-scale] coordinates unless the text says 'original coordinates'."* Yet §1 defines $\Vs \le \Vb$ and §2.2 defines Assumptions A and B with $(L, \fl, \fu)$ without saying "original coordinates", and then immediately adds *"In unit-scale coordinates the truth is $\ts/\sigma_0$, so the radius becomes $\Vb/\sigma_0$"* and *"the margin constants become $(L/\sigma_0, \sigma_0\fl, \sigma_0\fu)$."* A careful reader will wonder whether $\Vb$ and $(L,\fl,\fu)$ in Theorem 2 are already scaled or still need to be scaled by $\sigma_0$.
- **Proposed change:** Explicitly tag the displayed definitions in §1 (l. 202) and §2.2 (l. 242) with `(in original coordinates)` — matching §2.3 (l. 260) — and add one clarifying phrase in §4 (before Theorems 1 and 2) stating that the fixed constants $(L,\fl,\fu,\Vb)$ in both theorems are the unit-scale values (obtained from original coordinates via $(L/\sigma_0, \sigma_0\fl, \sigma_0\fu, \Vb/\sigma_0)$).
- **Priority:** **important**

### N2. Theorem 2 is not fully self-contained (undefined symbols and an embedded remark)
- **Location:** §4.1–4.2 (pp. 13–14, ll. 488–522).
- **Problem:** A reader turning directly to Theorem 2 encounters symbols that are not recalled there (and two are missing from Table 1 as well):
  1. $a_\tau$ appears in $C_- = \frac{5}{16}\kappa'^{1/r} + \frac{r!}{a_\tau^r} C_R$ (l. 507), defined only in passing on p. 4 (l. 160) and absent from Table 1.
  2. $a_r$ appears in the strong-form paragraph ("$G_n((0, a_r\log n]) > 0$ infinitely often", l. 519), defined only on p. 12 (l. 456) and absent from Table 1.
  3. $r$ appears in all rate exponents without recalling $r = k + 1$, and $\ell_n$, $\Delta_n^2$ are not briefly recalled.
  4. $C_T$ (l. 517) is not quantified ("for a constant $C_T < \infty$").
  5. In Theorem 1 (l. 488), $\Lambda1$'s constants are listed as $(\kappa', B_1)$, yet l. 492 mentions $n_1$ (unlike Theorem 2, l. 503, which writes $(\kappa', B_1, n_1)$).
  6. The last sentence of "Its strong form" (l. 519) is a negative counterexample commentary embedded inside the theorem statement.
- **Proposed change:** At the start of Theorem 2, add a concise inline reminder: *"Write $r=k+1$, $a_\tau=\min(\tau,1-\tau)$, $\ell_n=\kappa n^{r-1/2}$, and $\Delta_n^2(v)=n^{-1}\sum_{i=1}^n\min\{|v_i|,v_i^2\}$."* Quantify *"If $t_n \le C_T n^{-1/(2r)}$ for a constant $C_T<\infty$"* on l. 517, and clarify *"for every $H\in[0,\infty)$ and every sequence $t_n\to 0$"* on l. 519. Move the final $\tau=\frac12$ non-uniformity sentence out of the theorem statement into §4.4 (or define $a_r = 2^{-(r+5)}/\log 4$ inline). Add $n_1$ to Theorem 1 on l. 488.
- **Priority:** **important**

### N3. Delayed arrival at Theorem 2 (page 13) because Section 3 mixes assumptions with proof machinery and sharpness results
- **Location:** §3.4–§3.5 (pp. 9–13, ll. 363–477) vs §4 (pp. 13–15).
- **Problem:** Section 3 runs 5.5 pages, delaying the formal statement of Theorem 2 until page 13. Between the prior assumptions (§3.1–3.3) and Theorem 2 (§4), the reader must work through proof machinery ($\Lh$, $\nul$, $\Nl$, the mixture formula (2), and the evidence envelope `lem:ev` — which are then introduced a second time in §5.3), three example priors (repeated in full in Appendix A3), and four post-theorem sharpness/inconsistency results (`prop:C`, Prop. R2.2, Prop. R2.3, Prop. 11). This disrupts the natural flow *assumptions → theorem → proof sketch*.
- **Proposed change:** Keep §3 focused on the prior assumptions ($\Lambda0$, $\Lambda1$, $\LS(H)$, $\LS^\infty$, the class-free form, a tightened Lemma 2, and a brief 1-paragraph motivation explaining why small penalties must carry exponentially small mass). Bring Theorem 2 (§4) forward right after that (around pp. 8–9). Then place the evidence-inflation / inconsistency / sharpness discussion (T-11 `prop:C`, Prop. R2.3, and the brief pointer to Prop. 11) in a focused subsection right after Theorem 2 (or leading into §5), introducing `eq:mix` and `lem:ev` once instead of twice.
- **Priority:** **important**

### N4. Unexplained internal shorthand, acronyms, register IDs, and workspace jargon
- **Location:** Front matter (p. 1, ll. 89, 99, 105), §0.2–0.3 (p. 4, ll. 160, 191–192), §1 (p. 5, ll. 219, 223), §2.3 (p. 7, l. 281), §3.5 (p. 13, l. 476), §4.4 (p. 14, l. 544), §5.3 (pp. 16–17, ll. 593, 597, 619), §5.4 (p. 18, l. 667), Appendix A & Table 4 (pp. 23–25, ll. 896, 934–968, 975), A1–A3 (pp. 26–32, ll. 1030, 1075, 1139, 1141, 1154, 1203, 1245–1247), and `\pending` macro (l. 72).
- **Problem:** Numerous internal project acronyms, register codes, and workspace phrases appear without explanation:
  - Unexpanded acronyms/names: `TD` (ll. 99, 896), `ED` (l. 72; pp. 26, 29), `NOTS` (l. 975), `T21` (ll. 89, 105), `OWNER_RULES` (cited at ll. 191, 219, 544, 963, 1245, yet absent from the Sources list on p. 1).
  - Unexplained rule/register IDs: `ruling Q5` (l. 160), `rule O16` (l. 219), `rule E32` (l. 191), `item O5` (ll. 476, 702), `fact (E3)` (l. 619), `L1`/`L3` (l. 597), `(D1)`–`(D12)` and `(R2.1)`–`(R2.2)` in Table 4, `notes W5, W6, W7` (ll. 968, 1203), `compliance matrix W11` (l. 1075), and `dc1_plots.pdf` (l. 1139, never listed in Sources).
  - Forward-referenced design/prior labels: `P5` and `P6` are mentioned on p. 4 (ll. 191–192) and p. 7 (l. 281) before being introduced on p. 10 (l. 403); `VS` and `S` are used on p. 5 (l. 223) before being defined on p. 23 (l. 910); `gap of type 1` is used on p. 4 (l. 191) before being defined on p. 14 (l. 544).
  - Internal workflow jargon: `council-checked` (used 8 times, never glossed), `frozen T-11 text` / `frozen proof` (ll. 593, 667), `the fixed-scale arms` (l. 962), `not a prior on the menu` (l. 1154), `the pilots for these priors use one value per sample size (0.133031 at n=1000 and 0.132993 at n=4000)` (l. 1247 — never says "pilots" are pilot simulation runs or that the two numbers are values of $\sigma_0$).
- **Proposed change:** Expand `TD` → "Theory Department", `ED` → "Engineering Department", `NOTS` → "NOTS compute cluster", and gloss `T21` and `council-checked` once on p. 1. Add `OWNER_RULES` to the Sources list if rule IDs are kept, and define *"gap of type 1 (an accepted difference between theory and practice)"* on first use (p. 4, l. 191). Drop internal register IDs (`(D1)`–`(D12)`, `(R2.1)`–`(R2.2)`, `W5`–`W7`, `W11`, `E3`, `L1`/`L3`) from reader-facing prose and Table 4, retaining human-readable lemma/proposition numbers. On p. 4 (l. 191) add "(defined in Section 3.4 and Appendix A3)" after P5 and P6, and on p. 5 (l. 223) write "the two simulation signals VS and S (defined in Appendix A)". Replace colloquial jargon with plain English (`as proved in T-11`, `fixed-scale simulation configurations`, `not a candidate prior`, `pilot simulation runs set $\sigma_0=0.133031$ at $n=1000$ and $\sigma_0=0.132993$ at $n=4000$`).
- **Priority:** **important**

### N5. Raw LaTeX `\label` strings used as nouns in prose and as bold node titles in Figure 1
- **Location:** §3.5 (pp. 11–13, ll. 445, 476), §4.4 (p. 14, l. 544), §5.2–5.4 (pp. 16–19, ll. 576–580, 609, 658–697), §6 Figure 1, text & Table 3 (pp. 20–22, ll. 740–768, 813–888), A2 (p. 28, l. 1091).
- **Problem:** Source labels such as `lem:den`, `lem:jc`, `lem:bias`, `lem:ev`, `lem:forms`, `eq:mix`, `prop:C`, and `thm:A` are used directly as grammatical nouns (*"Is `lem:den` still valid?"*, *"Uses: `lem:ev`"*, *"follows from `lem:forms`(e)"*, *"inside `lem:den` and `lem:jc`"*) and as the bold primary headings of boxes in Figure 1 (p. 20). This reads like source-code commentary and forces the reader to mentally decode label strings.
- **Proposed change:** Use plain mathematical names as the prose nouns and primary bold headings in Figure 1 (e.g., **Denominator lemma**, **Bias bound**, **Evidence envelope**, **Mixture formula**, **Lemma 2(e)**, **T-11 general bound**), placing the LaTeX label in smaller font or parentheses only where a cross-file source pointer is helpful (e.g., *"the denominator lemma (`lem:den`)"*).
- **Priority:** **important**

### N6. Proof-sketch and dependence-graph mismatches (Step 6 missing *Where it is used*, unexplained $n_0$ terms, and $\Lambda1$/(T) arrow discrepancies)
- **Location:** §5.3 (p. 17, l. 623), §5.4 Steps 5–6 (p. 19, ll. 683, 689–697), §6 Figure 1, text & Table 3 (pp. 20–22, ll. 763, 797–806, 818–823, 847–852).
- **Problem:** Four small but genuine gaps between §5 and §6 can cause a reader checking the proof map to get lost:
  1. **Step 6 (l. 697)** is the only step in §5.4 that omits a *Where it is used.* line.
  2. **Step 5 (l. 683)** states *"which holds because $x \ge 4$"* without explaining why $x \ge 4$, and **Step 6 (l. 693)** writes $n_0 := \max\{n_I, n_1, n_D(\kappa,r), n_S, \kappa'^2, 2r+2, n_b\}$ explaining only $n_b$ — leaving $\kappa'^2$ and $2r+2$ mysterious.
  3. **$\Lambda1 \to \text{Step 5}$ is unaccounted for:** Step 5 (l. 689) uses $\Lambda1$ directly (substituting $G_n(W) \ge e^{-B_1\dn}$), and Table 3 notes *"its lower bound is inserted in Step 5"*, yet Figure 1 has no arrow from $\Lambda1$ to Step 5 and "Uses that the arrows do not show" (p. 21, l. 821) mentions only $\Lambda1 \to \text{Step 0}$, forgetting Step 5.
  4. **(T) in Step 6 vs Step 5:** §5.3 (l. 623) and §5.4 Step 6 (l. 697) state that (T) is used in both Steps 5 and 6, whereas Figure 1 and Table 3 route `(T)(H,t)` solely to Step 5.
- **Proposed change:**
  1. Add to Step 6 (l. 697): *"`\used` Final step: gives part (b) of Theorem 2 at level $H$, and feeds the strong form via Lemma 2(e)."*
  2. In Step 5 (l. 683), add *"because $x \ge 4(\kappa')^{-1/r}\dn \ge 4$ for $n \ge (\kappa')^2$"*; in Step 6 (l. 695), add *"where $n \ge (\kappa')^2$ ensures $x \ge 4$, $n \ge 2r+2$ and $n_b$ satisfy the bias-bound range $r^r \le \kappa' n^{r-1/2} \le (n/2)^r$."*
  3. Add *"and in Step 5, where $G_n(W) \ge e^{-B_1\dn}$ is inserted"* to the $\Lambda1$ bullet in "Uses that the arrows do not show" (p. 21, l. 821) — or add the arrow in Figure 1.
  4. Make (T)'s usage consistent: since Step 5 already applies (T) to obtain part (a) with $t_n$, drop *"the definition of (T)"* from Step 6's *Uses* line (and update l. 623 to "Step 5"), or else add Step 6 to Table 3's *Where used* cell for `(T)(H,t)`.
- **Priority:** **important**

---

## Useful

### N7. Figure 1 (TikZ dependence graph) visual readability: upward arrow, missing legend, orange/black crossing, and Theorem 1/2 color collision
- **Location:** §6, Figure 1 (p. 20, ll. 712–811).
- **Problem:** Figure 1 is structurally clean, but four visual details reduce scannability:
  1. **Upward arrow:** Every arrow flows downward or horizontally except `(T)(H,t) -> Step 5`, which points **upward** (northeast) because `(T)(H,t)` was placed below `Step 5`.
  2. **No visual legend inside the figure:** Box styles (grey, white thick, dashed rounded, dark grey) and the orange dashed arrow are explained only in a 7-line prose caption.
  3. **Crossing and cramped routing:** The orange dashed arrow `lem:bias -> Theorem 1` crosses the solid vertical arrow `lem:den -> Step 3` at `(11.35, -6.05)`, and the second orange dashed arrow (`lem:bias -> Step 3`) passes tightly along the dotted upstream-block border just above `lem:ev`.
  4. **Existing vs. New color collision on theorems:** Both `Theorem 1` (existing) and `Theorem 2` (new) use the same dark-grey `thm` fill, blurring the Existing/New distinction.
- **Proposed change:** Re-place `Step 5` one tier lower (or widen the middle row slightly) so both `Λ3S(H)` and `(T)(H,t)` feed `Step 5` horizontally or downward; add a compact 1-line visual legend bar (small color/line swatches) at the bottom of the TikZ picture; route the `lem:bias -> Step 3` dashed arrow with slightly more vertical clearance above `lem:ev`; and visually differentiate `Theorem 1` (existing: thin frame, medium grey) from `Theorem 2` (new: thick frame, darker or lightly tinted fill).
- **Priority:** **useful**

### N8. Length review — explicit verdicts on the writer's five cut/shortening candidates
- **Location:** Table 1 (p. 4, ll. 162–184), §2.4 (p. 7, l. 296), §3.4 (p. 10, ll. 393–399), §3.5 (p. 12, ll. 470–474), §4.1 (p. 13, ll. 483–495) & §5.3 (p. 16, l. 597).
- **Problem:** At 32 pages, the note is noticeably long for a stand-alone exposition of one theorem, and several pieces slow down the narrative or duplicate other sections.
- **Proposed change** (verdict on each of the five candidates):
  1. **Symbol table (`Table 1`, p. 4): MOVE to the end of the main text (or end of the note) and fix (see N13).** In §0.2 it interrupts the introduction with forward pointers to symbols from §§3–4; placed at the end of §6 (or as a final glossary page), it stays available as a lookup table without slowing the opening.
  2. **Theorem 1 restated: KEEP §4.1 (lightly trimmed), CUT the duplicate restatement in §5.3 (p. 16, l. 597).** Theorem 2 directly references Theorem 1's constants $(M, C_I, n_I)$ and rate, so §4.1 makes §4 self-contained (its 3-line *Reading* paragraph can be folded into §4.4). The *second* formal restatement in §5.3 (l. 597) is redundant and introduces conflicting T-11 notation (`L1`, `L3`, `C`); replace it with a 2-line back-reference to §4.1.
  3. **`lem:T(b),(d)` (§2.4, p. 7, l. 296): KEEP `(b)`, CUT `(d)`.** Do **not** cut `lem:T(b)`: Appendix A2 (p. 28, l. 1091) and Table 4 (rows L6–L7) explicitly use `lem:T(b)` to prove (T) for Gaussian and mixed-normal noise. By contrast, `lem:T(d)` (uniform integrability, no rate) is never used anywhere else in the note and can be cut (or reduced to a brief parenthetical).
  4. **Prop. R2.2 (§3.4, p. 10, ll. 393–399): SHORTEN to 2–3 sentences.** Its first two bullets repeat Lemma 2(c)–(d) from six lines above; only the undecidability at the boundary $H = b(\kappa)$ is new. Fold it into the summary paragraph at l. 391 (saves ~10 lines, zero loss of content).
  5. **Phase A Prop. 11 (§3.5, p. 12, ll. 470–474): CUT / MOVE to a 2-sentence takeaway or companion note.** It introduces four single-use symbols ($\bar H, \gamma, C_N(c), \epsilon$), applies only at the median on a small constant window $[c, 2c]$, is not part of the proof, and is informative only for large $H$. Replace the paragraph with 2 plain sentences pointing to Phase A, Proposition 11 (`prop:N`).
- **Priority:** **useful**

### N9. Additional length and redundancy cuts (~4–5 pages recoverable without losing content)
- **Location:** §0.3 (pp. 4–5) vs §4.4 (pp. 14–15); §3.4 (p. 10, ll. 401–406) vs A3 (pp. 29–31); §5.3 (pp. 16–17, ll. 591–625) vs Table 3 (pp. 21–23); §6 prose (p. 21, ll. 813–815); Appendix A1–A3 audit notes (p. 26 l. 1028, p. 27 l. 1075, p. 29 l. 1139, p. 32 ll. 1250–1259).
- **Problem:** Beyond the five candidates in N8, four blocks of repetition and process chatter add ~4–5 pages:
  1. **§5.3 repeats §§2–4 and Table 3:** Five of the eight entries in §5.3 (`eq:mix`, Theorem 1, `lem:ev`, `lem:forms`, `def:T`/`lem:T`) are already stated in §§2–4 and listed a third time in Table 3; only `lem:den`, `lem:jc`, and `lem:bias(b)` are genuinely new there.
  2. **Scope limits repeated 2–4 times:** All five scope limits are written out in §0.3 and repeated in §4.4, and the learned-scale gap is repeated a third and fourth time in Appendix A and A3.
  3. **Three example priors repeated in §3.4 and A3:** Formulas for $a_n$, $\psi(x)$, P5, P6, and the linear-shape Gamma appear in §3.4 (p. 10) and again in full in Appendix A3 (pp. 29–31).
  4. **Inline audit/provenance chatter in Appendix A1–A3:** Notes on DC1's omitted $n=256{,}000$ row (p. 26), the 23 inadmissible entries in `tab:ass:margins` (p. 27), the clipped title in `dc1_plots.pdf` (p. 29), and "What is new in the dossier, and its standing" (p. 32) interrupt the statistical checks.
- **Proposed change:**
  1. Slim §5.3 down to a short "Three T-11 lemmas used in the proof" subsection (`lem:den`, `lem:jc`, `lem:bias(b)`), letting Table 3 serve as the full inventory.
  2. Keep §0.3 as a tight 5-line bulleted preview (one sentence per limit), and let §4.4 and the boxed GAP in A3 carry the full explanations once.
  3. Condense §3.4's "Three priors, as examples" to 4 lines pointing to Appendix A3 for formulas and bounds.
  4. Consolidate the four internal audit/provenance items into one compact "Audit and provenance notes" block at the end of Appendix A (or move them to a companion note).
- **Priority:** **useful**

### N10. Visually separate the boxed GAP from the two "Pending ED jobs J1/J2" slots, and tailor placeholder headers
- **Location:** `\pending` macro (l. 72), A1 (p. 26, l. 1030), A2 (p. 29, l. 1141), A3 (p. 32, l. 1240), Table 4 row S2 (p. 25, l. 963).
- **Problem:** The permanent **GAP** box (p. 32) and the two temporary **Pending ED jobs J1/J2** slots (pp. 26, 29) use the exact same plain black `\fbox`, making them look visually identical when scanning the PDF. In addition, the p. 26 box header says *"Pending ED jobs J1/J2; tables to be inserted"* even though that slot is only for Job J2 (part 1) and holds a single table. Finally, the GAP box sits on the very last page without a direct pointer from Table 4 row S2.
- **Proposed change:** Use `xcolor` (already loaded) to give the **GAP** box a distinct visual treatment (e.g., a light tinted background or thick colored left accent border) and the pending slots a light-grey or dashed border. Parameterize `\pending` so p. 26 reads **"Pending Engineering job J2 (part 1); table to be inserted."** and p. 29 reads **"Pending Engineering jobs J1 and J2 (part 2); tables to be inserted."** In Table 4 row S2 (l. 963), add "(boxed in Section A3)" so the reader sees immediately where the full gap discussion lives.
- **Priority:** **useful**

### N11. Orphan *Meaning.* heading on page 6 and Table 2 floating past its own reference to $K_n$ on page 15
- **Location:** §2.3 (p. 6, l. 269) and §5.2 (pp. 15–16, ll. 569–583).
- **Problem:** (a) On p. 6, the heading *Meaning.* sits orphaned as the very last line of the page, detached from its bulleted list at the top of p. 7. (b) In §5.2, Table 2 floats to the top of p. 16, so p. 15 says *"Here $K_n$ is the localization set"* before the reader has encountered $K_n$ in Table 2.
- **Proposed change:** (a) Prevent page breaks between `\means` and a following `itemize` (e.g., define `\meanslist` with `\par\smallskip\noindent\emph{Meaning.}\par\nobreak` or use `needspace` before `\means`). (b) In §5.2 (l. 583), rewrite as *"In Table 2, $K_n$ denotes the localization set: ..."* (and/or adjust float placement so Table 2 sits before l. 583).
- **Priority:** **useful**

### N12. Appendix Table 4: forward terms, 35-vs-26 row count, raw line-number citations, and row Pr.11 styling
- **Location:** Appendix A, Table 4 (pp. 24–25, ll. 920–966).
- **Problem:**
  1. Rows L6–L10 (p. 24) use *"primary pair"*, *"sharper pairs"*, and *"$h_\tau$"* before those terms are defined in A2 (p. 28).
  2. Line 966 reports *"Count. 35 rows of the dossier: 31 PROVED, 3 EMPIRICAL, 1 GAP"*, while Table 4 physically prints 26 lines (because T2–T7, L2–L4, and L6–L7 are collapsed), which can momentarily look like a counting error.
  3. The Source column cites raw `.tex` line numbers (`l.269–279`, `l.116`, `l.366`, `l.425`, `l.686`), which are fragile and unhelpful in a PDF.
  4. Row Pr.11 (p. 25, l. 958) prints *"The failure at $H=c_a\psi(\frac12)$ itself is new in the audit, not council-checked"* in roman type, whereas the "Four labels" legend (p. 23, l. 903) styles that fourth label in italics.
- **Proposed change:** Add a 1-sentence gloss before Table 4 explaining that "primary/sharper pairs" are two proved $(H,t)$ choices for (T) and $h_\tau$ is the limiting mean check loss (details in A2). Change l. 966 to *"35 dossier rows (grouped into 26 lines above): ..."*. Replace raw line numbers in the Source column with named lemmas/sections/tables where available. Italicize the audit caveat in row Pr.11 to match the legend.
- **Priority:** **useful**

### N13. Table 1 (`tab:symbols`) wrong pointers & omissions; Table 3 (`tab:graph`) status-column inconsistency & 2-row spillover
- **Location:** §0.2 Table 1 (p. 4, ll. 162–184); §6 Table 3 (pp. 21–23, ll. 829–889).
- **Problem:** (a) Table 1 points $\ts$ to Section 1 (defined in §0.2, l. 135) and $\sigma_0, \rho_\tau$ to Section 2 (defined in §0.2, ll. 141–143), while omitting $a_\tau$, $\Delta_n^2$, $D$, $\Pi(\cdot\mid y)$, and $(C_D, C_1, C_1')$. (b) In Table 3, column 2 is titled *"Source and status"*, yet under *Hypotheses of Theorem 2* only $\LS(H)$ and `(T)(H,t)` show a status (`NEW`), while the first three hypothesis rows show none; and the table spills just two rows onto page 23.
- **Proposed change:** (a) Fix the two "Where" entries in Table 1 and add $a_\tau$, $\Delta_n^2$, $D$, and $C_D, C_1, C_1'$ (when relocating Table 1 per N8). (b) In Table 3, either add `EXISTING` to the first three hypothesis rows or move `NEW` out of those two cells into a consistent convention; tightening §6's text (per N9) will pull those last two rows cleanly onto page 22.
- **Priority:** **useful**

### N14. Clarify "(M)", the subscripts $C_{sb}$ and $C_{bv}$, and the standing assumptions of `lem:den`
- **Location:** §2.4 (p. 7, l. 288), §3.2 (p. 8, ll. 330–332), §5.3 (p. 16, ll. 599–606).
- **Problem:** (a) §2.4 (l. 288) calls (M) *"the moment condition of T-11's learned-scale corollary"*, yet displays a tail-probability bound on the average check loss (and then states the actual moment bound on l. 292). (b) §3.2 (l. 332) introduces $C_{sb}$ and $C_{bv}$ without explaining what the subscripts stand for (`sb` is never explained anywhere in the note). (c) §5.3 (l. 599) states `lem:den` starting with *"Let $\Lambda0$ hold"* and uses $C_1$ inside $C_D$, without reminding the reader that Assumptions A and B are in force.
- **Proposed change:** (a) Rewrite l. 288 as *"(M) is the check-loss tail condition of T-11's learned-scale corollary (implied by a $(1+\frac{1}{2r})$-moment bound)."* (b) On l. 332, write *"$C_{sb}$ (small-ball constant) and $C_{bv}$ (bounded-variation bias constant) depend only on $r$."* (c) On l. 599, open with *"Under A and B, let $\Lambda0$ hold."*
- **Priority:** **useful**

### N15. Appendix Table 6 (`tab:AB`) header grouping and $\tau$ ordering; Table 5 (`tab:radii`) alignment
- **Location:** Appendix A intro (p. 23, l. 912), A1 Table 5 (p. 26, ll. 997–1011), A2 Table 6 (p. 27, ll. 1053–1073).
- **Problem:** (a) In Table 6, `\multicolumn{2}{c}{Gaussian\qquad}` pulls the "Gaussian" and "Beta" headers slightly left of center over their $(\fl,\fu)$ columns, and there are no `\cmidrule` rules grouping the pairs. Moreover, $\tau=0.95$ appears above the horizontal rule while $\tau=0.90, 0.93$ appear below it, without explaining that the two blocks are core levels vs. upper-tail levels (same unexplained split on p. 23, l. 912). (b) In Table 5, the two numeric "Computed" columns are left-aligned (`ll`) and column 3's header wraps onto an awkward single `n > 3` line.
- **Proposed change:** (a) In Table 6, remove `\qquad` from inside `\multicolumn`, add `\cmidrule(lr){2-3}\cmidrule(lr){4-5}\cmidrule(lr){6-7}` (from `booktabs`), and state *"Top block: five core levels; bottom block: six upper-tail levels"* in the caption (and on p. 23, l. 912). (b) In Table 5, right-align the numeric columns (or center the hyphenated ranges) and shorten column 3's header to `Certified $\Vb$ (all $\tau$, $n>3$)`.
- **Priority:** **useful**

---

## Cosmetic

### N16. Use `\approx` instead of `=` for rounded decimal approximations of irrational constants
- **Location:** A1 (p. 26, ll. 991, 1026, 1028), A2 (p. 28, l. 1116), A3 (pp. 29–31, ll. 1146, 1162, 1215, 1221).
- **Problem:** Exact `=` is printed before rounded decimals of irrational numbers, e.g., $16\pi^2 = 157.914$, $\psi(\frac12) = \log 2 - \frac12 = 0.1931$, $\psi(2) = 1 - \log 2 = 0.3069$, $4\log(4e) = 9.55$, $\frac{\log 4}{\psi(1/2)} = 7.18$, $c_a\psi(\frac12) = 0.1931 c_a$, and $h_\tau/\sigma_0 = 0.8865$.
- **Proposed change:** Replace `=` with `\approx` before rounded decimals (e.g., `$16\pi^2 \approx 157.914$`, `$\psi(\frac12) = \log 2 - \frac12 \approx 0.1931$`).
- **Priority:** **cosmetic**

### N17. Minor math typography and notation polish
- **Location:** §0.2 (p. 3), §2.4 (p. 7, l. 296), §3.2 (p. 8, l. 330; p. 9, fn. 2), §4.2 (p. 13, l. 507), §5.3 (p. 17, l. 613), A1 (pp. 25–26, ll. 987, 991), A3 (p. 29, l. 1146; p. 30, l. 1179).
- **Problem:** Six small typographic blemishes:
  1. Crowded double superscripts in $\kappa'^{-1/r}$ (l. 330), $\kappa'^{1/r}$ (l. 507), and $\Vs{}^2$ (l. 613, which renders as $V^{*2}$).
  2. *"Logarithms are natural"* appears only on p. 29 (l. 1146), well after $\log$ is used throughout §3.
  3. Footnote 2 on p. 9 (l. 339) remarks on $C_I$ before $C_I$ is introduced in §4.1 (p. 13).
  4. A1 integrals ($\int_0^1 |Q'''|$, ll. 987, 991) omit $du$, whereas A2 writes $\int_0^1 m(u)\,du$ (l. 1108).
  5. Inline `\frac1{2r}` (ll. 296, 1079) crowds the line compared to `1/(2r)` (l. 292).
  6. On p. 30 (l. 1179), the P5 table's 4th column header (*"The condition at level $H$ cannot start before"*) is overly wordy.
- **Proposed change:** Write $(\kappa')^{-1/r}$, $(\kappa')^{1/r}$, and $(\Vs)^2$; state *"All logarithms are natural"* once in §0.2 and remove the late note on p. 29; move the $C_I$ part of footnote 2 to §4.1; add `\,du` to A1 integrals; use `1+1/(2r)` inline; and shorten p. 30's header to `Earliest possible onset of $\LS(H)$`.
- **Priority:** **cosmetic**

### N18. Mixed UK/US spelling, fragmented "What is not claimed" paragraph, and split Page 1 TOC
- **Location:** Front matter (pp. 1–2, l. 110), §2.3 (pp. 6–7, ll. 262, 271, 273), §3.5 (p. 11, l. 441; p. 13, l. 476), §5.2 & §5.5 (pp. 15–19, ll. 578, 583, 586, 702), §6 (p. 22, l. 855).
- **Problem:** (a) British `realised` (ll. 262, 271, 273, 441) is mixed with American `localization` / `localize` (ll. 578, 583, 586, 702, 855). (b) *"What is not claimed"* (p. 13, l. 476) consists of four consecutive sentence fragments (*"That (T) itself is necessary. That $\Lambda1$ is necessary. Anything about..."*). (c) The Table of Contents splits across pages 1 and 2, with only Section 0 sitting at the bottom of page 1.
- **Proposed change:** (a) Standardize on US spelling (`realized`, matching `localization`). (b) Rewrite l. 476 as complete sentences or a short 3-bullet list (*"This note does not claim that..."*). (c) Put a `\clearpage` before `\tableofcontents` (or tighten p. 1's Sources list and footnote 1) so the Table of Contents appears together on one page.
- **Priority:** **cosmetic**
