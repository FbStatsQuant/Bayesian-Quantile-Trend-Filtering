# T21 Round 2 fix task (Theory head; OWNER_RULES T23)

Paths are relative to the repo root (git, branch main).

You are one of the two **standing T21 proposers**, Fable or Astra. Theory spawned you under P7. You stay on this track for every later round.

Round 2 is a **fix round**. Under T23, both proposers fix **independently and blind**:
- never open the other proposer's files under `rounds/R2/`;
- after you, a fresh Sol rates divergence, then a merge (or an arbiter) produces one document, then the council and the judge check **only the fixes**.

## The full R1 record (read it)
- **The document you fix:** `theory/T21_Natural_Prior/rounds/R1/merged.tex` (25 pp, commit e25b86f) and `rounds/R1/unification.md`.
- **The rulings:** `rounds/R1/rulings.md`. §2 lists the fixes **X1–X18**. This is the **complete list of what you may change**. §4 is "worth pursuing" and the H2 rulings. §5 has the tracker rows.
- **The council reviews:** `rounds/R1/council_{fable,astra,neon}.md`, for the detail behind each fix.
- **Background:** `rounds/R1/PROPOSAL_TASK.md`, `proposal_{fable,astra}.tex`, `divergence_sol.md`, `H2_QUESTIONS.md`, `sweep.md`, and `theory/T21_Natural_Prior/README.md` (protocol and review-scope rule).
- **The plan:** `hq/T21_menu/PLAN_FINAL.md`, D1–D8. D4 is as revised by HQ on 12-03.
- **The frozen T-11 text:** `git show cf5d81e:theory/T11_Random_Lambda/WRITEUP.tex`.

## What you must do
1. **Apply every fix X1–X18 exactly as the judge describes it.** Use the referenced council claims for detail.
   - **The H2 section** must state the judge's Q1/Q5/Q3 rulings as ruled (rulings §4).
   - **Fixes that add new lines** (X5, X10, X11, X12, X18): write every new statement with its proof or counterexample in full, and label it. The round-2 council checks these as "fix-introduced".
2. **Change nothing else.** Do not add new claims, results or examples beyond what a fix requires. Do not upgrade any label. Do not rewrite material the R1 council reviewed. The R2 council and judge will rule any change outside X1–X18 OUT OF SCOPE, and an unrequested change is itself a defect.
3. **Keep the rules in force:**
   - σ fixed; general A/B noise; never assume ALD-generated data;
   - headline rate only (D2); necessity per D3;
   - learned σ with a soft floor (G-L) stays OPEN;
   - labels PROVED / COND / OPEN / FALSE, PRE-REVIEW, EXISTING / NEW;
   - every EXISTING item carries its T-11 label at cf5d81e;
   - never cite Padilla Lemma 19 or Lemma 24 as valid.

## Output
- `theory/T21_Natural_Prior/rounds/R2/fix_<you>.tex`: the complete revised document (start from a copy of `rounds/R1/merged.tex`). Also its PDF (pdflatex, twice).
- `theory/T21_Natural_Prior/rounds/R2/fix_<you>.md`: one row per fix X1–X18, with columns: fix | lines changed in fix_<you>.tex | what changed | new statements added (if any).

`<you>` is `fable` or `astra`.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only.
- Write ONLY your two output files and the PDF.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait for the reset; never switch provider.

Finish your final message with the fix table in short form, and the new statements you added (from X5, X10, X11, X12 and X18), each with its label.
