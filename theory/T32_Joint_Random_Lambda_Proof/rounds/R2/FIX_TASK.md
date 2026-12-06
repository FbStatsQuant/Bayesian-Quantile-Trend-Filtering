# T32 Round 2: fix round (Theory head; T23)

Both proposers fix **independently and blind**. Never open the other proposer's files under `rounds/R2/`. After you finish come Sol, the merge (by the CT Fable), the sweep, a **fixes-only** council and the judge.

## Inputs
- **The document to fix:** `rounds/R1/merged.tex` (16 pp) and `rounds/R1/unification.md`.
- **The rulings:** `rounds/R1/rulings.md`.
  - They list fixes **X1–X11**, with exact wording. These are the **complete list of what you may change**.
  - **X1 is non-trivial.** Theorem J must state that $n_{I,j}$ can be chosen free of $\tau_j$, so that the levels enter $n_0$ only through their smallest spacing. The change touches six places, and the new sentence is labelled NEW.
  - **X2–X11 are trivial.**
- **The detail behind each fix:** the council reviews, `rounds/R1/council_{fable,astra,neon}.md`.
- **Sources:**
  - the paper at commit 4257cdc (`git show 4257cdc:paper/sections/...`); do not read it from the working tree;
  - W16, `writing/W16_Theorem1_Proof/THEOREM1_PROOF.tex`; X1 relies on its l.704;
  - T-11 at cf5d81e.

## What to do
1. **Apply X1–X11 exactly as ruled.** For X1, write the justification in full: the τ-free thresholds at W16 l.704, and where τ enters the single-level proof. Label it **"fix-introduced"**.
2. **Change nothing else.**
   - No new claims, no label upgrades.
   - No change to material that R1 reviewed, unless an X-item orders it.
   - Any change outside X1–X11 is ruled OUT OF SCOPE.
3. **Write a change log.** It maps each X-item to the lines you changed.

## Output
- `rounds/R2/fix_<you>.tex`: the complete revised document, starting from a copy of R1 `merged.tex`. Also produce its PDF.
- `rounds/R2/fix_<you>.md`: one row per X-item, giving the lines changed and what changed.

`<you>` is `fable` or `astra`.

## Rules
- **No interpreters.** Do not invoke python, python3, Rscript or R for any reason, including version checks. LaTeX only: run pdflatex twice.
- Write ONLY your own files.
- Do not edit `paper/`.
- **Never run git push; commit nothing to origin; send changes to the Theory head.** Do not commit at all.
- Effort high. On a usage limit, wait; never switch provider.
