# T21-APPX-1 Round 2: fix round (Theory head; OWNER_RULES T23)

Paths are relative to the repo root. Read the latest commit.

Both proposers fix **independently and blind**. Never open the other proposer's files under `appendix_design_checks/rounds/R2/`. After the fixes come Sol, the merge or arbiter, the sweep, a **fixes-only** council and the judge.

## Inputs
- **The document to fix:** `appendix_design_checks/rounds/R1/merged.tex` (20 pp) and `rounds/R1/unification.md`.
- **The rulings:** `rounds/R1/rulings.md`.
  - The fixes are **X1–X20**. They are the **complete list of what you may change**.
  - The rulings give exact values and wording. Use them.
  - The rulings also give the C1–C19 status and the W1–W9 rulings.
- **The detail behind each fix:** the council reviews in `rounds/R1/council_{fable,astra,neon}.md`.

## What to do
1. **Apply every fix X1–X20 exactly as ruled,** including the W-note changes: W3 and W6 must change; W1, W2, W5 and W8 change in small ways.
2. **Fixes that add a proof or formula (X1, X2, X4, X12).** Write each one in full and label it **"fix-introduced"**. The R2 council recomputes these.
3. **Change nothing else.**
   - No new claims, no label upgrades, no changed verdicts.
   - Do not change material that R1 reviewed.
   - Any change outside X1–X20 is ruled OUT OF SCOPE and counts as a defect.
4. **Keep the rules in force:**
   - never assume ALD-generated data;
   - k = 0 is informational only;
   - the names are the support condition and the lower-tail condition (at level H, or in its strong form), as in FELIPE_IDEAS:70–75;
   - k = 2 follows O16;
   - do not edit `paper/`.

## Output
- `appendix_design_checks/rounds/R2/fix_<you>.tex`: the complete revised document, starting from a copy of R1 `merged.tex`. Also its PDF.
- `appendix_design_checks/rounds/R2/fix_<you>.md`, with one row per fix X1–X20 and the columns: lines changed | what changed | new statements.

`<you>` is `fable` or `astra`.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. Compute by hand. LaTeX only: pdflatex, run twice.
- Write ONLY your own files.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.
