# W22 writers: common instructions (read in full before drafting)

The authority for this task is `writing/W22_Proof_Readability/BRIEF.md` (Felipe, 12-09; OWNER_RULES P13). Read it first. Everything below implements it.

## Files
- **Baseline:** `paper/sections/appendix_theory.tex` at commit `855ccecc` (645 lines; Lean-verified, post-W21). For a clean view, run `git show 855ccecc:paper/sections/appendix_theory.tex`.
- **Working copies.** The appendix is split into two part files; each writer edits ONLY their own:
  - `writing/W22_Proof_Readability/parts/T1.tex`: baseline lines 1–480 (A.1–A.11). Owned by the **T1 writer**.
  - `writing/W22_Proof_Readability/parts/T2.tex`: baseline lines 481–645 (the comment block before A.12, then A.12–A.13). Owned by the **T2 writer**.
- **Do NOT edit anything in `paper/`.** The Writing head assembles the parts into `paper/sections/appendix_theory.tex` at the end.
- **Building.** To check that your text compiles in context, run from the repo root:
  `sh writing/W22_Proof_Readability/parts/scratch_build.sh <your scratchpad dir>/w22build`
  It copies the paper to that folder, assembles both parts, builds, and prints the errors, undefined references and overfull boxes. Target: 0 of each in your sections.
- **A.1 (Notation and conventions)** lives in T1.tex, and the T1 writer owns it. If the T2 writer needs a change in A.1 (a symbol, a convention, removed housekeeping), append the request to `writing/W22_Proof_Readability/parts/A1_REQUESTS.md` (who, what, why), and the T1 writer applies or answers it in the same file. The T1 writer checks that file periodically and before finishing. Neither writer renames a symbol the other's part uses without a request.
- **Labels that other files reference must stay**, exactly: `app:proofs`, `pf:prop:exprior`, `pf:sec:joint`, `pf:sec:mix`, `pf:sec:prior` (see `parts/EXTERNAL_LABELS.txt`). Keep every other `\label` too, unless it is genuinely unused; and if you remove one, grep both parts for `\ref`/`\eqref` to it. Cross-references between T1 and T2 (T2 cites many T1 lemmas and equations) must keep resolving.

## Mandatory reading before drafting
- Read the proofs in `literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf` yourself, to absorb the cadence, pacing, display habits and level of detail.
- A support worker is writing `writing/W22_Proof_Readability/STYLE_NOTES.md` from the same PDF. Use it when it appears; don't wait for it.

## Felipe's six directives (apply them systematically to every lemma and proof in your part)
1. **Roadmap.** Keep A.2 (the outline of Theorem 1's proof); do not cut it (O1 is NOT applied). Give A.12 (Theorem 2) clear high-level framing too.
2. **Per-lemma intuition.** Right before or right after each lemma, add a few sentences or a short paragraph on what it says intuitively, why it is needed, and its role in the proof.
3. **Drop Lean/AI over-justification of elementary facts.**
   - Remove citations of facts every reader knows, such as "is Pythagoras" in Lemma 1(c).
   - Remove Lean housekeeping detours, such as inline $\mathrm{pr}\otimes\bar\nu$-integrability checks and "whose proof does not use Assumptions A and B" in `pf:lem:jc`.
   - Remove boilerplate Tonelli/Fubini/Borel-measurability prose in A.1 and throughout. One standing sentence in A.1 ("all functions below are measurable and the interchanges of integrals are justified by nonnegativity or integrability") is the typical journal treatment.
   - Keep every genuinely non-trivial step rigorous at JASA/JRSSB level.
4. **Clean constants.** Replace Lean-artifact decimals (e.g., $0.48$ in $\mathrm{pr}(|\gamma|\le t)\ge 0.48\min\{t,1\}$, Lemma 4 / `pf:lem:sb`) with generic constants ($c, C>0$ depending only on $r$, and so on) or simple fractions that are TRUE.
   - Never introduce a false constant. Example: $\sqrt{2/\pi}\,e^{-1/2}\approx0.4839<1/2$, so $1/2$ would be false there; use a generic $c>0$.
   - If a decimal propagates into a downstream explicit constant (for example, in a displayed constant of a theorem's proof), switching to a generic constant must keep the downstream statement valid, as "a constant depending only on …". Never change any constant that appears in a theorem or proposition STATEMENT in `theory.tex`; those stay as they are.
5. **Natural notation.** Replace terse symbolic shorthand with prose: for example, "$W\ni i_0$" (Lemma 11 / `pf:lem:interp`) becomes "a window $W$ containing $i_0$". Scrub similar shorthand throughout.
6. **Unpack walls of inline math** (Lemma 1, Lemma 8 / `pf:lem:jc`, Lemma 11 / `pf:lem:interp`, and every similarly compressed proof) into clean multi-step prose with displayed equations, aligned chains, and named steps where helpful. Readability comes before W21's page compression; moderate growth is fine.

## Hard invariants
- **Mathematics:** no change to any lemma, proposition or theorem statement's mathematical content: hypotheses, conclusions, quantifiers, ranges of $n$, which constants depend on what. Wording of a lemma statement may be smoothed only if the mathematics is identical.
  - Do not weaken any conclusion. In particular, keep the $n^p\eta_n\to0$ clause in the Theorem 2 chain.
- **Proof strategy:** keep exactly the Lean-verified one. No new proof route; do NOT apply O2. Every step of the baseline must still be present in substance; it may be reworded, expanded or reorganized into steps, never skipped unless it is an elementary fact (directive 3).
- **Style:** `theory.tex`, `appendix_assumptions.tex` and `main.tex` are read-only. Follow rule W3: natbib `\citet`/`\citep`; a paragraph after a display does not open by repeating the display's label; abbreviations are defined once.
  - Math in LaTeX. No asymptotic caveats. Say "support condition", never "hard/soft floor". No "P2". No repo paths or internal labels in rendered text.
  - Provenance LaTeX comments may be kept, trimmed or removed; they do not render.
- **Escalate, don't fix.** If you believe a baseline step is wrong or has a gap, do NOT silently fix it. Note it in your log for the Writing head; it goes to HQ and Theory.
- **No compute:** no R or Python. LaTeX builds only. Do not commit or push.
- **Usage limits:** pause until reset; never switch provider or account.
- **Edit with care:** use targeted edits. When you add a `%` comment, make sure no text follows it on the same source line, because the comment silently swallows the rest of the line. After a scripted change, diff and check.

## Support workers
You may spawn support workers ONLY on provider `claudeAgent_claude_third` (Claude Third), with models `claude-opus-5-5`, `claude-sonnet-5-5` or `claude-haiku-5-5`. Use them for things like a label/ref audit, an overfull-box hunt, a diff log, or drafting the unpacking of one proof. You must read everything a helper writes before it goes into your part; you own the result. Give each helper a precise brief. Helpers edit only files you assign them, and never `paper/`.

## Your log (required)
Write your log at `writing/W22_Proof_Readability/LOG_T1.md` or `LOG_T2.md`. For each lemma, proposition and proof in your part:
- what changed, per directive: intuition added, justifications dropped, constants replaced (old → new, and why the new one is valid), notation changed, unpacking;
- a one-line statement that the mathematical content and the proof strategy are unchanged.

Also list: labels added or removed; A.1 requests made or answered; any suspected baseline gap; and the page range of your part in the scratch build.

## Final reply
Your part's page count (start and end page in the scratch build); a summary by lemma; constants replaced; any suspected gaps; the build status.
