# W21 / T2: worker brief (Theorem 2, `lean/BQTF/RandLamJoint/` and the paper's "Proof of Theorem 2")

Owner order: Felipe, 2026-12-08 (OWNER_RULES P12). The T2 lead (Fable 5.2) runs this team. The brief of the whole task is `writing/W21_Proof_Shortening/BRIEF.md`; read it first. This file adds the rules for T2 workers. Your own task is in the message that started you.

## Goal

Make the proof of Theorem 2 (joint non-crossing quantiles, independent penalties, per-level scales, `J ≥ 2`) **shorter without changing what it proves or how**, in Lean and in the paper.

## The owner's rule on what "shorter" may change (binding, Felipe 12-08)

"Make sure assumptions don't change, it must be the same mathematical proof but shorter if possible."

- **No assumption changes.** Don't add, drop, strengthen or weaken (Λ0), (Λ1), the support condition, the per-level scales `σ_{0j}`, `J ≥ 2`, the independent product prior, the constraint set `𝒞`, or anything in `paper/sections/appendix_assumptions.tex`, in the paper or in Lean.
- **Same proof.** Keep the same strategy and the same chain of steps, written more compactly. A new proof route is out of scope, even if it is shorter.
- **Lean.** `Spec.lean` is frozen, and the hypotheses of every result stay equivalent to the Spec.
- If you see a shorter route that is a different proof, don't take it. Describe it in your report under "not done: different route".

## Lean rules

"Shorter" means less proof text, not denser formatting. The measure is

```
python writing/W21_Proof_Shortening/T1/tools/leancount.py <files>
```

It prints code lines and code characters (comments and blank lines are not counted). Both must go down.

**What counts**
- A Mathlib lemma or tactic in place of a hand-written chain (`gcongr`, `positivity`, `field_simp`, `nlinarith`, `fun_prop`, `measurability`, `filter_upwards`, `simp` with the right lemmas, `omega`, `norm_num`, `bound`).
- A public lemma of `lean/BQTF/` in place of a private copy of it.
- Merging near-duplicate lemmas, or one more general lemma that covers two uses.
- Deleting dead code (check with grep over `lean/` that nothing uses it).
- Removing `have` steps that nothing later needs.

**What does not count and is not allowed**
- Joining lines with `;` or `<;>`, removing indentation or blank lines, or lines longer than 100 characters. Keep the layout style of the file.
- Deleting or shortening docstrings and comments to save lines. Keep them, and correct one when your change makes it wrong.
- `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, or a new `set_option`.
- A proof that is much slower to compile than the one it replaces.

**Frozen**
- `BQTF/RandLamJoint/Spec.lean` and every file outside `BQTF/RandLamJoint/`. Do not edit them.
- The names and statements the lead gives you in your task. If one of them is false or can't be proved as stated, stop and report it; don't change it yourself.

## Build folder (Lean workers)

- Yours is `~/lean-build/w21/T2/<your name>/lean` (the home folder is `C:\Users\felip`). It is a copy of the repository's `lean/` with its own `.lake/build`. Its `.lake/packages` is a junction to the shared Mathlib: never run `lake update`, `lake clean`, `lake exe cache …` or anything else that writes to `.lake/packages`.
- The folder already holds the lead's new `BQTF/RandLamJoint/Interfaces.lean`. Some other `RandLamJoint` files in it don't compile against it yet; that is expected. Only your own files, and the files they import, have to compile.
- Edit the files **in the build folder only**. Do not edit `lean/` in the repository, do not commit, do not push. The lead integrates and commits.
- In Git Bash: `export PATH="$HOME/.elan/bin:$PATH"`, then `cd ~/lean-build/w21/T2/<your name>/lean`.
- Check one file: `lake env lean BQTF/RandLamJoint/<File>.lean`. No output means it compiled; warnings and errors are printed. This reads the compiled `.olean` of every import, so after you change a file that another of your files imports, run `lake build BQTF.RandLamJoint.<File>` on the imported one first.
- **The PC is slow now.** It has 8 cores and about fifteen agents share it; one check took 5 minutes this evening instead of 40 seconds. So: run **one Lean process at a time**, never a full `lake build`, and make each check count. Read the Mathlib source (`.lake/packages/mathlib/Mathlib/…`, use grep on a single file or folder, not on all of Mathlib) to confirm a lemma's name and form before you use it. Use a long timeout (15 minutes) on each check, or run it in the background and wait for it.
- Keep a copy of the last good version of each file (`<File>.lean.good` next to it; remove these at the end).
- When you finish, run `lake build` on your last module (the task says which) and check it ends with "Build completed successfully".

## RAM rule (HQ, 2026-12-09; binding, and it replaces the plain `lake` commands above)

Free RAM on the PC is limited, and a crash takes down every thread of every project.

- T1 and T2 together may run at most two heavy Lean jobs at a time, one per team. So the whole of T2 runs **one Lean job at a time**.
- A job may start only when free RAM is at least 6 GB.
- HQ runs a watchdog that kills Lean and lake processes, largest first, when free RAM drops below 4 GB. It logs each kill to `~/lean-build/w21/ram_watchdog.log`. If your job dies for no clear reason, look there and run it again.

To follow the rule, **run every Lean command through the team's script**, never `lake` or `lean` directly:

```
bash /c/Users/felip/Bayesian-Quantile-Trend-Filtering/writing/W21_Proof_Shortening/T2/tools/lean_check.sh <your name> env lean BQTF/RandLamJoint/<File>.lean
bash /c/Users/felip/Bayesian-Quantile-Trend-Filtering/writing/W21_Proof_Shortening/T2/tools/lean_check.sh <your name> build BQTF.RandLamJoint.<File>
```

The script waits for the team's lock (`~/lean-build/w21/T2/LEAN_LOCK`) and for 6 GB of free RAM, runs `lake <arguments>` in `~/lean-build/w21/T2/<your name>/lean`, and releases the lock. It can wait a long time when another worker is compiling, so use a 30-minute timeout or run it in the background. Never remove the lock by hand, and never run a full `lake build`.

## Report

Write `writing/W21_Proof_Shortening/T2/workers/<your name>.md` (do not commit it) and give the same content, short, as your final reply:

1. Before and after numbers for each of your files (from `leancount.py`, or lines, words and pages for the paper).
2. What you changed, one line per lemma or step, and for each one how the new text matches the old step.
3. What you tried that did not work, and why.
4. "Not done: different route", if any.
5. The last lines of your final build, and a grep that shows no `sorry`, `admit`, `axiom`, `native_decide` or `set_option` in your files.

## Other rules

- Do the work yourself; start no sub-agents.
- On a usage limit, pause until it resets. Never switch provider or account.
- Never edit `paper/`. Never delete `.git/index.lock`. No NOTS; everything runs on this PC.
- Treat the owner's personal details as private.
- If you are blocked, or a given statement looks wrong, stop and say so in your reply. Don't work around it.
