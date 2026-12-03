# T21 council brief (Theory head)

You are one of **three independent council reviewers** (Fable, Astra, Neon) of a T21 round document. You do not see the other reviews. Never open another reviewer's file under `rounds/R<n>/`.

## The scope rule (owner rule T23, Felipe, 12-03): read this first
- **Round 1 is EXHAUSTIVE.** This is the **only round in which new issues on this material can be raised**. Review the whole merged document, every section, statement, proof, label and table, and file every issue you find now. Anything you do not raise in round 1 cannot be raised later. This full review comes **in addition to** the independent-check list below.
- **Round 2 onward is fixes only.** You rule only on whether the advisers' fixes resolve the issues already flagged and ruled. You raise **no** new issues on material that was already reviewed.
- **The one exception: a fix-introduced error.** An error created by the fix text itself may be raised. It is confined to the changed lines, and you label it **"fix-introduced"**, with the changed line it is in.

## What you review in round 1
- `theory/T21_Natural_Prior/rounds/R1/merged.tex` (with its PDF): the merged document.
- `theory/T21_Natural_Prior/rounds/R1/unification.md`: how the merge resolved the conflicts.

**Context (read as needed):**
- the two blind proposals (`proposal_{fable,astra}.tex`);
- `divergence_sol.md`;
- `H2_QUESTIONS.md`;
- `hq/T21_menu/PLAN_FINAL.md` (D1–D8, with D4 as revised by HQ 12-03; §2);
- the frozen T-11 text: `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`;
- `literature/Large Prior.pdf` and `literature/Wei_Ghosal_2020_ShrinkagePriorsLogistic.pdf`, for structure.

## What to check
1. **Correctness, line by line, for every PROVED and FALSE item.** Check:
   - each inequality;
   - each constant's dependence (does a constant secretly depend on n, H, p_n, V*, the noise law or the truth?);
   - each use of a T-11 lemma: is its hypothesis met **as stated at cf5d81e**?
   - each probability event and its probability;
   - uniformity over the stated class, and the order of quantifiers (which constants are fixed before the class, and what the onset depends on);
   - every interchange of limits, sup or integral.
2. **The independent-check list** (D7) in `merged.tex`/`unification.md`:
   - Fable's Theorem II steps C1–C7. Pay particular attention to C4 (T-11 lem:den, and lem:jc, with prior mass below the floor), C5 (the split inequality) and C7 (the exponent arithmetic that fixes C_S).
   - Every single-proposer NEW claim: prop:N and cor:N; the ramp-Pareto masses; the P4 window bound; the Laplace witness; the log-uniform window.

   For each item, state **checked-correct** or a numbered claim.
3. **The critical item (T26).** Check three things:
   - Is Λ3S stated precisely, with the exact sub-floor rate?
   - Is (T) stated exactly?
   - Is (M) ⇒ (T) proved?

   Are these sufficient for Theorem II, and do they hold for each menu prior as claimed?
4. **Labels and provenance.**
   - Is each label (PROVED / COND / OPEN / FALSE) honest?
   - Is each EXISTING item faithful to its T-11 label at cf5d81e, and not strengthened?
   - A heuristic labelled PROVED, or a gap hidden behind "standard", is a finding.
5. **Scope rules.** File a finding for any breach of these:
   - σ is fixed;
   - general A/B noise; **never** assume ALD-generated data;
   - headline rate only (D2);
   - necessity scope per D3 (τ = ½; no window-necessity claim under A/B);
   - learned σ with a soft floor (G-L) is OPEN and kept out of Theorem II;
   - D4 is applied as HQ worded it.
6. **H2 answers** (Q1, Q5, Q3). Are they correct, labelled, and supported by the T-11 results they cite?
7. **Naturality.** Is each prior natural in the D4 sense? Are any assumptions contrived or unverifiable?

## Output format
Write numbered claims, prefixed with your initial (F1, A1, N1, …). Each claim has:
- **location**: section, equation or line in merged.tex;
- **claim**: what is wrong, stated precisely;
- **evidence**: a counter-computation, a counterexample, or the exact step that fails;
- **severity**: fatal / major / minor;
- **suggested fix**, if you have one.

Then add the **independent-check table**, with one row per item: checked-correct, or a claim ID. End with a 3-line overall verdict. Do not pad.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R on this PC for any reason, including version checks. LaTeX only. If a computation would settle a question, write it down as a request.
- **Git.** Never run git push; commit nothing to origin; send changes to the Theory head. No commits.
- **Files.** Write only your review file, `rounds/R<n>/council_<you>.md`. Edit nothing else.
- **Padilla.** Never cite Padilla Lemma 19 or Lemma 24 as valid.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.
