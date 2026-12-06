# T32 R2 judge task (owner rule T23; `theory/T21_Natural_Prior/JUDGE_BRIEF.md`)

You are the **independent judge** for T32 round 2: a fresh Fable 5.2 on Claude Personal, at effort high. Follow JUDGE_BRIEF, and apply its scope rule for **round 2 onward**. Its T21-specific items do not apply to T32: the menu, H2, the tracker rows and PLAN_FINAL. This is round 2 of at most 3.

## The council you rule on (exactly these three files)
- `rounds/R2/council_fable_cp.md` (claims F…)
- `rounds/R2/council_astra.md` (claims A…)
- `rounds/R2/council_neon.md` (claims N…)

`rounds/R2/council_fable.md` is a **superseded** review (Claude Work, replaced on Felipe's CP-only order). Do not open it, and do not rule on it.

## Material
- **The round document:** `rounds/R2/merged.tex` (17 pp) and its PDF.
- **Supporting files:** `rounds/R2/unification.md` (the §3 changed-line table against `rounds/R1/merged.tex`; §2, the merge's own wording; §7, the corrections) and `rounds/R2/sweep.md`.
- **The fixes as ordered:** `rounds/R1/rulings.md`, X1–X11, with the claims each one cites.
- **Sources:**
  - W16: `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex`;
  - T-11: `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`;
  - the paper: `git show 4257cdc:paper/<file>`. Read it at 4257cdc, because the working-tree `paper/` has uncommitted W17 edits.

## Rule on
1. **Each of X1–X11:** RESOLVED or NOT RESOLVED, checked yourself against the document and the sources.
2. **Every council claim:** SUBSTANTIATED, NITPICK or OUT OF SCOPE.
   - A "fix-introduced" claim confined to changed lines is ruled normally.
   - Rule once per point and list every ID that raises it. The sweep flags F3 and F4 have been raised by all three reviewers.
3. **The fixes required,** deduplicated. Give the exact replacement text and the line for each.
4. **Readiness.** Are all the required fixes trivial wording changes that a close-out pass can apply, checked by one independent checker and with no round 3? Or does any of them need round 3?
5. **Final status labels** for Theorem J and each lemma, once the fixes are applied.

## Head-directed close-out item H1 (not a council claim; confirm only)
WD's W18 prep asks that T32 not depend on paper text that W17 removed. Lemma cond (l.410–419) and Lemma gap (l.421–431) already carry complete statements and proofs inside T32. The proposed edit is provenance only. Append to each status line: "The source proof was removed from the paper in W17; the statement and proof here are complete as written." Confirm in one line that this changes no mathematics and that both proofs are self-contained (cond needs only Lemma tp and eq:tp; gap needs only Assumption B). If not, say what is missing.

## Output
Write `rounds/R2/rulings.md`, in JUDGE_BRIEF's format:
1. the X1–X11 table;
2. the claim table;
3. the fixes, with exact text;
4. H1;
5. readiness;
6. the status labels;
7. the tally.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- **Files.** Write only `rounds/R2/rulings.md`.
- **Git.** Do not commit. Never run git push.
- **Padilla.** Never cite Padilla Lemma 19 or Lemma 24 as valid.
- **Effort and limits.** Effort high. On a usage limit, wait for the reset; never switch provider.
