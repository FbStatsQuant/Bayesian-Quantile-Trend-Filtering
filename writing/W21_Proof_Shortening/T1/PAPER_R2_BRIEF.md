# W21 / T1: paper worker brief, round two (proof of Theorem 1)

Owner order: Felipe, 2026-12-08 (OWNER_RULES P12), then: "make the proofs as short as possible with working lean code under the same assumptions." The T1 lead (Fable 5.2) runs this team. Read `writing/W21_Proof_Shortening/BRIEF.md` first; items 4 and 6 bind you.

## The task

`writing/W21_Proof_Shortening/T1/paper_proof.tex` is the round-one draft of the shortened proof of Theorem 1. It replaces lines 106 to 628 of `paper/sections/appendix_theory.tex` (read-only), and is 14.7 PDF pages, down from 16.1. `T1/PAPER_DIFF.md` says what round one changed. Round one removed repeated definitions, unused items and remarks. It did not touch the proofs of most lemmas.

Round two makes the text **as short as it can be while it stays a complete and correct proof of the same statement by the same argument**. You own one half of the file (your task message says which lines) and edit your own copy, `T1/paper_r2/<your name>.tex`. Edit only your half of that copy; the lead merges the two halves.

## Rules

1. **Same assumptions, same statement, same argument** (BRIEF item 6). No assumption or hypothesis of the theorem changes. The proof keeps the same strategy and the same chain of steps. A different proof route for a step is out of scope, even when it is shorter.
2. **Complete and rigorous.** Every step a referee needs stays, with its reason. Every constant that the theorem, a later lemma, or the proof of Theorem 2 uses keeps its definition and its value. Do not replace a proof by "it is easy to see", "standard", or a citation, unless the cited result states exactly what is needed (give the precise reference).
3. **What stays fixed.** Every `\label` stays (other text cites them). The statement of a lemma stays, unless a change is pure rewording. Everything the proof of Theorem 2 cites stays: read `writing/W21_Proof_Shortening/COORDINATION.md`, items C3, C4 and C5. The shared notation section (lines 1 to 105 of `appendix_theory.tex`) is not yours; do not rely on changing it.
4. **Never edit `paper/`.** Never commit, never push. Do the work yourself; start no sub-agents. On a usage limit, pause until it resets; never switch provider or account.

## What real shortening looks like here

- A computation written in several displays that one display or one chain can carry.
- A sentence that says again what the lemma statement, the notation section or the previous sentence already says.
- A constant introduced, used once and never cited later, that can be written in place. Check with grep over `paper/sections/` and `T1/paper_proof.tex` that nothing else cites it.
- Two cases treated one after the other with the same computation, which one sentence covers ("the same bound holds with … in place of …").
- A justification that is longer than it needs to be: say the reason once, in a few words.
- Words: "Note that", "It follows that", "We now show that", "In particular", a sentence that announces what the next sentence does.

What does not count: removing a step that a referee would ask for; smaller fonts or tighter spacing; moving text to another section; deleting a remark that a later proof cites.

## How to work

1. Read your half slowly, lemma by lemma, with the matching lines of `paper/sections/appendix_theory.tex` beside it.
2. For each proof, write the shorter text, then check it line by line against the old text: each old step must be there, or be covered by a stated reason. Check every formula you retype, symbol by symbol.
3. Build: `PROOF=<absolute path of your .tex> bash writing/W21_Proof_Shortening/T1/tools/build_paper.sh "$HOME/lean-build/w21/T1/paper/<your name>"`. It copies `paper/` outside the repository, puts your draft in, and runs `latexmk`. It must report 0 errors and 0 undefined references. `T1/tools/pagefrac.sh` measures the length in pages (see `T1/BASELINE.md` for how).
4. Stop when another pass over your half saves less than about 2 % of its words.

## Report

Write `writing/W21_Proof_Shortening/T1/workers/<your name>.md` (do not commit) and give the same, short, as your final reply:

1. Words and source lines of your half, before and after (`wc`), and the page count of the build.
2. One entry per change: the lemma or lines, what the old text was, what the new text is, and **how the new text matches the old step** (this goes into `PAPER_DIFF.md`).
3. What you looked at and left as it is, with the reason.
4. Anything you are not sure is still correct or complete. Say it plainly; the lead decides.
