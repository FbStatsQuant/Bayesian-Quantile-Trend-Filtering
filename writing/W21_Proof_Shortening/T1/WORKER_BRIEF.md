# W21 / T1: Lean worker brief (Theorem 1, `lean/BQTF/RandLam/`)

Owner order: Felipe, 2026-12-08 (OWNER_RULES P12). The T1 lead (Fable 5.2) runs this team. The task brief of the whole project is `writing/W21_Proof_Shortening/BRIEF.md`; read it first. This file adds the rules for Lean workers.

## Goal

Make the Lean proof of Theorem 1 **shorter without changing what it proves**. Each worker owns a few files of `lean/BQTF/RandLam/` and shortens them. Lean checks correctness, so a change counts only when the file compiles.

"Shorter" means less proof text, not denser formatting. The measure is `python writing/W21_Proof_Shortening/T1/tools/leancount.py <files>`: code lines and code characters (comments and blank lines are not counted). Both must go down.

## Same assumptions, same proof (BRIEF.md item 6; Felipe, 2026-12-08)

"Make sure assumptions don't change, it must be the same mathematical proof but shorter if possible."

- No hypothesis changes. Every public declaration keeps its exact statement, and no hypothesis of an interface, or of a lemma that another file uses, is added, dropped, strengthened or weakened.
- Same proof. Keep the mathematical argument and its chain of steps as they are now; write them more compactly. A Mathlib lemma or tactic for the same step, a merged duplicate, removed dead code and a factored repeated step are all fine. A mathematically different argument for a step (a new proof route) is out of scope, even if it is shorter.
- If you have already replaced a step by a different argument, revert it, or list it in your report under "route changes" so that the lead can decide.

## What counts as real shortening

- Replace a hand-written chain by a Mathlib lemma or tactic (`gcongr`, `positivity`, `field_simp`, `nlinarith`, `fun_prop`, `measurability`, `filter_upwards`, `simp` with the right lemmas, `omega`, `norm_num`, `bound`).
- Replace an `rl_` copy of a base-library lemma by the base lemma itself when the base lemma is public (search `lean/BQTF/*.lean` and its subfolders). Many `rl_` lemmas were copied because the original is `private`; those copies must stay unless you find a public equivalent.
- Merge near-duplicate lemmas, or generalise one lemma so that it covers two uses.
- Delete dead code. Check with grep over `lean/` that nothing uses it.
- Shorten a long proof by factoring a step that is repeated, or by removing `have` steps that a later tactic does not need.

## What does not count, and is not allowed

- Joining lines with `;` or `<;>`, removing indentation or blank lines, or lines longer than 100 characters. Keep the layout style of the file.
- Deleting or shortening docstrings and comments to save lines. They are not counted. Keep them, and update one only when your change makes it wrong.
- `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`.
- A new `set_option` (for example `maxHeartbeats`). Removing the existing one in `Main.lean` is welcome if the proof then compiles within the default limit.
- A proof that is much slower to compile than the one it replaces. If a file's check time grows by more than about a third, undo the slow step.

## What is frozen

1. `BQTF/RandLam/Spec.lean`, and every file outside `BQTF/RandLam/`. Do not edit them.
2. The name and the statement (the full type, with the same binder names and order) of every declaration in your files that is **not** `private`, unless grep over `lean/` (all of `BQTF/`, `AxiomCheck.lean`) shows that nothing outside your own files uses it. Other workers and the Theorem 2 development (`BQTF/RandLamJoint/`) depend on these. In particular these never change:
   `rand_main_theorem`, `rand_main_gamma_theorem`, `rand_main_unit_theorem`, `trunc_gamma`, `rand_main_gamma_of`, `rand_main_of_unit`, `rand_main_unit_of_interfaces`, `posterior_form`, `posterior_proper`, `mixture_interface`, `denominator_interface`, `localization_interface`, `shell_interface`, `window`, `RandMainUnitStatement`, `MixtureInterface`, `DenominatorInterface`, `LocalizationInterface`, `ShellInterface`, `PriorConditions.scale`, `priorConditions_dirac`, `dirac_uniform_hyps`, `gamma_uniform_hyps`, `randPosterior_apply`, `randPosterior_map_inv_smul`, `measurable_randWeight`, `measurable_mixWeight`, `measurable_mixWeight_pair`, `mixWeight_pos`, `lintegral_mixWeight_lt_top`.
