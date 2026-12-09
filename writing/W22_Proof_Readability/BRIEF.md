# W22: Human-Readable Proof Rewrite for JASA / JRSSB

**Authority & Baseline:** Felipe's order of 2026-12-09 (`hq/OWNER_RULES.md` P13). Baseline commit: `855ccecc` (`paper/sections/appendix_theory.tex`, 645 lines, post-W21 and Lean-verified). Target journals: **JASA / JRSSB**.

## 1. Roster & Providers (Exact)

- **Fable T1 writer:** `claude-fable-5-2` on `claude-personal` (`effort: "high"`). Owns `paper/sections/appendix_theory.tex` Sections A.1 (`pf:sec:notation`, coordinated with T2), A.2 (`pf:sec:outline`), A.3 (`pf:sec:reduction`), A.4 (`pf:sec:coord`), A.5 (`pf:sec:mix`), A.6 (Spline approximation), A.7 (Prior mass), A.8 (Denominator), A.9 (Localization), A.10 (`pf:sec:shells`), and A.11 (`pf:sec:main`) — lines 1–494 of baseline `855ccecc`.
- **Fable T2 writer:** `claude-fable-5-2` on `claude-personal` (`effort: "high"`). Owns `paper/sections/appendix_theory.tex` Sections A.12 (`pf:sec:joint`) and A.13 (`pf:sec:prior`, Truncated Gamma prior) — lines 495–645 of baseline `855ccecc` — and aligns shared notation in A.1 with the T1 Fable writer.
- **Support workers (as many as needed):** `claude-opus-5-5`, `claude-sonnet-5-5`, and `claude-haiku-5-5` on `claudeAgent_claude_third` (Claude Third). Roles: style extraction from the Padilla PDF, LaTeX integration, label/cross-reference audit, `latexmk` builds, overfull-box cleanup, and diff assembly. No R or Python compute (LaTeX and read-only text/PDF inspection only, per `OWNER_RULES.md` E2a).
- **Unique final verifier:** Exactly **one** `gemini-4-neon` agent on `antigravity` (`thought_level: "high"`), invoked **after** both Fable writers finish and the unified `paper/sections/appendix_theory.tex` is assembled, to verify **both** Theorem 1 and Theorem 2 proofs (plus Proposition `pf:prop:exprior`) against baseline `855ccecc` for full mathematical equivalence, valid constants, preserved hypotheses/conclusions, and zero gaps.
- **Usage limits (P3):** On a usage limit, pause until reset; never switch provider or account.

## 2. Mandatory Reference Reading (Before Drafting)

- **`literature/Padilla_Risk Bounds for Quantile Trend Filtering.pdf`** (51-page local PDF on disk, untracked in git): Madrid Padilla & Chatterjee (2022), *Risk bounds for quantile trend filtering* (Biometrika). Both Fable writers must read its proofs before drafting to match human statistical-theory cadence, pacing, equation displays, and level of detail.
- Optional secondary reference on disk: `literature/Wei_Ghosal_2020_ShrinkagePriorsLogistic.pdf`.

## 3. Felipe's Editorial Directives (Apply Systematically Across All 18 Lemmas & 20 Proofs)

1. **Keep the big-picture roadmap:** Keep Section A.2 (`Outline of the proof of Theorem 1`) — do **not** apply optional cut O1. Give Theorem 2 (`A.12`) clear high-level framing as well.
2. **Per-lemma intuition & signposting:** Add a few clear sentences (or a short paragraph) right before or right after each lemma explaining intuitively what the lemma says, why it is needed, and its role in the overall proof.
3. **Strip Lean/AI-style over-justification of elementary facts:** Remove explicit citations of elementary facts every reader knows (e.g., `"is Pythagoras"` in Lemma 1(c), line 151) and Lean-formalization housekeeping detours (e.g., inline $\mathrm{pr}\otimes\bar\nu$-integrability checks and `"whose proof does not use Assumptions A and B"` in Lemma 8 / `pf:lem:jc`, lines 281–284, plus boilerplate Tonelli/Fubini/Borel-measurability prose in A.1 line 35 and across the appendix). Keep every genuinely non-trivial step clear and rigorous at JASA/JRSSB level.
4. **Replace weird/ugly numerical constants:** Replace Lean-artifact decimals like `0.48` in `\pr(|\gamma|\le t)\ge 0.48\min\{t,1\}` (Lemma 4 / `pf:lem:sb`, line 220) and any similar awkward numeric constants with clean or generic constants ($c, C > 0$ depending only on $r$, or simple valid fractions). **Critical:** never substitute an invalid constant (e.g., $\sqrt{2/\pi}e^{-1/2} \approx 0.4839 < 1/2$, so use a generic positive constant $c$ or a valid clean bound rather than a false $1/2$).
5. **Replace awkward/unnatural notation:** Replace $W \ni i_0$ (Lemma 11 / `pf:lem:interp`, line 339) with natural prose (`"a window $W$ containing $i_0$"`), and scrub similar terse or unnatural notation throughout.
6. **Unpack walls of inline math:** Rewrite cramped inline proofs (such as Lemma 1, Lemma 8 / `pf:lem:jc`, Lemma 11 / `pf:lem:interp`, and all similarly compressed proofs) into clean multi-step prose with displayed equations and breathing room. **Page budget (Felipe, 2026-12-09):** readability for JASA/JRSSB referees takes priority over W21 page compression; a few extra pages over the 72-page baseline are fine, as long as the manuscript does not blow out by more than **5–10 extra pages** total (target at most ~77–82 pages overall).

## 4. Hard Invariants & Scope

- Edit **only** `paper/sections/appendix_theory.tex` (and rebuild `paper/main.pdf`). Do **not** alter theorem, proposition, or assumption statements in `paper/sections/theory.tex`, `paper/sections/appendix_assumptions.tex`, or `paper/main.tex`.
- Preserve the Lean-verified proof strategy (no speculative new proof route; do **not** apply optional cut O2) and do **not** weaken any lemma conclusion (in particular, keep the restored $n^p\eta_n \to 0$ clause in Theorem 2).
- Preserve every `\label{...}` referenced elsewhere in `paper/`. Follow standing rule W3 (`\citet`/`\citep`, no opening a paragraph by repeating the label of an immediately preceding display, abbreviations defined once).

## 5. Deliverables, Build & Handoff

- Working notes, drafts, and logs live in `writing/W22_Proof_Readability/` (including Neon's final verification report `NEON_VERIFICATION.md` and a summary `LOG.md`).
- Clean local build (`latexmk -pdf -bibtex -interaction=nonstopmode main.tex` in `paper/`): 0 errors, 0 undefined references/citations, 0 multiply defined labels, clean layout in Appendix A (no unresolved overfull boxes).
- Commit locally with **explicit file paths only** (`OWNER_RULES.md` E3; never `git add -A` or `git commit -a`; never push).
- Message HQ (`mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20`) via `t3_thread_send` with: commit hash, page counts (whole paper, T1 proof, T2 proof), summary of edits, and Neon's verdict. HQ will push to `origin/main` and immediately update Overleaf.