3. `private` lemmas of your own files are yours: change, merge or delete them freely.
4. If a shorter proof needs a change in a file you do not own (for example a lemma that two files both copy), do not make it. Write it in your report under "cross-file ideas"; the lead decides.

## Build folder

- Yours is `~/lean-build/w21/T1/<your name>/lean` (the home folder is `C:\Users\felip`). It is a copy of the repository's `lean/` with its own `.lake/build`, already built. Its `.lake/packages` is a junction to the shared Mathlib; never run `lake update`, `lake clean`, `lake exe cache …`, or anything else that writes to `.lake/packages`.
- Edit the files **in the build folder only**. Do not edit `lean/` in the repository, do not commit, do not push. The lead integrates and commits.
- In Git Bash: `export PATH="$HOME/.elan/bin:$PATH"`, then `cd ~/lean-build/w21/T1/<your name>/lean`.
- Check one file: `lake env lean BQTF/RandLam/<File>.lean` (about 40 s of imports plus the file). No output means it compiled; warnings are printed. Record the baseline time of each of your files before you change it (`time lake env lean …`).
- This `lake` has no `-j`. The PC (8 cores, 32 GB) is shared by about ten agents: run **one Lean process at a time**, and never a full `lake build`.
- When you finish: `lake build BQTF.RandLam.Final` in your folder. It rebuilds your modules and the RandLam modules after them, and it must end with "Build completed successfully". Then run `lake env lean BQTF/RandLamJoint/SupNorm.lean` only if you changed `Denominator.lean`, `Localization.lean` or `Mixture.lean` (after `lake build BQTF.RandLam.Mixture BQTF.RandLam.Denominator BQTF.RandLam.Localization`).
- Work in small steps: change one lemma, check the file, keep the change only if it compiles and is shorter. Keep a copy of the last good version of each file (for example `<File>.lean.good` next to it, removed at the end).

## Report

Write `writing/W21_Proof_Shortening/T1/workers/<your name>.md` (do not commit it) and give the same content, short, as your final reply:

1. Before and after numbers for each of your files, from `leancount.py`, and the check time of each file before and after.
2. What you changed, one line per lemma or group of lemmas.
3. What you tried that did not work, and why.
4. Cross-file ideas (rule 4 above), and any step where the same shortcut would also shorten the paper proof (`paper/sections/appendix_theory.tex`, lines 106 to 642; read-only).
5. The last lines of your final `lake build BQTF.RandLam.Final`, and a grep that shows no `sorry`, `admit`, `axiom`, `native_decide` or `set_option` was added.

## Other rules

- Do the work yourself; start no sub-agents.
- On a usage limit, pause until it resets. Never switch provider or account.
- Never edit `paper/`. Never delete `.git/index.lock`. No NOTS; everything runs on this PC.
- Stop when a further pass over your files saves less than about 2 % of their code lines, and report. If nothing can be shortened safely in a file, leave it as it is and say so.

## Round two and later (added 2026-12-08, night)

Owner, 12-08: "make the proofs as short as possible with working lean code under the same assumptions." A file that one worker has shortened goes to a second worker of a different model, who starts from the first worker's file and report (`workers/<first worker>.md`; read its "what did not work" list first, so that you do not repeat it).

- Look for what a first pass leaves: a long proof that can be split so that two branches share one lemma; several `have` steps that one `calc`, `gcongr`, `nlinarith`, `positivity`, `field_simp`, `fun_prop` or `simp` call replaces; a helper that is used once and is shorter inlined, or the reverse; hypotheses of a private lemma that are never used; a statement of a private lemma that can be put in the form its one use needs, so that the glue at the use disappears.
- The rules above do not change: same statements for public declarations, same mathematical argument, no joined lines, no new `set_option`, no proof that is much slower.
- Stop when a further pass saves less than about 2 % of the file's code lines.

## RAM rule (HQ, 2026-12-09; binding)

Free RAM on the PC is limited, and a crash stops every thread of every project.

- A **heavy job** is any `lake build`, and `lake env lean` on `Main.lean`, `Shells.lean`, `Localization.lean` or `Denominator.lean` (of `RandLam/` or of `RandLamJoint/`).
- T1 may run **one heavy job at a time**, and only when the PC has at least 6 GB of free RAM. Run every heavy job through the lock script, from your build folder:
  `bash /c/Users/felip/Bayesian-Quantile-Trend-Filtering/writing/W21_Proof_Shortening/T1/tools/heavy.sh lake env lean BQTF/RandLam/Shells.lean`
  The script waits for the T1 lock and for the RAM, runs the command, and frees the lock. Never start a heavy job without it, and never remove the lock folder by hand.
- Other single-file checks (`Basic`, `Mixture`, `Reduction`, `NonVacuity`, `GammaPrior`, `PriorWindow`, `Interfaces`, scratch files) are not heavy. Still run only one Lean process of your own at a time.
- HQ's watchdog kills Lean and lake processes when free RAM drops below 4 GB, and logs each kill in `~/lean-build/w21/ram_watchdog.log`. If a check dies for no clear reason, read that log and run the check again through `heavy.sh`.
- Because the heavy slot is shared by the whole team, do not waste it: think first, change several lemmas between two checks when you are confident, and try a risky step in a small scratch file that imports only what it needs (a scratch file is not a heavy job).

## Round four: use the base library's lemmas instead of the copies (added 2026-12-09)

At the W21 baseline (commit `d8e7adc8`), the `RandLam/` files held verbatim copies of `private` lemmas of the fixed-penalty library (`BQTF/Shells.lean`, `BQTF/Localization.lean`, `BQTF/Denominator.lean`, `BQTF/Main.lean`, `BQTF/PriorMass.lean`, `BQTF/Reduction.lean`, `BQTF/Scale/Posterior.lean`). They were copied because those files may not be edited. Rounds one to three shortened, merged or inlined these copies, but the proofs are still written twice.

Batteries has a command that makes a `private` declaration of an imported module usable in the current file, without editing that module:

```lean
open private local_ray_bound local_gamma_tail norm_NT_le_empNorm from BQTF.Localization
```

After this line the names resolve in the current file (the base lemmas live in `namespace BQTF`). The base files stay untouched, and the kernel checks the same proofs, so no axiom is added.

**Your task in round four:** in your files, replace every copy of a base lemma by the base lemma itself, then make a last pass over what is left.

1. For each private lemma of your file, and for each block that an earlier round inlined or merged, find the base lemma it came from. The table in `T1/workers/base_copies.md` lists, per file, the baseline copies whose statement was identical to the base statement. Read the baseline file with `git show d8e7adc8:lean/BQTF/RandLam/<File>.lean` to see how the interface proof called each copy.
2. Use the base lemma. Delete the copy. Where a later round changed the copy's statement (an implicit binder, a dropped unused hypothesis, a reassociated product), adapt the call, not the base lemma.
3. Where an earlier round inlined or merged a copy into a bigger proof, go back to calling the base lemma if that makes the file shorter. It nearly always does: the base proof costs no lines here.
4. Keep the lemmas that were really adapted to a random penalty (their statement differs from the base statement in content, not only in form). If a base lemma is more special than what you need (for example it fixes `λ = lamSeq c k n` where you need all `λ` in a window), keep your version, and say so in the report.
5. Never edit a file outside `BQTF/RandLam/`. Public statements stay as they are; the frozen list above still holds.
6. Then make one more ordinary pass over the file (round-two rules).

Report as before, and add: which base lemmas you now use, which copies you kept and why.
